/*
  # Fix Topic 15 Question 27 - Correct car numbers

  1. Changes
    - In question 27 (order_index 26) of topic 15:
      - Change (1) to (8) everywhere
      - Change (2) to (9) everywhere
    - This applies to both the question text and all answers
    
  2. Details
    - The image shows cars numbered 8 and 9, not 1 and 2
    - Need to update question_text and all 4 answers
*/

UPDATE questions
SET 
  question_text = 'אתה מתקרב בכלי רכבך לצומת שבאיור שלפניך, ובאותו הזמן מתקרבים אל הצומת מכונית אדומה (8) מימין ומכונית ירוקה (9) משמאל. על פי כללי מתן זכות הקדימה, מה צריך להיות סדר כניסת כלי הרכב לצומת שלפניך?',
  answer_1 = 'כלי הרכב שבו אתה נוהג ייכנס ראשון, אחריו תיכנס המכונית הירוקה (9) שמשמאל, ולבסוף תיכנס המכונית האדומה (8) שמימין.',
  answer_2 = 'המכונית הירוקה (9) שמשמאל תיכנס ראשונה, אחריה תיכנס המכונית האדומה (8) שמימין, ולבסוף ייכנס כלי הרכב שבו אתה נוהג.',
  answer_3 = 'כלי הרכב שבו אתה נוהג ייכנס ראשון, אחריו תיכנס המכונית האדומה (8) שמימין, ולבסוף תיכנס המכונית הירוקה (9) שמשמאל.',
  answer_4 = 'המכונית האדומה (8) שמימין תיכנס ראשונה, אחריה ייכנס כלי הרכב שבו אתה נוהג, ולבסוף תיכנס המכונית הירוקה (9) שמשמאל.'
WHERE topic_id = 15 AND order_index = 26;
