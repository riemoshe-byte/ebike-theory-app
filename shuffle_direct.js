import { createClient } from '@supabase/supabase-js';
import * as dotenv from 'dotenv';

dotenv.config();

const supabase = createClient(
  process.env.VITE_SUPABASE_URL,
  process.env.VITE_SUPABASE_ANON_KEY
);

function shuffleArray(array) {
  const newArray = [...array];
  for (let i = newArray.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [newArray[i], newArray[j]] = [newArray[j], newArray[i]];
  }
  return newArray;
}

async function redistributeAnswers() {
  const { data: questions, error } = await supabase
    .from('questions')
    .select('*')
    .eq('topic_id', 2)
    .order('order_index');

  if (error) {
    console.error('Error fetching questions:', error);
    return;
  }

  console.log(`קראתי ${questions.length} שאלות`);

  const targetDistribution = [
    ...Array(8).fill(1),
    ...Array(8).fill(2),
    ...Array(8).fill(3),
    ...Array(9).fill(4)
  ];

  const shuffledTargets = shuffleArray(targetDistribution);

  console.log('התפלגות יעד:', shuffledTargets);

  let successCount = 0;
  let errorCount = 0;

  for (let i = 0; i < questions.length; i++) {
    const question = questions[i];
    const currentCorrect = question.correct_answer;
    const targetCorrect = shuffledTargets[i];

    const answers = [
      question.answer_1,
      question.answer_2,
      question.answer_3,
      question.answer_4
    ];

    const correctAnswerText = answers[currentCorrect - 1];

    const otherAnswers = answers.filter((_, idx) => idx !== currentCorrect - 1);
    const shuffledOthers = shuffleArray(otherAnswers);

    const newAnswers = [];
    let otherIndex = 0;
    for (let j = 0; j < 4; j++) {
      if (j === targetCorrect - 1) {
        newAnswers.push(correctAnswerText);
      } else {
        newAnswers.push(shuffledOthers[otherIndex++]);
      }
    }

    try {
      const result = await supabase
        .from('questions')
        .update({
          answer_1: newAnswers[0],
          answer_2: newAnswers[1],
          answer_3: newAnswers[2],
          answer_4: newAnswers[3],
          correct_answer: targetCorrect
        })
        .eq('id', question.id)
        .select();

      if (result.error) {
        console.error(`שגיאה בשאלה ${question.order_index}:`, result.error.message);
        errorCount++;
      } else {
        console.log(`✓ שאלה ${question.order_index}: ${currentCorrect} → ${targetCorrect}`);
        successCount++;
      }
    } catch (err) {
      console.error(`חריגה בשאלה ${question.order_index}:`, err.message);
      errorCount++;
    }
  }

  console.log(`\nהצלחות: ${successCount}, שגיאות: ${errorCount}`);

  await new Promise(resolve => setTimeout(resolve, 1000));

  const { data: updated, error: finalError } = await supabase
    .from('questions')
    .select('correct_answer')
    .eq('topic_id', 2);

  if (!finalError) {
    const distribution = { 1: 0, 2: 0, 3: 0, 4: 0 };
    updated.forEach(q => distribution[q.correct_answer]++);
    console.log('\nהתפלגות סופית:', distribution);
  } else {
    console.error('שגיאה בקריאת התפלגות סופית:', finalError);
  }
}

redistributeAnswers().then(() => {
  console.log('\nסיום');
  process.exit(0);
}).catch(err => {
  console.error('שגיאה כללית:', err);
  process.exit(1);
});
