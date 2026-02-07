import fs from 'fs';

const questions = JSON.parse(fs.readFileSync('topic3_questions.json', 'utf-8'));

console.log('-- Insert Topic 3 Questions');
console.log('-- Total questions:', questions.length);
console.log('');

for (const q of questions) {
  const questionText = q.question.replace(/'/g, "''");
  const answer1 = q.answers[0].replace(/'/g, "''");
  const answer2 = q.answers[1].replace(/'/g, "''");
  const answer3 = q.answers[2].replace(/'/g, "''");
  const answer4 = q.answers[3].replace(/'/g, "''");

  console.log(`INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index) VALUES (3, '${questionText}', '${answer1}', '${answer2}', '${answer3}', '${answer4}', ${q.correct_answer + 1}, '${q.image}', ${q.order});`);
}
