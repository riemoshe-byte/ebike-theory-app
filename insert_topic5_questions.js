import { createClient } from '@supabase/supabase-js';
import fs from 'fs';
import 'dotenv/config';

const supabase = createClient(
  process.env.VITE_SUPABASE_URL,
  process.env.VITE_SUPABASE_ANON_KEY
);

async function insertTopic5Questions() {
  const questions = JSON.parse(fs.readFileSync('./topic5_questions.json', 'utf8'));

  console.log(`Inserting ${questions.length} questions for topic 5...`);

  for (const q of questions) {
    const { data, error } = await supabase
      .from('questions')
      .insert({
        topic_id: q.topic_id,
        question_text: q.question_text,
        answer_1: q.answers[0],
        answer_2: q.answers[1],
        answer_3: q.answers[2],
        answer_4: q.answers[3],
        correct_answer: q.correct_answer,
        image_url: q.image_url,
        order_index: q.question_number
      });

    if (error) {
      console.error(`Error inserting question ${q.question_number}:`, error);
    } else {
      console.log(`✓ Inserted question ${q.question_number}`);
    }
  }

  console.log('Done!');
}

insertTopic5Questions().catch(console.error);
