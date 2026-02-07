/*
  # Fix Questions Table RLS - Admin Only Access

  1. Security Changes
    - Drop insecure "Anyone can update questions" policy
    - Add admin-only policies for UPDATE, DELETE, and INSERT operations
    - Keep public read access for questions (needed for the game)
    
  2. New Policies
    - SELECT: Public access (anon + authenticated) - needed for game
    - INSERT: Admin only (authenticated users with admin role)
    - UPDATE: Admin only (authenticated users with admin role)
    - DELETE: Admin only (authenticated users with admin role)
    
  3. Admin Role Check
    - Admins must have `role: 'admin'` in their JWT app_metadata
    - Set via: UPDATE auth.users SET raw_app_meta_data = '{"role": "admin"}' WHERE email = 'admin@example.com'
    
  4. Notes
    - Regular users can still read all questions for the quiz game
    - Only authenticated admins can modify the questions database
    - This prevents unauthorized modifications while keeping the game functional
*/

-- Drop the insecure policy that allows anyone to update questions
DROP POLICY IF EXISTS "Anyone can update questions" ON questions;

-- Create admin-only policy for INSERT
CREATE POLICY "Only admins can insert questions"
  ON questions
  FOR INSERT
  TO authenticated
  WITH CHECK (
    (auth.jwt()->>'role')::text = 'admin'
  );

-- Create admin-only policy for UPDATE
CREATE POLICY "Only admins can update questions"
  ON questions
  FOR UPDATE
  TO authenticated
  USING (
    (auth.jwt()->>'role')::text = 'admin'
  )
  WITH CHECK (
    (auth.jwt()->>'role')::text = 'admin'
  );

-- Create admin-only policy for DELETE
CREATE POLICY "Only admins can delete questions"
  ON questions
  FOR DELETE
  TO authenticated
  USING (
    (auth.jwt()->>'role')::text = 'admin'
  );

-- Ensure the public read policy still exists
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
END $$;

-- Also fix topics table security (same issue)
DROP POLICY IF EXISTS "Anyone can update topics" ON topics;

-- Create admin-only policy for INSERT on topics
CREATE POLICY "Only admins can insert topics"
  ON topics
  FOR INSERT
  TO authenticated
  WITH CHECK (
    (auth.jwt()->>'role')::text = 'admin'
  );

-- Create admin-only policy for UPDATE on topics
CREATE POLICY "Only admins can update topics"
  ON topics
  FOR UPDATE
  TO authenticated
  USING (
    (auth.jwt()->>'role')::text = 'admin'
  )
  WITH CHECK (
    (auth.jwt()->>'role')::text = 'admin'
  );

-- Create admin-only policy for DELETE on topics
CREATE POLICY "Only admins can delete topics"
  ON topics
  FOR DELETE
  TO authenticated
  USING (
    (auth.jwt()->>'role')::text = 'admin'
  );

-- Ensure the public read policy still exists for topics
DO $$ 
BEGIN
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