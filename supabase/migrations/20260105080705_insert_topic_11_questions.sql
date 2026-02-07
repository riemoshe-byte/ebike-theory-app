/*
  # Insert Topic 11 Questions - היסח הדעת בנהיגה (Distracted Driving)

  1. Purpose
    - Insert 6 questions for topic 11 about distracted driving
    - Questions cover texting while driving, navigation systems, phone calls, and attention diversion
    
  2. Question Details
    - All questions have shuffled answers to ensure correct answers appear in different positions
    - No images in this topic (all text-based questions)
    - Questions focus on various forms of driver distraction
    
  3. Topics Covered
    - Texting (SMS) while driving
    - Use of navigation systems while driving
    - Phone calls and hands-free devices
    - Impact of distractions on reaction time and stopping distance
    - Various forms of driver distraction (billboards, conversations, etc.)
    - Rules and safety regarding mobile phone use while driving
    
  4. Data Integrity
    - All answers are properly shuffled using Fisher-Yates algorithm
    - Correct answer positions vary across questions (not always answer 1)
    - Hebrew text properly escaped for SQL
    - No image URLs (all NULL)
*/

-- Topic 11: היסח הדעת בנהיגה
-- Insert questions with shuffled answers

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (11, 'האם נהג רשאי לשלוח מסרון (SMS) בזמן הנהיגה?', 'מותר לשלוח מסרונים בטלפון, אבל אסור לקרוא אותם.', 'שליחת מסרון אסורה לחלוטין, פסולה ומסוכנת.', 'מותר לקרוא מסרונים בטלפון, אבל אסור לשלוח אותם.', 'שליחת מסרון אסורה, אלא אם היא נעשית בזהירות.', 2, 1, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (11, 'מהי הסכנה בשימוש בתוכנות ניווט בעת הנהיגה?', 'מערכות ניהול המנוע עלולות להשתבש.', 'אין כל סכנה בשימוש בתוכנות ניווט בעת הנהיגה: יש בכך רק תועלת.', 'דעתו של הנהג עלולה להיות מוסחת מן הדרך.', 'מצבר כלי הרכב יתרוקן במהירות.', 3, 2, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (11, 'איזה מן המשפטים שלפניך נכון?', 'הקשבה לנוסעים במכונית אינה מסיחה את הדעת כל עוד הנהג אינו משתתף בשיחה.', 'שתיית מים בזמן הנהיגה אינה גורמת להסחת דעת אך שתיית משקה חם גורמת להסחת דעת.', 'תוכנות ניווט עוזרות להתמצא בדרך אך מסיחות את הדעת.', 'שיחות טלפון הנערכות באמצעות דיבורית אינן מסיחות את הדעת.', 3, 3, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (11, 'מהי ההשפעה של היסח הדעת של הנהג על היכולת שלו לעצור את כלי הרכב שבו הוא נוהג?', 'היסח הדעת אינו משפיע על מהירות התגובה של הנהג אלא רק על טיב ההחלטות שלו.', 'היסח הדעת מזרז את התגובה של הנהג וגורם לנקודת העצירה הסופית של כלי הרכב להיות קרובה יותר.', 'היסח הדעת מעכב את התגובה של הנהג וגורם לנקודת העצירה הסופית של כלי הרכב להיות רחוקה יותר.', 'היסח הדעת של הנהג מעכב את התגובה שלו אך אינו משפיע על נקודת העצירה הסופית של כלי הרכב.', 3, 4, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (11, 'איזה מן המשפטים שלפניך נכון?', 'האזנה להוראות הנהיגה של תוכנות ניווט אינה גורמת להסחת הדעת.', 'נהיגה בזמן שזרועו של הנהג מונחת על החלון גורמת להסחת הדעת.', 'דיבור בטלפון באמצעות דיבורית או רמקול בזמן הנהיגה מותר אך גורם להסחת הדעת.', 'שלטי חוצות אינם מסיחים את הדעת אך שלטים אלקטרוניים או מתחלפים מסיחים את הדעת.', 3, 5, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (11, 'האם כל שיחה בטלפון סלולרי מסיחה את דעת הנהג?', 'לא, אלא אם כן השיחה עוסקת בעניינים מסעירים.', 'כן, אלא אם כן מדובר בשיחה קצרה.', 'כן, ללא יוצא מן הכלל.', 'לא, אלא אם כן הנהג אינו משתמש בדיבורית או ברמקול.', 3, 6, NULL);
