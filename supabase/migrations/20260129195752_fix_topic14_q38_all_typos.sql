/*
  # Fix typos in Topic 14 Question 38
  
  Fix spelling and grammar errors in question text and all 4 answers.
  
  Changes:
  - Question: "מה עליך לעשות" → "כיצד עליכם לנהוג"
  - Answer 1: Complete rewrite for clarity and proper grammar
  - Answer 2: Update to use plural form (עליכם)
  - Answer 3: Complete rewrite for clarity
  - Answer 4: Complete rewrite for clarity
*/

UPDATE questions
SET 
  question_text = 'כיצד עליכם לנהוג במצב המתואר בתצלום שלפניכם?',
  answer_1 = 'עליכם להמשיך בנסיעה בזהירות ולהתכונן לאפשרות שהולך הרגל יתחיל לחצות את הכביש.',
  answer_2 = 'עליכם לעצור ולהמתין עד שהולך הרגל ישלים את חציית הכביש.',
  answer_3 = 'עליכם לעצור ולסמן בידכם להולך הרגל שאתם מאפשרים לו לחצות את הכביש בבטחה.',
  answer_4 = 'עליכם להגביר את מהירות נסיעתכם ולחלוף על פני הולך הרגל לפני שיתחיל לחצות את הכביש'
WHERE id = '12b0cfdc-f448-40b9-a65e-8ddfcfdd72d8'
  AND topic_id = 14;
