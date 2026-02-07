import fs from 'fs';

const questions = JSON.parse(fs.readFileSync('topic12_questions.json', 'utf8'));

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

let sql = `/*
  # Insert Topic 12 Questions - תפיסת סיכונים וזיהוי מוקדם של סכנות בדרך

  1. Changes
    - Inserts ${questions.length} questions for topic 12
    - Answers are shuffled randomly for each question
    - Correct answer position varies for each question

  2. Notes
    - Topic 12: Risk perception and early hazard identification
    - Questions 2, 6, 7, 8, 10, 11 are not included (will be added later as noted in source)
    - Some questions include video references
*/

`;

questions.forEach((q) => {
  const shuffled = shuffleAnswers(q.answers, q.correct_answer);

  const answer1 = shuffled[0].text.replace(/'/g, "''");
  const answer2 = shuffled[1].text.replace(/'/g, "''");
  const answer3 = shuffled[2].text.replace(/'/g, "''");
  const answer4 = shuffled[3].text.replace(/'/g, "''");
  const questionText = q.question_text.replace(/'/g, "''");
  const correctIndex = shuffled.findIndex(a => a.isCorrect) + 1;
  const imageUrl = q.image_url ? `'${q.image_url}'` : 'NULL';

  sql += `INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (12, '${questionText}', '${answer1}', '${answer2}', '${answer3}', '${answer4}', ${correctIndex}, ${imageUrl}, ${q.question_number});

`;
});

fs.writeFileSync('insert_topic12_migration_fixed.sql', sql);
console.log('Migration file created: insert_topic12_migration_fixed.sql');
console.log(`Total questions: ${questions.length}`);
