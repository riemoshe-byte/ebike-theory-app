import { createClient } from '@supabase/supabase-js';
import dotenv from 'dotenv';
import fs from 'fs';

dotenv.config();

const supabase = createClient(
  process.env.VITE_SUPABASE_URL,
  process.env.VITE_SUPABASE_ANON_KEY
);

async function applyMigration() {
  const migrationSQL = fs.readFileSync(
    './supabase/migrations/20260129090000_fix_topic6_question3_typo.sql',
    'utf8'
  );

  // Extract just the UPDATE statement (skip comments)
  const updateStatement = migrationSQL
    .split('\n')
    .filter(line => !line.trim().startsWith('/*') &&
                    !line.trim().startsWith('*') &&
                    !line.trim().startsWith('*/') &&
                    line.trim() !== '')
    .join('\n');

  console.log('Executing:', updateStatement);

  try {
    const { data, error } = await supabase.rpc('exec_sql', {
      query: updateStatement
    });

    if (error) {
      console.error('Error:', error);
    } else {
      console.log('Migration applied successfully!');
    }
  } catch (err) {
    console.error('Exception:', err.message);

    // Try direct update instead
    console.log('\nTrying direct update...');
    const { data, error } = await supabase
      .from('questions')
      .update({ answer_2: 'רק לחבר שנהג במכונית יש אחריות להתרחשות התאונה.' })
      .eq('topic_id', 6)
      .eq('order_index', 3)
      .select();

    if (error) {
      console.error('Update error:', error);
    } else {
      console.log('Direct update result:', data);
    }
  }
}

applyMigration();
