/*
  # Fix Critical Security Issues

  1. Security Changes
    - Drop insecure UPDATE policies on questions and topics tables
    - These policies allowed unrestricted access (USING true, WITH CHECK true)
    - Users should only read questions/topics, not modify them
    - Admin updates should be done through service role or backend
  
  2. Notes
    - Questions and topics remain publicly readable
    - All modifications now require service role access
    - This aligns with the app's purpose as a read-only quiz platform for users
*/

-- Drop the insecure UPDATE policy on questions table
DROP POLICY IF EXISTS "Allow updates for testing" ON questions;

-- Drop the insecure UPDATE policy on topics table  
DROP POLICY IF EXISTS "Anyone can update topics" ON topics;

-- Ensure tables still have read access (verify existing policies)
-- These should already exist but adding IF NOT EXISTS for safety

DO $$ 
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies 
    WHERE tablename = 'questions' 
    AND policyname = 'Anyone can read questions'
  ) THEN
    CREATE POLICY "Anyone can read questions"
      ON questions FOR SELECT
      TO anon, authenticated
      USING (true);
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies 
    WHERE tablename = 'topics' 
    AND policyname = 'Anyone can read topics'
  ) THEN
    CREATE POLICY "Anyone can read topics"
      ON topics FOR SELECT
      TO anon, authenticated
      USING (true);
  END IF;
END $$;