#!/usr/bin/env python3
import pdfplumber
import json

pdf_path = "/tmp/cc-agent/62158266/project/public/שאלות_חזרה_לבחינת_התאוריה-היבטים_של_תקשורת_בדרך_וסימנים_מעידים-compressed.pdf"

# Extract all text from the PDF
all_pages = []
with pdfplumber.open(pdf_path) as pdf:
    print(f"Total pages in PDF: {len(pdf.pages)}")
    for i, page in enumerate(pdf.pages):
        text = page.extract_text()
        if text:
            all_pages.append({
                'page_num': i + 1,
                'text': text,
                'has_images': len(page.images) > 0
            })

questions = []

# Skip page 1 (title page), start from page 2
# Pattern: pages come in pairs where each pair is a complete question
# Page 2-3: Question 1
# Page 4-5: Question 2, etc.

for i in range(1, len(all_pages), 2):
    if i >= len(all_pages):
        break

    question_page = all_pages[i]

    # Parse the question page
    lines = [line.strip() for line in question_page['text'].split('\n') if line.strip()]

    if not lines:
        continue

    # The structure is:
    # Line 1: Question text
    # Lines 2-5: Four options

    question_text = lines[0] if len(lines) > 0 else ""

    # Collect all option lines (there should be 4)
    options = []
    for j in range(1, len(lines)):
        if lines[j] and not lines[j].startswith('==='):
            options.append(lines[j])

    # Take only first 4 options
    options = options[:4]

    # Determine correct answer and explanation from the paired page
    correct_answer = ""
    explanation = ""

    if i + 1 < len(all_pages):
        answer_page = all_pages[i + 1]
        answer_lines = [line.strip() for line in answer_page['text'].split('\n') if line.strip()]

        # Skip the first line (question repeat) and collect options
        answer_options = []
        remaining_text = []
        collecting_options = False

        for idx, line in enumerate(answer_lines):
            if idx == 0:  # Skip first line (question repeat)
                continue
            # Collect 4 options
            if len(answer_options) < 4 and line and not line.startswith('==='):
                answer_options.append(line)
            elif len(answer_options) >= 4:
                remaining_text.append(line)

        # The correct answer is typically the first option on the answer page
        # or we need to identify it by context
        if answer_options:
            correct_answer = answer_options[0]

        # Explanation is the remaining text
        if remaining_text:
            explanation = " ".join(remaining_text)

    # If we still don't have correct answer, use first option
    if not correct_answer and options:
        correct_answer = options[0]

    question_num = (i // 2) + 1

    questions.append({
        "question_number": question_num,
        "question_text": question_text,
        "options": options,
        "correct_answer": correct_answer,
        "explanation": explanation,
        "has_image": question_page['has_images']
    })

print(json.dumps(questions, ensure_ascii=False, indent=2))
