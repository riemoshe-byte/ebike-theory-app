/*
  # Fix Topic 16 Question 23 - Answer 3 typo

  1. Changes
    - Fix typo in answer 3 of question 23 (order_index 22) in topic 16
    - Change "כל י הרכב" to "כלי הרכב"
*/

UPDATE questions
SET answer_3 = 'רק כאשר כלי הרכב שהנהג רוצה לעקוף נוסעים לאט ובשולי הכביש.'
WHERE topic_id = 16 AND order_index = 22;
