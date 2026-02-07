import fs from 'fs';

const questions = JSON.parse(fs.readFileSync('topic17_questions.json', 'utf8'));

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

function escapeSql(text) {
  if (!text) return 'NULL';
  return "'" + text.replace(/'/g, "''") + "'";
}

let sql = `-- Topic 17: נהיגה בתנאים מכבידים (Driving in Difficult Conditions)
-- Insert 27 questions with shuffled answers (questions 5 and 7 were not completed and are omitted)

`;

questions.forEach((q, index) => {
  const shuffled = shuffleAnswers(q.answers, q.correct_answer);
  const newCorrectAnswer = shuffled.findIndex(a => a.isCorrect) + 1;

  const imageUrl = q.image_url ? escapeSql(q.image_url) : 'NULL';

  sql += `INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (17, ${escapeSql(q.question_text)}, ${escapeSql(shuffled[0].text)}, ${escapeSql(shuffled[1].text)}, ${escapeSql(shuffled[2].text)}, ${escapeSql(shuffled[3].text)}, ${newCorrectAnswer}, ${imageUrl}, ${index + 1});

`;
});

fs.writeFileSync('insert_topic17_migration.sql', sql);
console.log('Migration file created: insert_topic17_migration.sql');
