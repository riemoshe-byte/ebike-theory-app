/*
  # Insert Topic 8 Questions - Two-Wheeled Vehicles: Electric Bicycles

  1. New Data
    - Inserts 58 questions for topic_id = 8
    - Questions cover electric bicycle regulations, safety, equipment, and riding rules
    - Answers are shuffled to ensure correct answers are in different positions
    - All questions are in Hebrew

  2. Changes
    - Questions numbered 1-58 with order_index matching question numbers
    - Each question has 4 answer options with shuffled positions
    - correct_answer values range from 1-4 (randomized distribution)
*/

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'על פי החוק, האם אופניים עם מנוע עזר נחשבים לכלי רכב?', 'כן, בתנאי שהרוכב עליהם בעל רישיון נהיגה.', 'כן.', 'כן, בתנאי שלמנוע העזר שמותקן בהם יש הספק של יותר מ-250 וואט.', 'לא.', 2, 1, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'על פי החוק, האם רוכב אופניים עם מנוע עזר נחשב לעובר דרך?', 'לא.', 'כן, בתנאי שהוא בעל רישיון נהיגה שדרגתו B לפחות.', 'כן, בתנאי שהוא רוכב בכביש.', 'כן.', 4, 2, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'מה הם "אופניים עם מנוע עזר"?', 'כל כלי רכב שלו שני גלגלים, המורכבים זה אחרי זה, שרשאי לנוע בכביש.', 'תלת-אופן.', 'כל כלי רכב שלו שני גלגלים, המורכבים זה אחרי זה, ומונע במנוע בנזין.', 'כלי רכב שלו שני גלגלים, המורכבים זה אחרי זה, ומותקן בו מנוע חשמלי.', 4, 3, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'האם רוכב אופניים עם מנוע עזר חייב לציית לתמרורים?', 'כן.', 'כן, בתנאי שיש לו רישיון נהיגה.', 'לא.', 'כן, בתנאי שמלאו לו 18 שנים.', 1, 4, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'האם מותר לחצות מעבר חצייה להולכי רגל ברכיבה על אופניים עם מנוע עזר?', 'כן, בתנאי שלרוכב יש רישיון נהיגה.', 'לא, אבל מותר לרוכב להוביל את האופניים על מעבר החצייה.', 'כן, בתנאי שלרוכב מלאו 18 שנים.', 'לא, אלא אם כן אין הולכי רגל במעבר החצייה.', 2, 5, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'האם רוכב על אופניים עם מנוע עזר חייב לתת זכות קדימה להולכי רגל החוצים במעבר החצייה?', 'כן, בתנאי שיש לו רישיון נהיגה.', 'לא.', 'כן, בתנאי שמלאו לו 18 שנים.', 'כן.', 4, 6, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'מאיזה גיל מותר לרכוב על אופניים עם מנוע עזר?', 'מגיל 14 שנים.', 'מגיל 16 שנים.', 'מגיל 12 שנים.', 'מגיל 18 שנים.', 2, 7, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'האם מותר לרכוב על אופניים חשמליים שאינם עומדים בדרישות התקן לאופניים עם מנוע עזר?', 'כן.', 'כן, בתנאי שהנסיעה קצרה.', 'לא.', 'לא, אלא אם כן הרכיבה היא על המדרכה בלבד.', 3, 8, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'האם מותר להסיע נוסע נוסף באופניים עם מנוע עזר?', 'כן, בתנאי שהאופניים מצוידים במנוע בעל הספק מקסימלי.', 'כן, בתנאי שמלאו לרוכב 16 שנים.', 'כן, בתנאי שהרוכבים חובשים קסדות.', 'כן, בתנאי שהאופניים מיועדים לכך.', 4, 9, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'היכן בכביש על רוכב האופניים עם מנוע עזר לנסוע?', 'במרכז הכביש.', 'אין חשיבות למקום הנסיעה.', 'קרוב ככל האפשר לצידו הימני של הכביש.', 'קרוב ככל האפשר לצידו השמאלי של הכביש.', 3, 10, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'האם מותר לאדם שנמצא במצב של חוסר שליטה באופניים לרכוב על אופניים עם מנוע עזר?', 'כן, למרחק נסיעה קצר ורק הביתה.', 'לא, הרכיבה במצב כזה אסורה לחלוטין.', 'כן, אבל רק לצורך בדיקת האופניים.', 'לא, אלא אם כן הרכיבה היא על המדרכה בלבד.', 2, 11, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'האם שוטר רשאי לדרוש מרוכב אופניים עם מנוע עזר לעבור בדיקת דם כדי לבדוק אם יש בדמו אלכוהול או סמים?', 'שוטר אינו רשאי בשום מצב לדרוש מן הרוכב לעבור בדיקה מכל סוג שהוא.', 'רק בתנאי שבידי השוטר צו של בית משפט המתיר דרישה כזו.', 'שוטר רשאי לדרוש ממנו לעבור בדיקה לקביעת רמת אלכוהול אך אינו רשאי לדרוש ממנו לעבור בדיקה לסמים.', 'שוטר רשאי לדרוש מן הרוכב לעבור בדיקת דם אם יש לו חשד סביר שהוא רוכב בהשפעת אלכוהול או סמים.', 4, 12, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'כיצד משפיעה המהירות על השליטה באופניים החשמליים?', 'השליטה באופניים החשמליים טובה יותר כשרוכבים במהירות סבירה.', 'השליטה באופניים החשמליים משתפרת ככל שהמהירות גדלה.', 'השליטה באופניים החשמליים תלויה בתנאי הכביש בלבד ואינה תלויה ברוכב או באופניים.', 'השליטה באופניים החשמליים אינה תלויה במהירות הנסיעה.', 1, 13, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'האם מותר לרכוב באופניים עם מנוע עזר על מדרכה?', 'לא.', 'כן, אבל רק אם הכביש חסום.', 'כן.', 'לא, אלא אם אין הולכי רגל על המדרכה.', 1, 14, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'בכניסה לדרך מוצב התמרור הזה, האם הכניסה לדרך זו מותרת לאופניים?', 'הכניסה לדרך זו אסורה לאופניים.', 'הכניסה לדרך זו מותרת לאופניים, ובלבד שהרוכב יקפיד על רכיבה זהירה.', 'כן, אבל הרכיבה מותרת בשולי הדרך בלבד.', 'כן, הכניסה לדרך זו מותרת לאופניים.', 1, 15, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'איזה מן האביזרים האלה אינו חייב להימצא על אופניים חשמליים בעת רכיבה בלילה?', 'מחזירי אור על דוושות האופניים הזוהרים בצבע צהוב.', 'מחזירי אור על גלגלי האופניים.', 'פנס קבוע מלפנים המפיץ אור לבן הנראה ממרחק של 150 מטר.', 'פנס קבוע מאחור המפיץ אור אדום.', 2, 16, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'איזה מן המשפטים שלפניך נכון בנוגע לאביזרי החובה לאופניים חשמליים?', 'חובה לצייד אופניים חשמליים ב"סבל" אחורי, במראה ובפנס קדמי.', 'חובה לצייד אופניים חשמליים בפעמון, בבלם ובמחזיר אור אחורי.', 'חובה לצייד אופניים חשמליים ברגלית, בפעמון ובמחזיר אור הזוהר בצבע צהוב.', 'חובה לצייד אופניים חשמליים בפעמון, במחווני איתות ובמחזיר אור הזוהר בצבע אדום.', 2, 17, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'באיזה מקרה רוכב אופניים עם מנוע עזר חייב לאותת?', 'כאשר הוא מתקרב למפגש מסילת ברזל הכולל מחסום.', 'כאשר הוא מגיע לעלייה ארוכה.', 'כאשר הוא מגיע לירידה תלולה.', 'כאשר הוא מתכוון לסטות מנתיב נסיעתו.', 4, 18, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'מהי המהירות שמעליה החוק מחייב ניתוק של המנוע באופניים עם מנוع עזר?', '25 קמ"ש.', '40 קמ"ש בדרך עירונית ו-60 קמ"ש בדרך שאינה עירונית.', '20 קמ"ש.', '25 קמ"ש בדרך עירונית, 40 קמ"ש בדרך שאינה עירונית ו-60 קמ"ש בדרך שבה שטח הפרדה בנוי.', 1, 19, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'כיצד על רוכב אופניים עם מנוע עזר לנהוג כאשר הוא מתקרב לצומת שבו מוצב רמזור שאורו הצהוב מהבהב?', 'עליו להאט, ואף לעצור אם צריך, על פי החוק ותנאי הדרך.', 'עליו להאיץ לפני שהאור ברמזור יתחלף לאדום.', 'עליו לעצור בכל מקרה לפני הכניסה לצומת.', 'עליו להאט ולתת זכות קדימה רק לכלי רכב הבאים משמאל.', 3, 20, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'באיזה מן הדרכים האלה אסור לאופניים עם מנוע עזר לנסוע?', 'בדרך שאינה עירונית.', 'בדרך מהירה.', 'בשביל אופניים.', 'בדרך עירונית.', 2, 21, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'האם התקנות והתמרורים המיועדים לנוהגים בכלי רכב מחייבים גם רוכבי אופניים חשמליים?', 'לא.', 'כן, אבל רק בנסיעה בדרך עירונית.', 'כן, אבל רק אם לרוכב מלאו 18 שנים ויש לו רישיון נהיגה.', 'כן, בכל מקרה.', 4, 22, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'אתה רוכב על אופניים חשמליים ובנתיב שמימינך מסומן על גבי הכביש התמרור שלפניך. כיצד עליך לנהוג?', 'עליך להמשיך בנסיעה בנתיב הנוכחי.', 'עליך לבחור בנתיב הפנוי ביותר.', 'עליך להתעלם מן התמרור כי הוא מיועד רק לרוכבי אופנוע.', 'עליך לעבור לנסיעה בנתיב המסומן בתמרור זה.', 4, 23, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'האם שוטר רשאי לעצור נסיעה של אופניים חשמליים כאשר הרוכב אינו מציית להוראות החוק?', 'כן, והוא אף רשאי להוציא את האוויר מגלגלי האופניים כדי למנוע המשך רכיבה.', 'שוטר רשאי לעצור נסיעה של אופניים חשמליים רק אם מלאו לרוכב 18 שנים.', 'רק קצין משטרה מדרגת מפקח ומעלה רשאי לעצור את הנסיעה של אופניים חשמליים.', 'שוטר אינו רשאי לעצור נסיעה של אופניים חשמליים אם לרוכב יש רישיון נהיגה.', 1, 24, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'לרוחב הכביש מסומן הסימון שלפניך. מה משמעותו?', 'קו עצירה לפני צומת.', 'מעבר חצייה לרוכבי אופניים ולהולכי רגל.', 'מעבר חצייה לרוכבי אופניים.', 'נתיב לתחבורה ציבורית.', 3, 25, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'מהו הרווח שעל רוכב אופניים עם מנוע עזר לשמור מכלי רכב הנוסע לפניו?', 'רווח שיאפשר לרוכב לראות את הנעשה לפני כלי הרכב שנוסע לפניו.', 'עליו לשמור על רווח של שני מטרים לפחות בין האופניים ובין כלי הרכב שנוסע לפניו.', 'אין חשיבות לרווח שרוכב אופניים חשמליים צריך לשמור מכלי הרכב שנוסע לפניו.', 'רווח שיאפשר לרוכב לעצור בבטחה במקרה שכלי הרכב שנוסע לפניו יעצור.', 4, 26, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'כאשר רוכבים על אופניים עם מנוע עזר, מה היתרון בשמירה על רווח צד בין הרוכב ובין כלי רכב חונים?', 'שמירה על רווח צד מאפשרת לרוכב להימנע מפגיעה שעלולה להתרחש אם נהג או נוסע יפתחו בפתאומיות את דלת כלי רכבם.', 'אין כל יתרון בשמירה על רווח צד. להפך, בטוח יותר לרכוב בצד הימני ביותר של הנתיב, קרוב ככל האפשר למכוניות שחונות.', 'שמירה על רווח צד מאפשרת לכלי רכב חונים לצאת מן החניה במהירות.', 'שמירה על רווח צד מאפשרת לרוכב לפנות ימינה בצורה בטוחה יותר.', 1, 27, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'כאשר רוכבים בירידה תלולה על אופניים עם מנוע עזר, איזו סכנה עלולה להיווצר בעת בלימה פתאומית?', 'בלמים שהתחממו יתר על המידה עלולים לתפקד באופן לקוי במקרה של בלימה פתאומית.', 'אין כל סכנה בבלימה פתאומית, למעט בבלימה בתוך עקומה בדרך.', 'אין כל סכנה בבלימה פתאומית, למעט בתנאי מזג אוויר קיצוניים.', 'הגלגלים עלולים להתפרק ולגרום לרוכב לאבד שליטה על האופניים.', 1, 28, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'למה תגרום בלימה חזקה בזמן פנייה ברכיבה כאשר רוכבים על אופניים עם מנוע עזר?', 'לנזק למנגנון הבלימה.', 'להחלקת הגלגל האחורי.', 'להגברת המהירות של האופניים.', 'להרמת הגלגל הקדמי באוויר.', 2, 29, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'כיצד יש לנהוג כדי להימנע מהחלקה של אופניים עם מנוע עזר בשעת הרכיבה?', 'יש לנסוע במהירות סבירה, תוך שימוש נכון ומבוקר בבלמים והאצה מבוקרת.', 'יש ללחוץ לחיצה חזקה וממושכת על דוושת הבלם הקדמי.', 'יש לסובב את הכידון ימינה לייצוב האופניים.', 'יש לנסוע במהירות הדומה למהירותם של כלי הרכב האחרים בדרך.', 1, 30, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'לפניך מוצב התמרור הזה: מה משמעותו?', 'לפניך נתיב חד-סטרי לאופניים.', 'היזהר, תנועת אופניים בדרך.', 'לפניך שביל לאופניים בלבד.', 'לפניך קצה הנתיב לאופניים.', 2, 31, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'לפניך מוצב התמרור הזה: מה משמעותו?', 'לפניך שביל לרוכבי אופניים בלבד. אין מעבר להולכי רגל.', 'לפניך שבילים נפרדים לאופניים ולהולכי רגל.', 'הכניסה לכביש מותרת לאופניים ולהולכי רגל.', 'לפניך מעבר חצייה לרוכבי אופניים ולהולכי רגל.', 2, 32, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'כיצד יש לרכוב על אופניים עם מנוע עזר בכביש רטוב?', 'כמו בכביש יבש. אין הבדל.', 'יש ללחוץ לסירוגין על דוושת הבלם.', 'יש להגביר את מהירות הנסיעה עד לסיום הקטע הרטוב.', 'יש להאט ולנסוע במהירות המתאימה, לפי הנסיבות.', 4, 33, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'באיזה מקרה גדלה סכנת ההחלקה וההתהפכות כאשר רוכבים על אופניים חשמליים בכביש רטוב?', 'יש סכנה של החלקה והתהפכות רק ברכיבה על קורקינט חשמלי ולא ברכיבה על אופניים.', 'ברכיבה בכביש דו-סטרי, הסכנה של החלקה והתהפכות של האופניים גדלה.', 'ככל שהמהירות גבוהה יותר, הסכנה של החלקה והתהפכות של האופניים גדלה.', 'ככל שהמהירות נמוכה יותר, הסכנה של החלקה והתהפכות של האופניים גדלה.', 3, 34, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'לפניך מוצב התמרור הזה: מה משמעותו?', 'הכניסה לאופניים אסורה.', 'הכניסה לאופנוע אסורה.', 'הכניסה מותרת לאופנועים בלבד.', 'הכניסה לאופניים עם מנוע עזר אסורה.', 2, 35, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'על הכביש מסומן התמרור הזה: מה משמעותו?', 'נתיב לתנועת אופניים ולהולכי רגל.', 'הכניסה אסורה לאופניים עם מנוע עזר.', 'מקום חנייה לאופניים.', 'נתיב חד-סטרי לתנועת אופניים.', 4, 36, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'לפניך מוצב התמרור הזה: מה משמעותו?', 'הכניסה לאופניים עם מנוע עזר אסורה.', 'נתיב לתנועת אופניים ולהולכי רגל.', 'שביל משותף לאופניים ולהולכי רגל.', 'מקום חנייה לאופניים.', 3, 37, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'לפניך מוצב התמרור הזה: מה משמעותו?', 'הכניסה מותרת לאופניים בלבד.', 'הכניסה לאופניים אסורה.', 'הכניסה לאופנוע אסורה.', 'הכניסה מותרת לאופניים עם מנוע עזר בלבד.', 2, 38, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'לפניך מוצב התמרור הזה: מה משמעותו?', 'מקום חנייה לאופניים.', 'נתיב חד-סטרי לתנועת אופניים.', 'שביל או נתיב המיועדים לאופניים בלבד.', 'הכניסה לאופניים עם מנוע עזר אסורה.', 3, 39, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'לפניך איור של רמזור פועל. מה מסמן הרמזור?', 'הגבר את מהירות נסיעתך לפני הצומת כדי שתוכל לעבור אותו לפני שהאור ברמזור יתחלף.', 'המשך בנסיעתך: האור האדום יתחלף מייד באור ירוק.', 'אל תתחיל בחציית הכביש, ואם אתה כבר נמצא בכביש - פנה אותו מייד.', 'אתה רשאי להמשיך בנסיעתך לאחר שבדקת כי הצומת פנוי.', 3, 40, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'באיזה מן התצלומים האלה נראה רוכב החוצה את הכביש במעבר חצייה לאופניים?', 'תמונה 2', 'תמונה 4', 'תמונה 3', 'תמונה 1', 3, 41, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'איזה מן התצלומים האלה אינו מראה מקום רכיבה שנועד לאופניים בלבד?', 'תמונה 4', 'תמונה 2', 'תמונה 3', 'תמונה 1', 1, 42, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'לפניך איור של רמזור פועל. מה מסמן הרמזור?', 'התנועה בנתיב שלפניך מותרת לאופניים ולהולכי רגל.', 'מקום חנייה לאופניים.', 'הכניסה לאופניים עם מנוע עזר אסורה.', 'מותר לחצות את הכביש בזהירות.', 4, 43, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'איזה מן התמרורים האלה אוסר את הכניסה של אופניים חשמליים?', 'תמרור 407', 'תמרור 218', 'תמרור 424', 'תמרור 418', 2, 44, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'אופניים חשמליים, משאית והמכונית שבה אתה נוהג הגיעו באותו הזמן אל צומת, כפי שמתואר באיור שלפניך. מה צריך להיות סדר הכניסה של כלי הרכב אל הצומת?', 'המשאית תיכנס ראשונה, אחריה האופניים החשמליים, ולבסוף המכונית שבה אתה נוהג.', 'האופניים החשמליים ייכנסו ראשונים, אחריהם המכונית שבה אתה נוהג, ולבסוף המשאית.', 'האופניים החשמליים ייכנסו ראשונים, אחריהם המשאית, ולבסוף תיכנס המכונית שבה אתה נוהג.', 'המכונית שבה אתה נוהג תיכנס ראשונה, אחריה האופניים החשמליים, ולבסוף המשאית.', 2, 45, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'אופניים חשמליים, משאית והמכונית שאתה נוהג בה הגיעו באותו הזמן אל צומת, כפי שמתואר באיור שלפניך. מה צריך להיות סדר הכניסה של כלי הרכב לאומת?', 'האופניים החשמליים ייכנסו ראשונים, אחריהם המשאית, ולבסוף המכונית שבה אתה נוהג.', 'המכונית שבה אתה נוהג תיכנס ראשונה, אחריה המשאית, ולבסוף האופניים החשמליים.', 'המשאית תיכנס ראשונה, אחריה המכונית שבה אתה נוהג, ולבסוף האופניים החשמליים.', 'המכונית שבה אתה נוהג תיכנס ראשונה, אחריה האופניים החשמליים, ולבסוף המשאית.', 2, 46, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'אופניים חשמליים, אוטובוס והמכונית שבה אתה נוהג הגיעו באותו הזמן אל צומת, כפי שמתואר באיור שלפניך. מה צריך להיות סדר הכניסה של כלי הרכב אל הצומת?', 'המכונית שבה אתה נוהג תיכנס ראשונה, אחריה האוטובוס, ולבסוף האופניים החשמליים.', 'המכונית שבה אתה נוהג תיכנס ראשונה, אחריה האופניים החשמליים, ולבסוף האוטובוס.', 'האוטובוס ייכנס ראשון, אחריו האופניים החשמליים, ולבסוף המכונית שבה אתה נוהג.', 'האופניים החשמליים ייכנסו ראשונים, אחריהם המכונית שבה אתה נוהג, ולבסוף האוטובוס.', 3, 47, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'אופניים חשמליים, משאית והמכונית שבה אתה נוהג הגיעו באותו הזמן אל צומת, כפי שמתואר באיור שלפניך. מה צריך להיות סדר הכניסה של כלי הרכב לצומת?', 'המכונית שבה אתה נוהג תיכנס ראשונה, אחריה האופניים החשמליים, ולבסוף המשאית.', 'האופניים החשמליים ייכנסו ראשונים, אחריהם המכונית שבה אתה נוהג, ולבסוף המשאית.', 'האופניים החשמליים ייכנסו ראשונים, אחריהם המשאית, ולבסוף המכונית שבה אתה נוהג.', 'המשאית תיכנס ראשונה, אחריה האופניים החשמליים, ולבסוף המכונית שבה אתה נוהג.', 2, 48, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'אתה רוכב על אופניים חשמליים בכביש דו-סטרי ורוצה לעקוף משאית שעצרה לפרוק את מטענה וחוסמת את נתיב נסיעתך. היכן תרכב כאשר אתה עוקף אותה?', 'אסור בשום אופן לעקוף משאית חונה.', 'מצידה הימני של המשאית.', 'מצידה השמאלי של המשאית ובצמוד לה.', 'במרכז הנתיב השמאלי.', 4, 49, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'אתה רוכב על אופניים חשמליים בכביש שבו יש שני נתיבי נסיעה בכל כיוון, והגעת לצומת שבו אתה רוצה לפנות שמאלה. היכן עליך לרכוב כאשר אתה נכנס לצומת?', 'בצד השמאלי של הנתיב הימני.', 'בצד השמאלי של הנתיב השמאלי.', 'במרכז הנתיב השמאלי.', 'בצד הימני של הנתיב הימני.', 2, 50, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'באילו מן התנאים האלה מותר לרוכב שמלאו לו 16 שנים לרכוב על אופניים חשמליים?', 'עליו לרכוב בשביל אופניים או בכביש בכל מהירות שיבחר, ובלבד שהוא מצויד בקסדה ובמגיני ברכיים, ואינו מרכיב אדם שגילו מעל 4 שנים.', 'עליו לרכוב במהירות של עד 25 קמ"ש בכל מקום שיבחר, לחבוש קסדה, ולא להרכיב אדם שגילו מעל 4 שנים.', 'עליו לרכוב בכביש במהירות של עד 40 קמ"ש ולחבוש קסדה, אלא אם כן לאופניים החשמליים יש רישיון כלי רכב.', 'עליו לרכוב במהירות של עד 25 קמ"ש בשביל אופניים או בכביש, לחבוש קסדה, ולשמור על חוקי התנועה.', 4, 51, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'האם מותר לכלי רכב דו-גלגלי לנוע לצידו של כלי רכב דו-גלגלי אחר?', 'מותר לו לנוע לצד כלי רכב דו-גלגלי אחר בדרך עירונית בלבד.', 'מותר לו לנוע לצד כלי רכב דו-גלגלי אחר רק לצורך עקיפתו או מעבר על פניו.', 'מותר תמיד לכלי רכב דו-גלגלי לנוע לצד כלי רכב דו-גלגלי אחר.', 'אסור תמיד לכלי רכב דו-גלגלי לנוע לצד כלי רכב דו-גלגלי אחר.', 2, 52, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'האם מותר לרכוב על מדרכה באופניים עם מנוע עזר?', 'מותר, בתנאי שהכביש חסום.', 'לא.', 'מותר, בתנאי שאין הולכי רגל על המדרכה.', 'כן.', 2, 53, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'לא ינהג אדם על אופניים אלא אם הם מצוידים בכל עת:', 'במחווני איתות.', 'באור בלימה אחורי.', 'במנוע עזר.', 'בפעמון.', 4, 54, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'האם ההוראות בתקנות ובתמרורים החלות על נהגי כלי רכב ממונעים חלות גם על רוכבי אופניים חשמליים?', 'לא.', 'כן, אבל רק אם לרוכב מלאו 18 שנים.', 'כן, אבל רק בנסיעה בכביש.', 'כן, בכל מקרה.', 4, 55, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'מדוע יש סיכון ברכיבה על אופניים עם מנוע עזר?', 'כי ברכיבה על אופניים עם מנוע עזר יש סכנה שהרוכב יאבד את שיווי משקלו ויחליק.', 'כי לאופניים עם מנוע עזר יש בלמים חלשים.', 'כי כאשר רוכבים על אופניים עם מנוע עזר מרכז הכובד נמוך.', 'כי שדה הראייה של רוכב האופניים עם מנוע עזר מוגבל ביותר.', 1, 56, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'כאשר רוכבים על אופניים עם מנוע עזר, מהי הסכנה שעלולה להיווצר בעת בלימה פתאומית בירידה תלולה?', 'התפרקות הגלגל הקדמי והתהפכות הרוכב.', 'ירידה ביכולת הבלימה בשל הירידה בהספק המנוע.', 'בלאי מואץ של הבלמים ובלימה חלשה מהרגיל.', 'נעילת הגלגלים ואיבוד שליטה על האופניים.', 4, 57, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (8, 'איזה סכנה קיימת ברכיבה על אופניים בכביש רטוב?', 'סטייה מנתיב הרכיבה בשל השתקפות האופניים בכביש.', 'התהפכות האופניים במקרה שהרוכב נאלץ ללחוץ בפתאומיות על ידית הבלם.', 'אובדן יכולת הבלימה בשל חדירת מים למערכות החשמליות.', 'החלקה ואיבוד שליטה על האופניים.', 4, 58, NULL);

