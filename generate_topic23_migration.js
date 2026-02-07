import fs from 'fs';

const questions = JSON.parse(fs.readFileSync('topic23_questions.json', 'utf8'));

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

let sql = `-- Topic 23: תמרורים נוספים שכדאי להכיר (Additional Traffic Signs Worth Knowing)\n\n`;

questions.forEach((q, index) => {
  const shuffled = shuffleAnswers(q.answers, q.correct_answer);
  const correctAnswerIndex = shuffled.findIndex(a => a.isCorrect) + 1;

  const imageUrl = q.image_url ? `'${q.image_url}'` : 'NULL';

  sql += `INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (23, '${escapeSql(q.question_text)}', '${escapeSql(shuffled[0].text)}', '${escapeSql(shuffled[1].text)}', '${escapeSql(shuffled[2].text)}', '${escapeSql(shuffled[3].text)}', ${correctAnswerIndex}, ${imageUrl}, ${q.question_number});\n\n`;
});

fs.writeFileSync('insert_topic23_migration.sql', sql);
console.log('Migration file created: insert_topic23_migration.sql');
console.log(`Total questions: ${questions.length}`);
console.log('Note: Questions 22, 29, 31, 41-42, and 81 were skipped as they have no answers in the answer table.');
