import { readFileSync, writeFileSync } from 'fs';

const questions = JSON.parse(readFileSync('topic7_questions.json', 'utf-8'));

function shuffleAnswers(answers, correctIndex) {
  const correctAnswerText = answers[correctIndex];
  const shuffled = [...answers];

  for (let i = shuffled.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [shuffled[i], shuffled[j]] = [shuffled[j], shuffled[i]];
  }

  const newCorrectIndex = shuffled.indexOf(correctAnswerText) + 1;
  return { shuffled, newCorrectIndex };
}

let sql = `/*
  # Insert Topic 7 Questions - Two-Wheeled Vehicles: Motorcycles

  1. New Data
    - Inserts 20 questions for topic_id = 7
    - Questions cover motorcycle regulations, safety, equipment, and riding rules
    - Answers are shuffled to ensure correct answers are in different positions
    - All questions are in Hebrew

  2. Changes
    - Questions numbered 1-20 with order_index matching question numbers
    - Each question has 4 answer options with shuffled positions
    - correct_answer values range from 1-4 (randomized distribution)
*/

`;

questions.forEach((q, index) => {
  const { shuffled, newCorrectIndex } = shuffleAnswers(q.answers, q.correct_answer);

  const questionText = q.question_text.replace(/'/g, "''");
  const answer1 = shuffled[0] ? shuffled[0].replace(/'/g, "''") : '';
  const answer2 = shuffled[1] ? shuffled[1].replace(/'/g, "''") : '';
  const answer3 = shuffled[2] ? shuffled[2].replace(/'/g, "''") : '';
  const answer4 = shuffled[3] ? shuffled[3].replace(/'/g, "''") : '';

  sql += `INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, '${questionText}', '${answer1}', '${answer2}', '${answer3}', ${answer4 ? `'${answer4}'` : 'NULL'}, ${newCorrectIndex}, ${q.question_number}, ${q.image_url || 'NULL'});

`;
});

writeFileSync('insert_topic7_migration.sql', sql);
console.log('Migration SQL generated successfully!');
console.log(`Total questions: ${questions.length}`);
