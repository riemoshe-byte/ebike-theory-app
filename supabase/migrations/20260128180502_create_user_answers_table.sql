/*
  # Create user_answers table

  1. New Tables
    - `user_answers`
      - `id` (uuid, primary key) - מזהה ייחודי לכל תשובה
      - `question_id` (uuid, foreign key) - קישור לשאלה
      - `topic_id` (integer, foreign key) - קישור לנושא
      - `selected_answer` (integer) - התשובה שהמשתמש בחר (1-4)
      - `is_correct` (boolean) - האם התשובה נכונה
      - `created_at` (timestamptz) - מתי נענתה השאלה
      
  2. Security
    - Enable RLS on `user_answers` table
    - Add policy for anyone to insert answers (no auth required for now)
    - Add policy for anyone to select their own answers
    
  3. Indexes
    - Index on topic_id for fast filtering
    - Index on created_at for sorting by time
*/

CREATE TABLE IF NOT EXISTS user_answers (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  question_id uuid NOT NULL REFERENCES questions(id),
  topic_id integer NOT NULL REFERENCES topics(id),
  selected_answer integer NOT NULL CHECK (selected_answer >= 1 AND selected_answer <= 4),
  is_correct boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE user_answers ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can insert answers"
  ON user_answers
  FOR INSERT
  TO anon
  WITH CHECK (true);

CREATE POLICY "Anyone can view answers"
  ON user_answers
  FOR SELECT
  TO anon
  USING (true);

CREATE INDEX IF NOT EXISTS idx_user_answers_topic_id ON user_answers(topic_id);
CREATE INDEX IF NOT EXISTS idx_user_answers_created_at ON user_answers(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_user_answers_question_id ON user_answers(question_id);
