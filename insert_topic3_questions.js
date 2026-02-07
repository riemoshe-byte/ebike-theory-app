import { createClient } from '@supabase/supabase-js';
import fs from 'fs';

const supabaseUrl = process.env.VITE_SUPABASE_URL;
const supabaseKey = process.env.VITE_SUPABASE_ANON_KEY;
const supabase = createClient(supabaseUrl, supabaseKey);

const questions = JSON.parse(fs.readFileSync('topic3_questions.json', 'utf-8'));

async function insertQuestions() {
  console.log(`Inserting ${questions.length} questions for topic 3...`);

  for (const q of questions) {
    const { data, error } = await supabase
      .from('questions')
      .insert({
        topic_id: 3,
        question_text: q.question,
        answer_1: q.answers[0],
        answer_2: q.answers[1],
        answer_3: q.answers[2],
        answer_4: q.answers[3],
        correct_answer: q.correct_answer + 1,
        image_url: q.image,
        order_index: q.order
      });

    if (error) {
      console.error(`Error inserting question ${q.order}:`, error.message);
    } else {
      console.log(`✓ Inserted question ${q.order}`);
    }
  }

  console.log('Done!');
}

insertQuestions();
