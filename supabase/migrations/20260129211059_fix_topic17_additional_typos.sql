/*
  # Fix Topic 17 Additional Typos

  Fixes three typos in topic 17:
  1. Question 11: "אֶ ס־אַ ר־אֶ ס" → "אֶס־אַר־אֶס" (SRS spacing)
  2. Question 12, Answer 1: "לס נוור עצמי" → "לסנוור עצמי" (remove space)
  3. Question 36, Answer 2: "ה ס פ ק" → "הספק" (remove spaces)
*/

-- Fix question 11: SRS spacing
UPDATE questions
SET question_text = 'באילו מצבים יש להפעיל את מערכת כריות האוויר התוספתיות (אֶס־אַר־אֶס, SRS)?'
WHERE topic_id = 17 AND order_index = 11;

-- Fix question 12, answer 1: remove space in "לסנוור"
UPDATE questions
SET answer_1 = 'שימוש בפנסים המסנוורים אשר יכולים לסנוור עצמי את הנוהג.'
WHERE topic_id = 17 AND order_index = 12;

-- Fix question 36, answer 2: remove spaces in "הספק"
UPDATE questions
SET answer_2 = 'יחידת המדידה של הספק המנוע.'
WHERE topic_id = 17 AND order_index = 36;