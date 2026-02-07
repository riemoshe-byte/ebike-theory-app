import fs from 'fs';

// Read the JSON file
const data = JSON.parse(fs.readFileSync('/tmp/cc-agent/62158266/project/questions_clean.json', 'utf8'));

// Function to reverse a string (to fix reversed Hebrew text)
function reverseString(str) {
    return str.split('').reverse().join('');
}

// Process each question
const processedQuestions = data.map(q => {
    // Reverse all Hebrew text fields
    const question_text = reverseString(q.question_text);
    const options = q.options.map(opt => reverseString(opt));
    const correct_answer = reverseString(q.correct_answer);
    const explanation = q.explanation ? reverseString(q.explanation) : '';

    // Find which option index matches the correct answer
    const correct_answer_index = options.findIndex(opt => opt === correct_answer);
    const correct_answer_number = correct_answer_index + 1; // 1-based index

    return {
        topic_id: 2,
        question_text: question_text,
        answer_1: options[0] || '',
        answer_2: options[1] || '',
        answer_3: options[2] || '',
        answer_4: options[3] || '',
        correct_answer: correct_answer_number,
        image_url: q.has_image ? `question_${q.question_number}.png` : null,
        video_url: null,
        order_index: q.question_number
    };
});

// Generate SQL INSERT statements
function escapeSql(str) {
    if (!str) return '';
    return str.replace(/'/g, "''");
}

// Generate SQL in batches to avoid query size limits
const batchSize = 10;
const sqlStatements = [];

for (let i = 0; i < processedQuestions.length; i += batchSize) {
    const batch = processedQuestions.slice(i, i + batchSize);
    const values = batch.map(q => {
        const imageUrl = q.image_url ? `'${escapeSql(q.image_url)}'` : 'NULL';
        const videoUrl = q.video_url ? `'${escapeSql(q.video_url)}'` : 'NULL';

        return `(
    ${q.topic_id},
    '${escapeSql(q.question_text)}',
    '${escapeSql(q.answer_1)}',
    '${escapeSql(q.answer_2)}',
    '${escapeSql(q.answer_3)}',
    '${escapeSql(q.answer_4)}',
    ${q.correct_answer},
    ${imageUrl},
    ${videoUrl},
    ${q.order_index}
)`;
    }).join(',\n');

    const sql = `INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES
${values};`;

    sqlStatements.push(sql);
}

// Write SQL statements to file for review
fs.writeFileSync('/tmp/cc-agent/62158266/project/insert_questions.sql', sqlStatements.join('\n\n'), 'utf8');

// Output processed data for verification
console.log('Processed questions:', processedQuestions.length);
console.log('\nFirst question (sample):');
console.log('Question:', processedQuestions[0].question_text);
console.log('Options:', [
    processedQuestions[0].answer_1,
    processedQuestions[0].answer_2,
    processedQuestions[0].answer_3,
    processedQuestions[0].answer_4
]);
console.log('Correct answer index:', processedQuestions[0].correct_answer);
console.log('\nSQL statements generated:', sqlStatements.length);
