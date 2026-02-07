#!/usr/bin/env python3
import pdfplumber
import json

pdf_path = "/tmp/cc-agent/62158266/project/public/שאלות_חזרה_לבחינת_התאוריה-היבטים_של_תקשורת_בדרך_וסימנים_מעידים-compressed.pdf"

# Extract all text from the PDF
all_text = []
with pdfplumber.open(pdf_path) as pdf:
    for i, page in enumerate(pdf.pages):
        text = page.extract_text()
        if text:
            all_text.append(f"=== Page {i+1} ===\n{text}\n")

# Print all text
output_text = "\n".join(all_text)
print(output_text)
