/*
  # Fix Topic 15 Question 29 - Correct car numbers

  1. Changes
    - In question 29 (order_index 28) of topic 15:
      - Change (1) to (8) everywhere
      - Change (2) to (9) everywhere
    - This applies to both the question text and all answers
    
  2. Details
    - The image shows cars numbered 8 and 9, not 1 and 2
    - Need to update question_text and all 4 answers
*/

UPDATE questions
SET 
  question_text = 'אתה מתקרב בכלי רכבך לצומת שבאיור שלפניך, ובאותו הזמן מכונית כחולה (8) ומכונית אדומה (9) מתקרבים אליו. לאיזה מכלי הרכב עליך לתת זכות הקדימה?',
  answer_1 = 'אף לא לאחד מהם. כלי הרכב האחרים צריכים לתת לכלי הרכב שבו אתה נוהג זכות קדימה.',
  answer_2 = 'למכונית הכחולה (8).',
  answer_3 = 'למכונית האדומה (9) ואחר כך למכונית הכחולה (8).',
  answer_4 = 'למכונית האדומה (9).'
WHERE topic_id = 15 AND order_index = 28;
