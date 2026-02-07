/*
  # Add UPDATE policy for questions table

  1. Changes
    - Add UPDATE policy to allow anonymous and authenticated users to update questions
    - This is needed for the admin interface to update image_url and video_url
    
  2. Security
    - Allow anon and authenticated users to update questions
    - This is safe for this internal admin tool
*/

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies 
    WHERE tablename = 'questions' 
    AND policyname = 'Anyone can update questions'
  ) THEN
    CREATE POLICY "Anyone can update questions"
      ON questions
      FOR UPDATE
      TO anon, authenticated
      USING (true)
      WITH CHECK (true);
  END IF;
END $$;
