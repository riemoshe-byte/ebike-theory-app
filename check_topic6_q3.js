import { createClient } from '@supabase/supabase-js';
import dotenv from 'dotenv';

dotenv.config();

const supabase = createClient(
  process.env.VITE_SUPABASE_URL,
  process.env.VITE_SUPABASE_ANON_KEY
);

async function checkQuestion() {
  const { data: question, error } = await supabase
    .from('questions')
    .select('*')
    .eq('topic_id', 6)
    .eq('order_index', 3)
    .single();

  if (error) {
    console.error('Error:', error);
    return;
  }

  console.log('Question 3 in Topic 6:');
  console.log('Question:', question.question_text);
  console.log('\nAnswer 1:', question.answer_1);
  console.log('Answer 2:', question.answer_2);
  console.log('Answer 3:', question.answer_3);
  console.log('Answer 4:', question.answer_4);
  console.log('\nCorrect:', question.correct_answer);
}

checkQuestion();
