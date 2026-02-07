import PyPDF2
import json
import re

def extract_topic12_questions():
    pdf_path = 'public/שאלות_חזרה_לבחינת_התאוריה-תפיסת_סיכונים_וזיהוי_מוקדם_של_סכנות_בדרך.pdf'

    with open(pdf_path, 'rb') as file:
        pdf_reader = PyPDF2.PdfReader(file)

        all_text = ""
        for page in pdf_reader.pages:
            all_text += page.extract_text() + "\n"

    questions = []
    question_pattern = r'שאלה\s+(\d+)'

    question_blocks = re.split(question_pattern, all_text)[1:]

    for i in range(0, len(question_blocks), 2):
        if i + 1 < len(question_blocks):
            q_num = question_blocks[i].strip()
            content = question_blocks[i + 1]

            lines = [line.strip() for line in content.split('\n') if line.strip()]

            if len(lines) >= 5:
                question_text = lines[0]

                answers = []
                for line in lines[1:]:
                    if line.startswith(('1.', '2.', '3.', '4.')):
                        answers.append(re.sub(r'^\d+\.\s*', '', line))

                if len(answers) >= 4:
                    correct_answer = None
                    for line in lines:
                        if 'תשובה נכונה' in line or 'תשובה:' in line:
                            match = re.search(r'[1-4]', line)
                            if match:
                                correct_answer = int(match.group())
                                break

                    if correct_answer:
                        questions.append({
                            'question_number': int(q_num),
                            'question_text': question_text,
                            'answers': answers[:4],
                            'correct_answer': correct_answer
                        })

    with open('topic12_questions.json', 'w', encoding='utf-8') as f:
        json.dump(questions, f, ensure_ascii=False, indent=2)

    print(f"Extracted {len(questions)} questions")
    return questions

if __name__ == "__main__":
    extract_topic12_questions()
