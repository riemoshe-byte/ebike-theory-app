import fs from 'fs';

const questions = JSON.parse(fs.readFileSync('topic15_questions.json', 'utf8'));

function shuffleAnswers(answers, correctAnswer) {
  const answerObjects = answers.map((text, index) => ({
    text,
    isCorrect: index + 1 === correctAnswer
  }));

  for (let i = answerObjects.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [answerObjects[i], answerObjects[j]] = [answerObjects[j], answerObjects[i]];
  }

  return answerObjects;
}

function escapeSQL(text) {
  return text.replace(/'/g, "''");
}

let sql = `/*
  # Insert Topic 15 Questions - הצומת

  1. Changes
    - Inserts 49 questions for topic 15
    - Answers are shuffled randomly for each question
    - Correct answer position varies for each question

  2. Notes
    - Topic 15: The Intersection
    - Question 41 does not exist in the source (as noted in answer key)
    - All questions have 4 possible answers
*/

`;

questions.forEach(q => {
  const shuffled = shuffleAnswers(q.answers, q.correct_answer);
  const correctIndex = shuffled.findIndex(a => a.isCorrect) + 1;

  const questionText = escapeSQL(q.question_text);
  const answer1 = escapeSQL(shuffled[0].text);
  const answer2 = escapeSQL(shuffled[1].text);
  const answer3 = escapeSQL(shuffled[2].text);
  const answer4 = escapeSQL(shuffled[3].text);

  const imageUrl = 'NULL';

  sql += `INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)\n`;
  sql += `VALUES (15, '${questionText}', '${answer1}', '${answer2}', '${answer3}', '${answer4}', ${correctIndex}, ${imageUrl}, ${q.question_number});\n\n`;
});

fs.writeFileSync('insert_topic15_migration.sql', sql);
console.log('Migration file created: insert_topic15_migration.sql');
console.log('Total questions:', questions.length);
