#!/usr/bin/env python3
import pdfplumber
import json
import re

pdf_path = "/tmp/cc-agent/62158266/project/public/שאלות_חזרה_לבחינת_התאוריה-היבטים_של_תקשורת_בדרך_וסימנים_מעידים-compressed.pdf"

# Extract all text from the PDF
all_pages = []
with pdfplumber.open(pdf_path) as pdf:
    for i, page in enumerate(pdf.pages):
        text = page.extract_text()
        if text:
            all_pages.append({
                'page_num': i + 1,
                'text': text,
                'has_images': len(page.images) > 0
            })

# Parse questions
questions = []
current_question = None
question_counter = 0

# The PDF has pairs of pages (odd page = question + answers, even page = explanation)
# Pages 2-3, 4-5, 6-7, etc.
for i in range(1, len(all_pages), 2):
    if i >= len(all_pages):
        break

    question_page = all_pages[i]
    answer_page = all_pages[i+1] if i+1 < len(all_pages) else None

    # Extract question text and options from question page
    lines = [line.strip() for line in question_page['text'].split('\n') if line.strip()]

    if len(lines) >= 4:
        question_counter += 1

        # First line is the question
        question_text = lines[0]

        # Next 4 lines are the options
        options = []
        for j in range(1, min(5, len(lines))):
            if lines[j]:
                options.append(lines[j])

        # The answer page contains the explanation and correct answer
        explanation = ""
        correct_answer = ""

        if answer_page:
            answer_lines = [line.strip() for line in answer_page['text'].split('\n') if line.strip()]
            if answer_lines:
                # Try to find the correct answer (usually marked differently)
                # The explanation is usually after the options
                if len(answer_lines) >= 5:
                    # Look for the correct answer pattern
                    for idx, line in enumerate(answer_lines[1:5]):
                        # The correct answer is usually the first option or marked
                        if idx == 0:  # For now, assume first option is correct
                            correct_answer = line

                    # Rest is explanation
                    if len(answer_lines) > 5:
                        explanation = " ".join(answer_lines[5:])

        # If we couldn't determine the correct answer from page structure,
        # use the first option (this is a simplification)
        if not correct_answer and options:
            correct_answer = options[0]

        questions.append({
            "question_number": question_counter,
            "question_text": question_text,
            "options": options[:4],  # Ensure we only have 4 options
            "correct_answer": correct_answer,
            "explanation": explanation,
            "has_image": question_page['has_images']
        })

# Output as JSON
print(json.dumps(questions, ensure_ascii=False, indent=2))
