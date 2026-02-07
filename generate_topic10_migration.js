import fs from 'fs';

const questions = JSON.parse(fs.readFileSync('topic10_questions.json', 'utf8'));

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

let sql = `-- Topic 10: זמן תגובה ומרחק עצירה
-- Insert questions with shuffled answers

`;

questions.forEach((q) => {
  const { shuffled, newCorrectIndex } = shuffleAnswers(q.answers, q.correct_answer);

  const questionText = q.question_text.replace(/'/g, "''");
  const answer1 = shuffled[0].replace(/'/g, "''");
  const answer2 = shuffled[1].replace(/'/g, "''");
  const answer3 = shuffled[2].replace(/'/g, "''");
  const answer4 = shuffled[3].replace(/'/g, "''");
  const imageUrl = q.image_url ? `'${q.image_url}'` : 'NULL';

  sql += `INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)\n`;
  sql += `VALUES (${q.topic_id}, '${questionText}', '${answer1}', '${answer2}', '${answer3}', '${answer4}', ${newCorrectIndex}, ${q.question_number}, ${imageUrl});\n\n`;
});

fs.writeFileSync('insert_topic10_migration.sql', sql);
console.log('Migration file generated: insert_topic10_migration.sql');
console.log(`Total questions: ${questions.length}`);
