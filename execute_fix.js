import { createClient } from '@supabase/supabase-js';
import dotenv from 'dotenv';

dotenv.config();

// Use service role key if available, otherwise anon key
const supabaseKey = process.env.VITE_SUPABASE_SERVICE_ROLE_KEY || process.env.VITE_SUPABASE_ANON_KEY;

const supabase = createClient(
  process.env.VITE_SUPABASE_URL,
  supabaseKey
);

async function executeFix() {
  console.log('Attempting to update question...');

  const { data, error, count } = await supabase
    .from('questions')
    .update({ answer_2: 'רק לחבר שנהג במכונית יש אחריות להתרחשות התאונה.' })
    .eq('topic_id', 6)
    .eq('order_index', 3);

  if (error) {
    console.error('Error updating:', error);
    console.log('\nThis might be due to RLS policies. The migration file has been created at:');
    console.log('supabase/migrations/20260129090000_fix_topic6_question3_typo.sql');
    console.log('\nPlease apply this migration through the Supabase dashboard or CLI.');
  } else {
    console.log('Update successful!');
    console.log('Count:', count);

    // Verify the update
    const { data: verified, error: verifyError } = await supabase
      .from('questions')
      .select('answer_2')
      .eq('topic_id', 6)
      .eq('order_index', 3)
      .single();

    if (!verifyError) {
      console.log('\nVerified answer_2:', verified.answer_2);
    }
  }
}

executeFix();
