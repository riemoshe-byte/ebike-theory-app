import { createClient } from '@supabase/supabase-js';
import * as dotenv from 'dotenv';

dotenv.config();

const supabase = createClient(
  process.env.VITE_SUPABASE_URL,
  process.env.VITE_SUPABASE_ANON_KEY
);

async function shuffleAnswersForTopic6() {
  console.log('Fetching topic 6 questions...');

  const { data: questions, error: fetchError } = await supabase
    .from('questions')
    .select('*')
    .eq('topic_id', 6)
    .order('order_index', { ascending: true });

  if (fetchError) {
    console.error('Error fetching questions:', fetchError);
    return;
  }

  console.log(`Found ${questions.length} questions for topic 6`);

  for (const question of questions) {
    const answers = [
      question.answer_1,
      question.answer_2,
      question.answer_3,
      question.answer_4
    ];

    const correctAnswerIndex = question.correct_answer - 1;
    const correctAnswerText = answers[correctAnswerIndex];

    const shuffledAnswers = [...answers];
    for (let i = shuffledAnswers.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [shuffledAnswers[i], shuffledAnswers[j]] = [shuffledAnswers[j], shuffledAnswers[i]];
    }

    const newCorrectAnswerIndex = shuffledAnswers.indexOf(correctAnswerText) + 1;

    const { error: updateError } = await supabase
      .from('questions')
      .update({
        answer_1: shuffledAnswers[0],
        answer_2: shuffledAnswers[1],
        answer_3: shuffledAnswers[2],
        answer_4: shuffledAnswers[3],
        correct_answer: newCorrectAnswerIndex
      })
      .eq('id', question.id);

    if (updateError) {
      console.error(`Error updating question ${question.order_index}:`, updateError);
    } else {
      console.log(`✓ Question ${question.order_index}: Shuffled (correct answer is now #${newCorrectAnswerIndex})`);
    }
  }

  console.log('\nDone! All answers have been shuffled.');
}

shuffleAnswersForTopic6().catch(console.error);
