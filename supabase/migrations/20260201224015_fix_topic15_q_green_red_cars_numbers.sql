/*
  # Fix Topic 15 Question - Car Numbers Typo

  1. Changes
    - Update question text to correct car numbers from (1) and (2) to (8) and (9)
    - Question: "אתה מתקרב בכלי רכבך לצומת שבאיור שלפניך..."

  2. Notes
    - Fixes typo where green car was labeled (1) and red car was labeled (2)
    - Correct numbers are green car (8) and red car (9)
*/

UPDATE questions
SET question_text = 'אתה מתקרב בכלי רכבך לצומת שבאיור שלפניך, ובאותו הזמן מתקרבים אליו מכונית ירוקה (8) ומכונית אדומה (9). על פי כללי מתן זכות הקדימה, כיצד עליך לנהוג?'
WHERE id = '4d82ee5b-ffd9-4dd7-a07f-8ecf021aa4ad';