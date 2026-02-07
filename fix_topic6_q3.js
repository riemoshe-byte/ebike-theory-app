import { createClient } from '@supabase/supabase-js';
import dotenv from 'dotenv';

dotenv.config();

const supabase = createClient(
  process.env.VITE_SUPABASE_URL,
  process.env.VITE_SUPABASE_ANON_KEY
);

async function fixQuestion() {
  const { data, error } = await supabase
    .from('questions')
    .update({
      answer_2: 'רק לחבר שנהג במכונית יש אחריות להתרחשות התאונה.'
    })
    .eq('topic_id', 6)
    .eq('order_index', 3)
    .select();

  if (error) {
    console.error('Error updating:', error);
    return;
  }

  console.log('Updated successfully!');
  if (data && data.length > 0) {
    console.log('New answer_2:', data[0].answer_2);
  }
}

fixQuestion();
