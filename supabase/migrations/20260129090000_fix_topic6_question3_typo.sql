/*
  # Fix typo in Topic 6 Question 3

  1. Changes
    - Update answer_2 in question 3 of topic 6
    - Fix typo: "ששתה לידי הנהג" → "שנהג במכונית"

  2. Details
    - Original: "רק לחבר ששתה לידי הנהג יש אחריות להתרחשות התאונה"
    - Corrected: "רק לחבר שנהג במכונית יש אחריות להתרחשות התאונה"
*/

UPDATE questions
SET answer_2 = 'רק לחבר שנהג במכונית יש אחריות להתרחשות התאונה.'
WHERE topic_id = 6 AND order_index = 3;
