/*
  # Insert Topic 13 Questions - אלכוהול ונהיגה

  1. Changes
    - Inserts 11 questions for topic 13
    - Answers are shuffled randomly for each question
    - Correct answer position varies for each question

  2. Notes
    - Topic 13: Alcohol and driving
    - All questions have 4 possible answers
*/

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (13, 'האם שוטר רשאי לדרוש מנהג להיבדק בבדיקת אלכוהול?', 'לא. אין לשוטר זכות לדרוש מנהג להיבדק בבדיקות כלשהן, למעט בדיקת נשיפה.', 'כן. השוטר רשאי לדרוש מנהג להיבדק בבדיקת אלכוהול בכל עת.', 'לא. לשוטר אין זכות לדרוש מנהג להיבדק בבדיקת אלכוהול, אלא לפי צו של בית משפט.', 'כן, אבל רק אם השוטר ראה את הנהג סוטה מנתיב נסיעתו.', 2, NULL, 1);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (13, 'מהי בדיקת נשיפה?', 'בדיקת מאמץ שבה נמדדת כמות האוויר הנכנסת לריאותיו של הנהג בעת הנהיגה.', 'בדיקה שמבקש רישיון נדרש להיבדק בה אצל רופא המשפחה, על פי דרישת רשות הרישוי.', 'בדיקה שבה הנהג נושף לתוך מכשיר המודד את נפח ריאותיו.', 'בדיקה שבה הנהג נושף לתוך מכשיר המודד את מידת האלכוהול בדמו של הנבדק.', 4, NULL, 2);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (13, 'האם משקה אלכוהולי משפיע על יכולת התגובה של הנהג?', 'לא, כי אלכוהול גורם לנהג להרגיש שהוא אינו מסוגל לנהוג.', 'לא. אלכוהול משפיע לטובה על יכולות התגובה של הנהג.', 'כן, כי אלכוהול הוא סם מדכא.', 'במקרים מסוימים אלכוהול משפר את מצב הרוח ולכן משפר את יכולת הנהיגה.', 3, NULL, 3);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (13, 'האם שתיית אלכוהול מאריכה את זמן ההתאוששות מסנוור?', 'כן, אבל רק אצל מרכיבי משקפיים.', 'כן, אבל אצל צעירים בלבד.', 'לא.', 'כן.', 4, NULL, 4);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (13, 'האם שתיית אלכוהול פוגעת ביכולת השיפוט בכל הנוגע לאומדן מרחקים ומהירויות?', 'כן, אבל רק אצל מרכיבי משקפיים.', 'כן, אבל רק אצל נהגים חדשים.', 'לא.', 'כן.', 4, NULL, 5);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (13, 'האם שתיית אלכוהול גורמת לנמנום?', 'כן.', 'כן, אבל רק בלילה.', 'כן, אבל רק בנהיגה במהירות נמוכה.', 'לא.', 1, NULL, 6);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (13, 'האם שתיית אלכוהול משבשת את התיאום (הקואורדינציה) בין איברי הגוף?', 'כן.', 'כן, אבל רק את התיאום בין שתי הרגליים.', 'לא.', 'כן, אבל אצל נהגים צעירים בלבד.', 1, NULL, 7);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (13, 'מה צריך לעשות לפני בילוי במועדון, בפאב וכדומה?', 'יש לקבוע כי לאחר הבילוי ינהג בכלי הרכב הנהג המנוסה ביותר.', 'יש לקבוע שלאחר הבילוי ינהג בכלי רכב הנהג המבוגר ביותר.', 'יש לקבוע שלאחר הבילוי ינהג מי ששתה את כמות האלכוהול הקטנה ביותר.', 'יש לקבוע שלאחר הבילוי ינהג בכלי הרכב מי שלא ישתה משקאות אלכוהוליים.', 4, NULL, 8);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (13, 'איזה מן המשפטים שלפניך אינו נכון?', 'אלכוהול יכול לגרום לסטיות ולפניות חדות במהלך הנהיגה.', 'אלכוהול מאריך את זמן התגובה של הנהג.', 'אלכוהול יכול לגרום לנהג לפנות ברדיוס גדול ולעבור לנתיב הנגדי במהלך הפנייה.', 'לאלכוהול יש תכונות מעוררות.', 4, NULL, 9);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (13, 'איזה מן המשפטים שלפניך נכון?', 'אלכוהול משפר במקרים מסוימים את זמן התגובה של הנהג.', 'לאלכוהול יש תכונות מעוררות.', 'אלכוהול מגביר את הביטחון העצמי של הנהג.', 'קפה, מקלחת קרה וטיול באוויר צח מצמצמים את השפעת האלכוהול.', 3, NULL, 10);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (13, 'לכבוד יום הולדתך ה-18 יצאת לבלות עם חבריך במועדון. מאחר שנסעתם במכונית שלך, החלטתם שאתה לא תשתה אלכוהול ותהיה הנהג התורן. במהלך הערב שתה כל אחד מחבריך משקה אלכוהולי, וגם אתה שתית בקבוק בירה. מה עליך לעשות במקרה זה?', 'כמות קטנה של אלכוהול דווקא מחדדת את החושים ולכן תוכל לנהוג במכוניתך.', 'עליך לחכות חצי שעה, ורק לאחר מכן תהיה רשאי לנהוג ללא כל מגבלה.', 'אתה נהג טוב בדרך כלל, ולכן אתה רשאי לנהוג חזרה, ואין צורך שתאמר לחבריך ששתית.', 'עליך לומר לחבריך כי שתית ולכן עליהם לנסוע או עם נהג אחר או בתחבורה ציבורית.', 4, NULL, 11);

