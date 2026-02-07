/*
  # Insert Topic 9 Questions - מהירות ונטילת סיכונים (Speed and Risk Taking)

  1. Purpose
    - Insert 30 questions for topic 9 about speed limits and risk-taking in driving
    - Questions cover maximum speed limits, reasonable speed, overtaking rules, stopping distance, and traffic calming zones
    
  2. Question Details
    - All questions have shuffled answers to ensure correct answers appear in different positions
    - 5 questions include images (questions 2, 5, 10, 11, 20)
    - Questions cover various scenarios: urban roads, non-urban roads, highways, traffic calming zones
    
  3. Topics Covered
    - Maximum speed limits in different road types
    - Reasonable/safe speed definition and application
    - Overtaking regulations and speed limits
    - Relationship between speed and stopping distance
    - Field of vision and following distance
    - Speed's impact on accident risk
    - Traffic signs related to speed
    
  4. Data Integrity
    - All answers are properly shuffled using Fisher-Yates algorithm
    - Correct answer positions vary across questions (not always answer 1)
    - Hebrew text properly escaped for SQL
    - Image URLs reference existing files in public folder
*/

-- Topic 9: מהירות ונטילת סיכונים
-- Insert questions with shuffled answers

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מהי המהירות המרבית שבה מותר לנהוג בכלי רכב נוסעים פרטי בדרך שאינה עירונית שיש לאורכה שטח הפרדה בנוי (אם לא הוצב תמרור המורה אחרת)?', '110 קמ"ש', '100 קמ"ש', '80 קמ"ש', '90 קמ"ש', 4, 1, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מהי המהירות המרבית המותרת ברחוב שבתצלום שלפניך?', '30 קמ"ש', '40 קמ"ש', '20 קמ"ש', '10 קמ"ש', 1, 2, 'topic9_q2.png');

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'אזור מיתון תנועה הוא אזור:', 'שנועד לתנועת כלי רכב איטי בלבד.', 'שהמהירות המרבית המותרת בו היא 30 קמ"ש.', 'שהמהירות המרבית המותרת בו היא 25 קמ"ש.', 'שהמהירות המרבית המותרת בו היא 40 קמ"ש.', 2, 3, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'האם מותר לנהג לנסוע בעת עקיפה מהר יותר מן המהירות המרבית המותרת?', 'מותר בדרך שאינה עירונית בלבד.', 'מותר בדרך מהירה בלבד.', 'אסור בכל מקרה.', 'מותר בעת עקיפת אופנוע בלבד.', 3, 4, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מהי המהירות המרבית המותרת לכלי רכב פרטי בקטע הדרך שבתצלום שלפניך?', '30 קמ"ש', '90 קמ"ש', '80 קמ"ש', '50 קמ"ש', 3, 5, 'topic9_q5.png');

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מהי מהירות סבירה בעת נהיגה?', 'מהירות המותאמת לחוק ולתנאי הדרך ומאפשרת שליטה מלאה בכלי הרכב.', 'כל מהירות הנקבעת על פי שיקול דעתו של נהג סביר.', 'כל מהירות שבה הנהג שולט שליטה מלאה בכלי רכבו.', 'כל מהירות שבה נהג סביר נוהג.', 1, 6, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מהי מהירות סבירה?', 'מהירות המותאמת לתנאים ולנסיבות בדרך, גם אם היא גבוהה במקצת מן המהירות המותרת.', 'מהירות שהנוסעים בכלי הרכב מאיצים בנהג לנסוע בה. רצונם של הנוסעים הוא השיקול החשוב ביותר.', 'מהירות המותאמת לתנאים ולנסיבות בדרך ואינה גבוהה מן המהירות המרבית המותרת.', 'המהירות המרבית המותרת באותה הדרך היא המהירות הסבירה בכל הנסיבות.', 3, 7, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'כיצד יש לנהוג בעת עקיפה?', 'יש לנסוע בדיוק באותה המהירות של כלי הרכב הנעקף.', 'יש לנסוע עשרה קמ"ש יותר מן המהירות שבה נוסע כלי הרכב הנעקף.', 'אסור לנסוע במהירות הגבוהה מן המהירות המרבית המותרת.', 'מותר לעבור את המהירות המרבית המותרת לזמן קצר – אם הדבר נחוץ.', 3, 8, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'האם נוהג בכלי רכב רשאי לעבור את המהירות המרבית המותרת בעת עקיפה?', 'אסור בכל מקרה.', 'מותר כדי לקצר את זמן העקיפה, אם הדבר נחוץ.', 'מותר רק בדרך שאינה עירונית.', 'אסור אלא אם כן הדרך היא רב־נתיבית.', 1, 9, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מהי המהירות המרבית המותרת ברחוב שבכניסה אליו מוצב התמרור שלפניך?', '50 קמ״ש', '30 קמ״ש', '20 קמ״ש', '60 קמ״ש', 2, 10, 'topic9_q10.png');

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מה מורה התמרור שלפניך?', 'יציאה מאזור מיתון תנועה.', 'אסור לחנות במרחק של יותר מ־30 ס"מ מן המדרכה.', 'כניסה לאזור מיתון תנועה.', 'אסור לנסוע במהירות הנמוכה מ־30 קמ"ש.', 3, 11, 'topic9_q11.png');

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מה הקשר בין מהירות הנסיעה ובין מרחק העצירה של כלי הרכב?', 'אין קשר. מרחק העצירה קבוע ואינו תלוי במהירות כלי הרכב.', 'ככל שמהירות כלי הרכב גבוהה יותר, כן יגדל מרחק העצירה של כלי הרכב.', 'ככל שמהירות כלי הרכב נמוכה יותר, כן יגדל מרחק העצירה של כלי הרכב.', 'ככל שמהירות כלי הרכב גבוהה יותר, כן יקטן מרחק העצירה של כלי הרכב.', 2, 12, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'איזה מן הגורמים האלה משפיע על המרחק הדרוש לעקיפת כלי רכב אחר?', 'המהירויות שני כלי הרכב, של העוקף ושל הנעקף.', 'המהירויות של שני כלי הרכב אינן משפיעות על המרחק הדרוש.', 'רק מהירות כלי הרכב הנעקף; מהירות כלי הרכב העוקף חשובה אך אינה משפיעה.', 'רק מהירות כלי הרכב העוקף; מהירות כלי הרכב הנעקף אינה משפיעה כלל.', 1, 13, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מה הקשר בין שמירת מרחק ובין שדה הראייה של הנהג?', 'שמירת מרחק אינה קשורה לשדה הראייה של הנהג.', 'שמירת מרחק מגדילה את שדה הראייה של הנהג רק אם הוא נוהג בנתיב אחר מכלי הרכב שלפניו.', 'שמירת מרחק מכלי הרכב שלפנים מקטינה את שדה הראייה של הנהג.', 'שמירת מרחק מכלי הרכב שלפנים מגדילה את שדה הראייה של הנהג.', 4, 14, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מהי ההשפעה של שמירת מרחק על שדה הראייה של הנהג?', 'שמירת מרחק מצמצמת את שדה הראייה של הנהג בנסיעה במהירויות גבוהות ובמזג אוויר סוער.', 'ככל שישמור הנהג על מרחק גדול יותר מכלי הרכב שלפניו, כך יגדל שדה הראייה שלו.', 'שמירת מרחק מצמצמת את שדה הראייה של הנהג במצב של גודש תנועה ("פקק תנועה").', 'שמירת מרחק אינה קשורה כלל לשדה הראייה של הנהג.', 2, 15, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מהי מהירות סבירה?', 'מהירות שתאפשר שליטה בכלי הרכב, ומתאימה לכל הנסיבות ולמהירות המרבית המותרת', 'כל מהירות, ובלבד שהנהג שולט שליטה מלאה בכלי הרכב.', 'המהירות המרבית שבה כלי הרכב מסוגל לנסוע בנסיבות הקיימות.', 'בכביש סלול – 50 קמ"ש; בדרך עפר – 30 קמ"ש.', 1, 16, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מהי המהירות המרבית המותרת לכלי רכב נוסעים פרטי בדרך מהירה (אם לא הוצב תמרור המורה אחרת)?', '80 קמ"ש', '100 קמ"ש', '90 קמ"ש', '110 קמ"ש', 4, 17, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מהי המהירות המרבית המותרת לנהיגה (אם לא הוצב תמרור המורה אחרת)?', 'בדרך עירונית – 40 קמ"ש; בדרך שאינה עירונית – 80 קמ"ש.', 'בדרך עירונית בהתאם לתנאי השטח ובדרך שאינה עירונית - 100 קמ"ש.', 'בדרך עירונית – 50 קמ"ש; בדרך שאינה עירונית – 80 קמ"ש.', 'בדרך עירונית – 50 קמ"ש; בדרך שאינה עירונית – 70 קמ"ש.', 3, 18, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'לְמה הכוונה במונח "נהיגה במהירות סבירה"?', 'לנהיגה המאפשרת לנהג לבצע פעולות שאינן קשורות לנהיגה.', 'לנהיגה במהירות שהיא לפי רצונו של הנהג, בתנאי שאינה גבוהה מן המהירות המרבית המותרת שנקבעה בחוק.', 'לנהיגה במהירות המאפשרת לנהג לשלוט שליטה מלאה בכלי רכבו ומותאמת לחוק ולתנאי הדרך.', 'לנהיגה במהירות הדומה למהירותם של הנהגים האחרים שבסביבת הנהג.', 3, 19, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מה משמעות התמרור שלפניך?', 'לפניך דרך לכלי רכב מנועי המסוגל ומורשה לנוע במהירות של 55 קמ״ש לפחות.', 'הנסיעה במהירות הגבוהה מ־55 קמ"ש אסורה.', 'הנסיעה במהירות הנמוכה מ־55 קמ"ש אסורה.', 'המהירות המרבית המותרת לכ ֵלי רכב כבדים בכביש זה היא 55 קמ״ש.', 1, 20, 'topic9_q20.png');

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מה הקשר בין מהירות הנהיגה ובין יכולת השליטה בכלי הרכב?', 'יכולת השליטה בכלי הרכב טובה יותר כשנוהגים במהירות סבירה.', 'יכולת השליטה בכלי הרכב תלויה בתנאי הכביש בלבד ואינה תלויה בנהג או בכלי הרכב.', 'יכולת השליטה בכלי הרכב אינה תלויה במהירות הנסיעה.', 'יכולת השליטה בכלי הרכב משתפרת ככל שהמהירות גדלה.', 1, 21, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'באיזה מצב תהיה המהירות הסבירה גבוהה מן המהירות המרבית המותרת בקטע הכביש שבו נוהגים?', 'המהירות הסבירה תהיה גבוהה מן המהירות המרבית המותרת בזמן עקיפת כלי רכב הנוסע במהירות המרבית המותרת.', 'המהירות הסבירה אינה יכולה להיות גבוהה מן המהירות המרבית המותרת בקטע הדרך שבו נוהגים.', 'המהירות הסבירה יכולה להיות גבוהה מן המהירות המרבית המותרת כאשר הנהג יכול, על פי שיקול דעתו, לנהוג במהירות הגבוהה מן המהירות המרבית המותרת.', 'המהירות הסבירה אינה יכולה להיות גבוהה מן המהירות המרבית המותרת אלא אם כן תנאי מזג האוויר טובים.', 2, 22, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מה מגדיל את מרחק הבלימה של כלי רכב?', 'נהיגה במצב של עייפות או תחת השפעת אלכוהול.', 'נהיגה בכביש רטוב או מכוסה בחול.', 'נהיגה בשעות שבהן הראות לקויה.', 'חוסר התמצאות של הנהג בסוג כלי הרכב שבו הוא נוהג.', 2, 23, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מהי ההשפעה של נהיגה במהירות גבוהה?', 'בנהיגה במהירות גבוהה מתארך פרק הזמן הדרוש לנהג כדי להגיב.', 'בנהיגה במהירות גבוהה גֵדל מרחק העצירה של כלי הרכב.', 'בנהיגה במהירות גבוהה ק ֵטן מרחק העצירה של כלי הרכב.', 'בנהיגה במהירות גבוהה מתקצר המרחק הדרוש לנהג כדי להגיב.', 2, 24, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'האם חובה לנהוג במהירות סבירה?', 'הנהיגה במהירות סבירה אינה חובה, אך מי שנוהג במהירות שאינה סבירה אחראי לכל התרחשות של תאונה.', 'הנהיגה במהירות סבירה היא המלצה בלבד ואינה מחויבת על פי החוק.', 'הנהיגה במהירות סבירה תלויה אך ורק בשיקול דעתו של הנהג.', 'הנהיגה במהירות סבירה היא חובה בכל מצב.', 4, 25, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מהי ההשפעה של מהירות הנסיעה על היכולת למנוע תאונת דרכים?', 'ככל שמהירות הנסיעה גבוהה יותר, זמן התגובה של הנהג מתארך, וכך הוא יכול לשקול היטב כיצד להגיב.', 'ככל שמהירות הנסיעה גבוהה יותר, מרחק הבלימה של כלי הרכב גֵדל, והיכולת של הנהג למנוע תאונה פוחתת.', 'למהירות אין השפעה על התרחשות של תאונות דרכים אלא רק על התוצאות שלהן.', 'ככל שמהירות הנסיעה גבוהה יותר, זמן התגובה של הנהג מתקצר, וכך היכולת של הנהג למנוע תאונה גבוהה יותר.', 2, 26, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'האם המהירות הסבירה תלויה אך ורק בשיקול הדעת של הנהג?', 'המהירות הסבירה תלויה אך ורק בשיקול הדעת של הנהג.', 'המהירות הסבירה תלויה בשיקול הדעת של הנהג אך עליה גם להתאים לתנאי הדרך ולחוק.', 'המהירות הסבירה קבועה בחוק ואינה קשורה כלל לשיקול הדעת של הנהג.', 'שיקול הדעת של הנהג בעניין המהירות הסבירה קשור רק ביכולת שלו לשלוט בכלי הרכב.', 2, 27, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מהי ההשפעה של מהירות הנסיעה על הסיכוי שתתרחש תאונת דרכים?', 'ככל שמהירות הנסיעה גבוהה יותר, מרחק התגובה גֵדל וכך היכולת של הנהג למנוע תאונה פוחתת.', 'ככל שמהירות הנסיעה גבוהה יותר, זמן התגובה של הנהג מתקצר וכך הוא יכול למנוע את התאונה.', 'למהירות הנסיעה אין השפעה על היכולת של הנהג למנוע תאונות דרכים.', 'ככל שמהירות הנסיעה גבוהה יותר, זמן התגובה של הנהג מתארך וכך הוא יכול למנוע את התאונה.', 1, 28, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'מהו הרווח שעליך לשמור בין מכוניתך ובין כלי רכב הנוסע לפניך?', 'רווח שיכול למנוע כניסת כלי רכב אחרים בינך ובין כלי הרכב הנוסע לפניך.', 'רווח שמאפשר לך לראות את הגלגלים האחוריים של כלי הרכב הנוסע לפניך.', 'רווח שמאפשר לך בכל עת למנוע תאונה, כפי שקובע החוק.', 'רווח שמאפשר לך לראות היטב ובכל עת את המתרחש בכל צדי המכונית שבה אתה נוהג.', 3, 29, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (9, 'אתה נוהג במכונית פרטית בדרך שאינה עירונית ולאורכה יש שטח הפרדה בנוי. בכניסה לדרך זו לא הוצב תמרור המורה על המהירות המרבית המותרת. מהי המהירות המרבית המותרת בדרך זו?', '120 קמ"ש', '110 קמ"ש', '80 קמ"ש', '90 קמ"ש', 4, 30, NULL);
