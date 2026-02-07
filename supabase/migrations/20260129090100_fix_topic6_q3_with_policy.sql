/*
  # Fix typo in Topic 6 Question 3 with temporary update policy

  1. Changes
    - Add temporary update policy for questions table
    - Update answer_2 in question 3 of topic 6
    - Remove temporary update policy

  2. Details
    - Fix typo: "ששתה לידי הנהג" → "שנהג במכונית"
*/

-- Add temporary update policy
CREATE POLICY "Temporary update for data fix" ON questions
  FOR UPDATE
  TO anon
  USING (true)
  WITH CHECK (true);

-- Apply the fix
UPDATE questions
SET answer_2 = 'רק לחבר שנהג במכונית יש אחריות להתרחשות התאונה.'
WHERE topic_id = 6 AND order_index = 3;

-- Remove the temporary policy
DROP POLICY "Temporary update for data fix" ON questions;
