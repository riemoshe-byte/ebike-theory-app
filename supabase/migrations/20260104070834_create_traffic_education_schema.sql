/*
  # Traffic Education App Schema

  1. New Tables
    - `topics`
      - `id` (integer, primary key)
      - `title` (text) - Topic title in Hebrew
      - `video_url` (text, nullable) - YouTube video URL for topic lesson
      - `order_index` (integer) - Display order
      - `created_at` (timestamp)
    
    - `questions`
      - `id` (uuid, primary key)
      - `topic_id` (integer, foreign key) - Reference to topic
      - `question_text` (text) - Question text in Hebrew
      - `answer_1` (text) - First answer option
      - `answer_2` (text) - Second answer option
      - `answer_3` (text) - Third answer option
      - `answer_4` (text) - Fourth answer option
      - `correct_answer` (integer) - Number of correct answer (1-4)
      - `image_url` (text, nullable) - Image URL if question has image
      - `video_url` (text, nullable) - YouTube video URL if question has video
      - `order_index` (integer) - Order within topic
      - `created_at` (timestamp)

  2. Security
    - Enable RLS on all tables
    - Add policies for public read access (no authentication required for education app)
*/

-- Create topics table
CREATE TABLE IF NOT EXISTS topics (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  video_url TEXT,
  order_index INTEGER NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now()
);

-- Create questions table
CREATE TABLE IF NOT EXISTS questions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  topic_id INTEGER NOT NULL REFERENCES topics(id) ON DELETE CASCADE,
  question_text TEXT NOT NULL,
  answer_1 TEXT NOT NULL,
  answer_2 TEXT NOT NULL,
  answer_3 TEXT NOT NULL,
  answer_4 TEXT NOT NULL,
  correct_answer INTEGER NOT NULL CHECK (correct_answer BETWEEN 1 AND 4),
  image_url TEXT,
  video_url TEXT,
  order_index INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now()
);

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_questions_topic_id ON questions(topic_id);
CREATE INDEX IF NOT EXISTS idx_questions_order ON questions(topic_id, order_index);
CREATE INDEX IF NOT EXISTS idx_topics_order ON topics(order_index);

-- Enable RLS
ALTER TABLE topics ENABLE ROW LEVEL SECURITY;
ALTER TABLE questions ENABLE ROW LEVEL SECURITY;

-- Create policies for public read access
CREATE POLICY "Anyone can read topics"
  ON topics FOR SELECT
  TO anon, authenticated
  USING (true);

CREATE POLICY "Anyone can read questions"
  ON questions FOR SELECT
  TO anon, authenticated
  USING (true);
