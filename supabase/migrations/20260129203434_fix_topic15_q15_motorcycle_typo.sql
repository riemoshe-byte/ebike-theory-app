/*
  # Fix Topic 15 Question 15 - Replace "האופניים" with "האופנוע"

  1. Changes
    - Updates all four answers to use "האופנוע" instead of "האופניים"
    - The question mentions "רוכב אופנוע" so the answers should match
    
  2. Details
    - Question 15 in Topic 15 (order_index 14)
    - All four answers incorrectly referenced bicycle instead of motorcycle
*/

UPDATE questions
SET 
  answer_1 = REPLACE(answer_1, 'האופניים', 'האופנוע'),
  answer_2 = REPLACE(answer_2, 'האופניים', 'האופנוע'),
  answer_3 = REPLACE(answer_3, 'האופניים', 'האופנוע'),
  answer_4 = REPLACE(answer_4, 'האופניים', 'האופנוע')
WHERE topic_id = 15 
  AND order_index = 14;
