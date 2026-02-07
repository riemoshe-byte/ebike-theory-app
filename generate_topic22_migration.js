import fs from 'fs';

const questions = JSON.parse(fs.readFileSync('topic22_questions.json', 'utf8'));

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

function escapeSql(str) {
  if (!str) return null;
  return str.replace(/'/g, "''");
}

let sql = `-- Topic 22: לקראת לימוד נהיגה, קבלת רישיון ונהיגה בליווי (Learning to Drive, Getting License, and Accompanied Driving)\n\n`;

questions.forEach((q, index) => {
  const shuffled = shuffleAnswers(q.answers, q.correct_answer);
  const correctAnswerIndex = shuffled.findIndex(a => a.isCorrect) + 1;

  const imageUrl = q.image_url ? `'${q.image_url}'` : 'NULL';

  sql += `INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (22, '${escapeSql(q.question_text)}', '${escapeSql(shuffled[0].text)}', '${escapeSql(shuffled[1].text)}', '${escapeSql(shuffled[2].text)}', '${escapeSql(shuffled[3].text)}', ${correctAnswerIndex}, ${imageUrl}, ${q.question_number});\n\n`;
});

fs.writeFileSync('insert_topic22_migration.sql', sql);
console.log('Migration file created: insert_topic22_migration.sql');
console.log('Note: Questions 8 and 10 were skipped as they have no answers in the answer table.');
