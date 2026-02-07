import { createClient } from '@supabase/supabase-js';
import dotenv from 'dotenv';
import { readFileSync } from 'fs';

dotenv.config();

const supabase = createClient(
  process.env.VITE_SUPABASE_URL,
  process.env.VITE_SUPABASE_ANON_KEY
);

async function insertTopic4Questions() {
  try {
    const questions = JSON.parse(readFileSync('./topic4_questions.json', 'utf-8'));

    console.log(`Found ${questions.length} questions to insert for topic 4`);

    // Shuffle answers for each question
    const questionsWithShuffledAnswers = questions.map((q, index) => {
      const answers = [
        { text: q.answer_1, originalIndex: 1 },
        { text: q.answer_2, originalIndex: 2 },
        { text: q.answer_3, originalIndex: 3 },
        { text: q.answer_4, originalIndex: 4 }
      ];

      // Fisher-Yates shuffle
      for (let i = answers.length - 1; i > 0; i--) {
        const j = Math.floor(Math.random() * (i + 1));
        [answers[i], answers[j]] = [answers[j], answers[i]];
      }

      // Find new position of correct answer
      const newCorrectAnswer = answers.findIndex(a => a.originalIndex === q.correct_answer) + 1;

      return {
        topic_id: q.topic_id,
        question_text: q.question_text,
        answer_1: answers[0].text,
        answer_2: answers[1].text,
        answer_3: answers[2].text,
        answer_4: answers[3].text,
        correct_answer: newCorrectAnswer,
        image_url: q.image_url,
        video_url: q.video_url || null,
        order_index: index
      };
    });

    const { data, error } = await supabase
      .from('questions')
      .insert(questionsWithShuffledAnswers)
      .select();

    if (error) {
      console.error('Error inserting questions:', error);
      return;
    }

    console.log(`Successfully inserted ${data.length} questions for topic 4`);
  } catch (err) {
    console.error('Error:', err);
  }
}

insertTopic4Questions();
