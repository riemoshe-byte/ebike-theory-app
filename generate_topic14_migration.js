import fs from 'fs';

const questions = JSON.parse(fs.readFileSync('topic14_questions.json', 'utf8'));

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
  # Insert Topic 14 Questions - נהיגה בסביבה עירונית

  1. Changes
    - Inserts ${questions.length} questions for topic 14
    - Answers are shuffled randomly for each question
    - Correct answer position varies for each question

  2. Notes
    - Topic 14: Driving in urban environment
    - Questions 12 and 30 are missing (will be added later as noted in source)
    - All questions have 4 possible answers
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
VALUES (14, '${questionText}', '${answer1}', '${answer2}', '${answer3}', '${answer4}', ${correctIndex}, ${imageUrl}, ${q.question_number});

`;
});

fs.writeFileSync('insert_topic14_migration.sql', sql);
console.log('Migration file created: insert_topic14_migration.sql');
console.log(`Total questions: ${questions.length}`);
