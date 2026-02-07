/*
  # Fix Topic 14 Question 38 - Complete Question and Answers

  1. Changes
    - Updates question text for the pedestrian crossing scenario
    - Updates all four answer options
    - Sets correct answer to option 1
    
  2. Details
    - Question 38 in Topic 14 about pedestrian right of way
    - Changes from intersection priority question to pedestrian crossing scenario
*/

UPDATE questions
SET 
  question_text = 'כיצד עליכם לנהוג במצב המתואר בתצלום שלפניכם?',
  answer_1 = 'עליכם לעצור ולהמתין עד שהולך הרגל ישלים את חציית הכביש.',
  answer_2 = 'עליכם לעצור ולסמן בידכם להולך הרגל שאתם מאפשרים לו לחצות את הכביש בבטחה.',
  answer_3 = 'עליכם להגביר את מהירות נסיעתכם ולחלוף על פני הולך הרגל לפני שיתחיל לחצות את הכביש',
  answer_4 = 'עליכם להמשיך בנסיעה בזהירות ולהתכונן לאפשרות שהולך הרגל יתחיל לחצות את הכביש',
  correct_answer = 1
WHERE topic_id = 14 
  AND question_text LIKE '%אתם מתקרבים בכלי רכבכם לצומת שבאיור שלפניכם, ובאותו הזמן מתקרבים אליו מכונית ומשאית%';
