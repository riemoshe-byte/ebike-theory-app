/*
  # Fix Topic 18 Question 1 Answer 1 Typo

  1. Changes
    - Fix answer_1 in topic 18, question 1
    - Change "P." to "R." for automatic transmission in reverse gear
    - Correct text: "להילוך אחורי (בתיבת הילוכים אוטומטית - R.)"
*/

UPDATE questions
SET answer_1 = 'יש להפעיל את בלם החנייה, להפנות את הגלגלים הקדמיים לשפת הכביש ולשלב להילוך אחורי (בתיבת הילוכים אוטומטית - R.)'
WHERE topic_id = 18
  AND question_text = 'כיצד יש להחנות כלי רכב בירידה?'
  AND order_index = 1;
