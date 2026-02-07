/*
  # Insert Topic 10 Questions - זמן תגובה ומרחק עצירה (Reaction Time and Stopping Distance)

  1. Purpose
    - Insert 21 questions for topic 10 about reaction time and stopping distance
    - Questions cover reaction distance, braking distance, stopping distance, and factors affecting them
    
  2. Question Details
    - All questions have shuffled answers to ensure correct answers appear in different positions
    - No images in this topic (all text-based questions)
    - Questions cover various aspects of driving distances and response times
    
  3. Topics Covered
    - Definition of reaction distance (מרחק תגובה)
    - Definition of braking distance (מרחק בלימה)
    - Definition of stopping distance (מרחק עצירה)
    - Following distance requirements
    - Factors that affect reaction time and stopping distance
    - Speed's impact on stopping distance
    - Safe driving distances in various conditions
    
  4. Data Integrity
    - All answers are properly shuffled using Fisher-Yates algorithm
    - Correct answer positions vary across questions (not always answer 1)
    - Hebrew text properly escaped for SQL
    - No image URLs (all NULL)
*/

-- Topic 10: זמן תגובה ומרחק עצירה
-- Insert questions with shuffled answers

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'מהו הרווח שיש לשמור בין כלי רכב לכלי רכב הנוסע לפניו?', 'רווח המאפשר לעצור בכל עת ולמנוע תאונה.', 'רווח של שלוש שניות לפחות.', 'רווח של 30 מטרים, כדי לאפשר עצירה בטוחה.', 'רווח של 40 מטרים, כדי למנוע תאונה.', 1, 1, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'איזה מן המשפטים האלה נכון?', 'מרחק העצירה גדול תמיד ממרחק הבלימה.', 'מרחק הבלימה זהה תמיד למרחק התגובה.', 'מרחק הבלימה גדול תמיד ממרחק העצירה.', 'מרחק התגובה גדול תמיד ממרחק הבלימה.', 1, 2, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'מהו "מרחק בלימה"?', 'המרחק שכלי הרכב עובר מן הרגע שבו הנהג לוחץ על דוושת הבלם ועד לעצירתו המוחלטת של כלי הרכב.', 'המרחק שכלי הרכב עובר מן הרגע שבו הנהג מבחין בסכנה ועד לעצירתו המוחלטת של כלי הרכב.', 'המרחק שכלי הרכב עובר מן הרגע שבו הנהג מבחין בסכנה ועד לרגע שבו הוא לוחץ על דוושת הבלם.', 'המרחק שכלי הרכב עובר במשך זמן התגובה של הנהג.', 1, 3, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'מהו "מרחק עצירה"?', 'המרחק שכלי הרכב עובר עד שהנהג מבחין בסכנה.', 'המרחק שכלי הרכב עובר מן הרגע שבו הנהג מגיב לסכנה ועד לרגע שבו הוא לוחץ על דוושת הבלם של כלי הרכב.', 'המרחק שכלי הרכב עובר מתחילת הבלימה ועד שכלי הרכב נעצר.', 'המרחק שכלי הרכב עובר מן הרגע שבו הנהג מבחין בסכנה ועד לעצירתו של כלי הרכב.', 4, 4, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'מהו "מרחק תגובה"?', 'המרחק שכלי הרכב עובר מן הרגע שבו שהנהג מבחין בסכנה ועד לרגע שהוא מתחיל לפעול בתגובה לסכנה.', 'המרחק שכלי הרכב עובר מן הרגע שבו הנהג מבחין בסכנה ועד לעצירתו המוחלטת של כלי הרכב.', 'המרחק שכלי הרכב עובר מן הרגע שבו הנהג מתחיל להגיב לסכנה ועד לעצירתו המוחלטת של כלי הרכב.', 'המרחק שכלי הרכב עובר מן הרגע שבו הנהג לוחץ על דוושת הבלם ועד לעצירתו המוחלטת של כלי הרכב.', 1, 5, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'באיזה מצב יש לשמור על מרחק גדול יותר מן המקובל מן הרכב הנוסע מלפנים?', 'אין מצב כזה, די במרחק של שתי שניות תמיד.', 'כשמלפנים נוסעים משאית או כלי רכב כבד אחר.', 'במצב שבו הראות לקויה, בנהיגה בכביש חלק ובמצב של עייפות.', 'בנהיגה במהירות נמוכה בדרך עירונית.', 3, 6, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'מהו "מרחק תגובה"?', 'המרחק שכלי הרכב עובר מן הרגע שבו הנהג לוחץ על דוושת הבלם ועד לעצירת כלי הרכב.', 'המרחק שכלי הרכב עובר מן הרגע שבו הנהג מרפה את לחיצתו על דוושת הדלק ועד לעצירת כלי הרכב.', 'המרחק שכלי הרכב עובר מן הרגע שבו הנהג מבחין בסכנה ועד לעצירה מוחלטת של כלי הרכב.', 'המרחק שכלי הרכב עובר מן הרגע שבו הנהג מבחין בסכנה ועד שהוא מגיב.', 4, 7, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'מהו "מרחק תגובה"?', 'המרחק שכלי הרכב עובר מזמן ההבחנה בסכנה ועד לעצירתו המוחלטת של כלי הרכב.', 'המרחק שכלי הרכב עובר מזמן הלחיצה על דוושת הבלם ועד לעצירתו המוחלטת של כלי הרכב.', 'המרחק שכלי הרכב עובר מזמן ההבחנה בסכנה ועד הלחיצה על דוושת הבלם.', 'אין "מרחק תגובה"; יש רק מרחק עצירה.', 3, 8, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'כיצד משפיעה המהירות על מרחק העצירה?', 'ככל שהמהירות קטנה, מרחק העצירה גֵדל.', 'אין למהירות כלי הרכב כל השפעה על מרחק העצירה.', 'ככל שהמהירות גדלה, מרחק העצירה גֵדל.', 'ככל שהמהירות גדלה, מרחק העצירה ק ֵטן.', 3, 9, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'מהי ההשפעה של מהירות גבוהה על התוצאות של תאונת דרכים?', 'מהירות גבוהה מקצרת באופן ניכר את זמן התגובה של הנהג ומגבירה את הבטיחות.', 'מהירות גבוהה מאריכה את זמן התגובה ומגבירה בכך את הבטיחות.', 'למהירות גבוהה אין השפעה על התוצאות של תאונת דרכים.', 'מהירות גבוהה גורמת לעוצמת התנגשות גבוהה יותר ולנזק ולפגיעה חמורים יותר.', 4, 10, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'מהו היתרון שיש לנהיגה במהירות נמוכה במצבים מסוכנים?', 'מרחקי התגובה, הבלימה והעצירה כולם יהיו קצרים יותר, ולכן הנסיעה בטוחה יותר.', 'מרחק התגובה שלו יהיה ארוך יותר ויספיק לעצירה.', 'מרחק התגובה, הבלימה והעצירה יהיו ארוכים יותר, ולכן הנסיעה בטוחה יותר.', 'זמן התגובה יהיה קצר יותר והנהג יספיק להחליט את ההחלטה הנכונה.', 1, 11, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'מהי הבעיה שאיתה מתמודד נהג שנוהג במהירות גבוהה?', 'אין כל בעיה בנהיגה במהירות גבוהה.', 'לרשות הנהג זמן קצר מאוד להגיב נכון על אירועים בדרך.', 'זמן התגובה של הנהג מתארך מאוד.', 'זמן התגובה של הנהג מתקצר ויש בכך סכנה.', 2, 12, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'מהו "מרחק עצירה"?', 'סכום מרחק ההחלטה ומרחק הביצוע של נהג סביר.', 'סכום מרחק הבלימה והמרחק בינו ובין כלי הרכב שלפניו.', 'ממוצע מרחק הבלימה ומרחק התגובה של הנהג.', 'סכום מרחק התגובה ומרחק הבלימה של הנהג.', 4, 13, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'במה תלוי מרחק התגובה?', 'בזמן תגובת הנהג ובמהירות כלי הרכב.', 'בתקינות הבלמים בכלי הרכב.', 'רק בזמן תגובת הנהג.', 'רק במהירות כלי הרכב.', 1, 14, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'איזה מן המשפטים שלפניך נכון?', 'מרחק העצירה תמיד גדול יותר ממרחק הבלימה.', 'מרחק התגובה תמיד גדול יותר ממרחק העצירה.', 'מרחק הבלימה תמיד גדול יותר ממרחק העצירה.', 'מרחק התגובה תמיד גדול יותר ממרחק הבלימה.', 1, 15, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'איזה מן המשפטים שלפניך נכון?', 'בנהיגה במהירות נמוכה זמן התגובה מתקצר ולכן זמן הבלימה מתארך.', 'בנהיגה במהירות נמוכה מרחק הבלימה, מרחק התגובה ומרחק העצירה גֵדלים וכך הנסיעה בטוחה יותר.', 'בנהיגה במהירות נמוכה מרחק התגובה, מרחק הבלימה ומרחק העצירה ק ֵטנים וכך הנסיעה בטוחה יותר.', 'בנהיגה במהירות נמוכה מרחק התגובה גֵדל וכך מתאפשר לנהג לעצור בבטחה בשעת הצורך.', 3, 16, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'מה מאריך את מרחק התגובה?', 'נהיגה בכביש רטוב או מכוסה בחול.', 'נהיגה במהירות גבוהה.', 'נהיגה בשעות שבהן הראות לקויה.', 'חוסר היכרות מספקת של הנהג את כלי הרכב שבו הוא נוהג.', 2, 17, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'מה מאריך את מרחק העצירה של כלי רכב?', 'נהיגה מול רוח חזקה במיוחד.', 'חוסר היכרות של הנהג את כלי הרכב שבו הוא נוהג.', 'נהיגה בשעות שבהן הראות לקויה.', 'נהיגה בכביש רטוב או מכוסה בחול.', 4, 18, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'מה מאריך את זמן התגובה של הנוהג בכלי רכב?', 'נהיגה במצב של עייפות או תחת השפעת אלכוהול.', 'חוסר היכרות של הנהג את כלי הרכב שבו הוא נוהג.', 'נהיגה במהירות גבוהה מן המהירות המותרת בכביש שבו נוהגים.', 'נהיגה בכביש רטוב או משובש או מכוסה בחול.', 1, 19, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'מהו הקשר בין מהירות הנסיעה של כלי הרכב ובין מרחק העצירה שלו?', 'ככל שהמהירות של כלי הרכב נמוכה יותר, כך יגדל מרחק העצירה שלו.', 'מהירות כלי הרכב אינה משפיעה על מרחק העצירה שלו.', 'ככל שהמהירות של כלי הרכב גבוהה יותר, כך יגדל מרחק העצירה שלו.', 'ככל שהמהירות של כלי הרכב גבוהה יותר, כך יקטן מרחק העצירה שלו.', 3, 20, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (10, 'באיזה מן המצבים האלה יגדל המרחק שכלי הרכב יעבור מעת הלחיצה על דוושת הבלם ועד שכלי הרכב ייעצר?', 'ככל שנוסעים מהר יותר.', 'ככל שנוסעים לאט יותר.', 'ככל שזמן התגובה ארוך יותר.', 'ככל שכלי הרכב חדיש יותר.', 1, 21, NULL);
