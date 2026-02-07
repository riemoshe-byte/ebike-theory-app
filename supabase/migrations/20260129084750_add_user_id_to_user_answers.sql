/*
  # Add User ID to User Answers Table
  
  1. Changes
    - Add user_id column to user_answers table
    - Set default to auth.uid() for authenticated users
    - Add index on user_id for fast filtering
    - Drop existing RLS policies
    - Create new RLS policies that filter by user_id
    
  2. Security
    - Users can only insert their own answers
    - Users can only view their own answers
    - Each user's data is completely isolated
    
  3. Important Notes
    - Existing data will be deleted as we cannot associate it with specific users
    - From now on, anonymous authentication will create a unique user ID per device
*/

-- Drop existing policies
DROP POLICY IF EXISTS "Anyone can insert answers" ON user_answers;
DROP POLICY IF EXISTS "Anyone can view answers" ON user_answers;

-- Add user_id column (nullable for now to handle migration)
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns 
    WHERE table_name = 'user_answers' AND column_name = 'user_id'
  ) THEN
    ALTER TABLE user_answers ADD COLUMN user_id uuid REFERENCES auth.users(id);
  END IF;
END $$;

-- Delete all existing answers since we can't associate them with users
TRUNCATE TABLE user_answers;

-- Make user_id NOT NULL now that table is empty
ALTER TABLE user_answers ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE user_answers ALTER COLUMN user_id SET DEFAULT auth.uid();

-- Create index on user_id
CREATE INDEX IF NOT EXISTS idx_user_answers_user_id ON user_answers(user_id);

-- Create new RLS policies that filter by user
CREATE POLICY "Users can insert own answers"
  ON user_answers
  FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can view own answers"
  ON user_answers
  FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Anon users can insert own answers"
  ON user_answers
  FOR INSERT
  TO anon
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Anon users can view own answers"
  ON user_answers
  FOR SELECT
  TO anon
  USING (auth.uid() = user_id);