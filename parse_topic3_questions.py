import sys
sys.path.insert(0, '/home/appuser/.local/lib/python3.13/site-packages')
import fitz
import json

pdf_path = "public/שאלות_חזרה_לבחינת_התאוריה-אחריות_משתמשים_בדרך_והחוק_במרחב_התעבורתי.pdf"
pdf_document = fitz.open(pdf_path)

questions = []

for page_num in range(1, len(pdf_document)):
    page = pdf_document[page_num]
    text = page.get_text()

    if page_num % 2 == 0:
        continue

    question_lines = []
    answer_lines = []

    lines = text.strip().split('\n')

    is_question = False
    is_answers = False

    for line in lines:
        line = line.strip()
        if '?' in line and not is_question:
            is_question = True
            question_lines.append(line)
        elif is_question and not is_answers:
            if line.startswith(('.', 'ןכ', 'אל', 'קר')) or len(line) < 3:
                is_answers = True
                answer_lines.append(line)
            else:
                question_lines.append(line)
        elif is_answers:
            answer_lines.append(line)

    if question_lines and answer_lines:
        question_text = ' '.join(question_lines)
        answers = []
        for ans in answer_lines:
            if ans.startswith(('.', 'ןכ', 'אל', 'קר')) and len(ans) > 2:
                answers.append(ans.lstrip('.').strip())

        if len(answers) >= 4:
            questions.append({
                'question': question_text,
                'answers': answers[:4]
            })

print(f"Found {len(questions)} questions")
for i, q in enumerate(questions[:3], 1):
    print(f"\nQuestion {i}:")
    print(f"Q: {q['question']}")
    print(f"Answers: {len(q['answers'])}")

pdf_document.close()

with open('topic3_questions_raw.json', 'w', encoding='utf-8') as f:
    json.dump(questions, f, ensure_ascii=False, indent=2)

print(f"\nSaved to topic3_questions_raw.json")
