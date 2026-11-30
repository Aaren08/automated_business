"""PDF parser using PyMuPDF, pdfplumber, and Tesseract OCR fallback."""
import fitz  # PyMuPDF
import io
import pdfplumber
import structlog
from pathlib import Path
from typing import Any
from PIL import Image
import pytesseract

from src.core.parser.base import BaseParser, ParsedContent

logger = structlog.get_logger()


class PDFParser(BaseParser):
    """Parses PDF files for text and tables.

    Falls back to Tesseract OCR when the PDF has no embedded text layer
    (scanned/image-based PDFs) so that product information is still extracted.
    """

    def can_parse(self, file_path: Path) -> bool:
        return file_path.suffix.lower() == ".pdf"

    def parse(self, file_path: Path) -> ParsedContent:
        # Try pdfplumber first for better table extraction
        try:
            result = self._parse_with_pdfplumber(file_path)
            if result.text.strip() or result.tables:
                return result
            logger.debug("pdfplumber_no_text", file=str(file_path))
        except Exception as e:
            logger.warning("pdfplumber_failed", file=str(file_path), error=str(e))

        # Fallback to PyMuPDF for embedded text
        try:
            result = self._parse_with_pymupdf(file_path)
            if result.text.strip():
                return result
            logger.debug("pymupdf_no_text", file=str(file_path))
        except Exception as e:
            logger.warning("pymupdf_failed", file=str(file_path), error=str(e))

        # OCR fallback for scanned PDFs with no embedded text layer
        try:
            return self._parse_with_ocr(file_path)
        except Exception as e:
            return ParsedContent(
                text="",
                tables=[],
                metadata={},
                error=f"PDF parsing and OCR all failed: {e}",
            )

    def _parse_with_pdfplumber(self, file_path: Path) -> ParsedContent:
        text_parts = []
        tables = []

        with pdfplumber.open(file_path) as pdf:
            for page in pdf.pages:
                # Extract text
                page_text = page.extract_text()
                if page_text:
                    text_parts.append(page_text)

                # Extract tables
                page_tables = page.extract_tables()
                if page_tables:
                    for table in page_tables:
                        if table:
                            # Clean up table cells
                            clean_table = [
                                [cell.strip() if cell else "" for cell in row]
                                for row in table
                            ]
                            tables.append(clean_table)

        return ParsedContent(
            text="\n\n".join(text_parts),
            tables=tables,
            metadata={"page_count": len(pdfplumber.open(file_path).pages)},
        )

    def _parse_with_pymupdf(self, file_path: Path) -> ParsedContent:
        text_parts = []

        doc = fitz.open(file_path)
        for page_num in range(doc.page_count):
            page = doc[page_num]
            text = page.get_text()
            if text.strip():
                text_parts.append(text)
        doc.close()

        return ParsedContent(
            text="\n\n".join(text_parts),
            tables=[],
            metadata={"page_count": doc.page_count},
        )

    def _parse_with_ocr(self, file_path: Path) -> ParsedContent:
        """OCR fallback for scanned/image-based PDFs with no embedded text.

        Renders each PDF page to an image and runs Tesseract OCR on it.
        """
        pytesseract.pytesseract.tesseract_cmd = "/usr/bin/tesseract"

        doc = fitz.open(file_path)
        text_parts = []

        try:
            for page_num in range(doc.page_count):
                page = doc[page_num]
                # Render page at 2x zoom (~144 DPI) for good OCR accuracy
                pix = page.get_pixmap(matrix=fitz.Matrix(2, 2))
                img_data = pix.tobytes("png")
                img = Image.open(io.BytesIO(img_data))

                # Convert to RGB if needed
                if img.mode not in ("RGB", "L"):
                    img = img.convert("RGB")

                # Run OCR
                page_text = pytesseract.image_to_string(img)
                if page_text.strip():
                    text_parts.append(page_text)
        finally:
            doc.close()

        return ParsedContent(
            text="\n\n".join(text_parts),
            tables=[],
            metadata={
                "page_count": doc.page_count,
                "ocr": True,
                "extraction_method": "tesseract_ocr",
            },
        )