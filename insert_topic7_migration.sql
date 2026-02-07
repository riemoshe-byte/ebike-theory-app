/*
  # Insert Topic 7 Questions - Two-Wheeled Vehicles: Motorcycles

  1. New Data
    - Inserts 20 questions for topic_id = 7
    - Questions cover motorcycle regulations, safety, equipment, and riding rules
    - Answers are shuffled to ensure correct answers are in different positions
    - All questions are in Hebrew

  2. Changes
    - Questions numbered 1-20 with order_index matching question numbers
    - Each question has 4 answer options with shuffled positions
    - correct_answer values range from 1-4 (randomized distribution)
*/

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'מתי יש להדליק את פנס החזית ואת הפנס האחורי באופנוע?', 'בעת הנהיגה ביום ובלילה, בכל דרך ובכל ימות השנה.', 'רק בעת הנהיגה בלילה בכל דרך.', 'רק בעת הנהיגה בחורף.', 'בעת הנהיגה בשעות היום בלבד, בכל דרך ובכל ימות השנה.', 1, 1, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'האם מותר לכלי רכב דו-גלגלי לנוע לצידו של כלי רכב דו-גלגלי אחר?', 'אסור, אלא לצורך עקיפתו.', 'מותר תמיד.', 'אסור בכל מצב.', 'מותר בדרך עירונית בלבד.', 1, 2, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'האם רוכב אופנוע רשאי להחנות את האופנוע בתחנת אוטובוס?', 'כן, אם הוא מחנה את האופנוע במקביל למדרכה.', 'אסור להחנות אופנוע בתחנת האוטובוס עצמה, אבל בשטח שלפניה או אחריה מותר.', 'אסור להחנות אופנוע בתחום שבין 12 מטרים לפני התחנה לבין 12 מטרים אחריה.', 'כן, אם הוא מחנה את האופנוע על המדרכה.', 3, 3, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'באיזה תנאי מותר לרוכב אופנוע להרכיב נוסע נוסף?', 'בתנאי שרוכב האופנוע אינו חייב במלווה על פי החוק.', 'בתנאי שמלאו לרוכב שנוהג באופנוע 18 שנה.', 'בתנאי שגם לנוסע יש רשיון נהיגה תקף לאופנוע.', 'אסור להרכיב נוסע נוסף משום שאופנוע הוא כלי רכב המיועד לאדם אחד בלבד.', 2, 4, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'מי רשאי לקבל רשיון נהיגה מדרגה A2?', 'מי שמלאו לו 18 שנים, ובלבד שקיבל הסכמה בכתב מאחד מהוריו או מהאפוטרופוס שלו.', 'מי שמלאו לו 14 שנים, ובלבד שקיבל הסכמה בכתב מאחד מהוריו או מהאפוטרופוס שלו.', 'מי שמלאו לו 16 שנים, ובלבד שקיבל הסכמה בכתב מאחד מהוריו או מהאפוטרופוס שלו.', 'מי שמלאו לו 20 שנים, ובלבד שקיבל הסכמה בכתב מאחד מהוריו או מהאפוטרופוס שלו.', 3, 5, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'האם הכניסה לאופנוע מותרת בקטע דרך שבכניסתו מוצב תמרור זה?', 'כן.', 'לא.', 'הכניסה אסורה לתכלת-אופנוע בלבד.', 'הכניסה מותרת לכל כלי רכב מנועי.', 2, 6, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'מהי המהירות המרבית המותרת לאופנוע בדרך עירונית אם לא צוין אחרת בתמרור?', '50 קמ"ש', '60 קמ"ש', '30 קמ"ש', '40 קמ"ש', 1, 7, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'האם מותר לרוכב אופנוע לנסוע לצידו של אופנוע אחר?', 'אסור, אבל מותר לו לעקוף אופנוע אחר.', 'לרוכב האופנוע מותר לנסוע רק לצידו של כלי רכב פרטי.', 'לרוכב האופנוע מותר לנסוע בכל מצב לצידו של אופנוע אחר.', 'אסור בהחלט.', 1, 8, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'כיצד עיקול או פנייה משפיעים על הבלימה של אופנוע?', 'הם מחייבים את הרוכב להאט לפני העיקול או הפנייה ולבלום במתינות רבה.', 'כשנוסעים בעיקול או בפנייה זמן התגובה מוכפל.', 'בעיקול או בפנייה אפשר לבלום רק בבלם האחורי ולכן הבלימה נפגמת.', 'אין לעיקול או לפנייה כל השפעה על הבלימה של האופנוע.', 1, 9, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'האם רוכב אופנוע רשאי לחצות מדרכה?', 'כן, אבל רק לצורך עקיפת כלי רכב אחר.', 'כן, אבל רק לצורך כניסה לחצר או למקום חניה.', 'כן, אבל רק לצורך עקיפתו כאשר יש גודש תנועה.', 'כן, אבל רק לצורך עקיפת מכשול בדרך.', 2, 10, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'על מה חשוב להקפיד ברכיבה על אופנוע לצד כלי רכב אחרים או בקרבתם?', 'על צמצום המרחק והמרחב המאפשרים תגובה.', 'על הבחנה בכלי רכב אחרים מוקדם ככל האפשר.', 'על הצמדת הרגליים לקרקע לשיפור היציבות.', 'על רכיבה במהירות זהה לזו שבה נוסעים כלי הרכב שמסביב.', 2, 11, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'באיזה אופן על רוכב אופנוע לעקוף כלי רכב אחר?', 'באופן שמאפשר לו לראות את כלי הרכב הנעקף בשתי המראות בכל עת.', 'משמאל לכלי הרכב הנעקף, ובשמירה על חווה צד גדול, המעניק בטיחות מכל הכיוונים.', 'מהר ככל האפשר, גם אם לזמן קצר עליו לרכוב מעל המהירות המרבית המותרת.', 'מימין לכלי הרכב הנעקף וקרוב אליו ככל האפשר.', 2, 12, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'מהם הציוד והלבוש הבסיסיים הנכונים לרכיבה יום-יומית בטוחה על אופנוע?', 'קסדה מלאה, משקפי מגן, סנדלים ומעיל רכיבה בסיסי לגוף הרוכב.', 'קסדה מלאה ותקנית, מכנסיים מבד קשיח, נעליים גבוהות, כפפות ומעיל רכיבה בסיסי.', 'קסדת חצי, משקפי מגן, מכנסיים, נעליים ומעיל רכיבה בסיסי ובו מגיני כתפיים ומרפקים.', 'קסדת חצי, מכנסי בד ארוכים, נעליים, כפפות, מעיל רכיבה בסיסי וחגורת גב.', 2, 13, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'איזו סכנה נשקפת ברכיבה על אופנוע בכביש רטוב?', 'ככל שהמהירות גבוהה יותר, האופנוע עלול להחליק על הכביש ולהתהפך.', 'אם הרוכב ילחץ פתאום על ידית המצמד, האופנוע עלול להתהפך.', 'מים עלולים לחדור לתוך המנוע ולגרום להיווצרות חלודה.', '', 1, 14, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'מאיזה גיל רשאי רוכב אופנוע להסיע נוסע נוסף?', 'מגיל 17.5 שנים.', 'מגיל 18 שנים.', 'לגיל אין חשיבות.', 'מגיל 16 שנים.', 2, 15, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'האם מותר לרוכב אופנוע להסיע נוסע כאשר רגלי הנוסע מונחות בצד אחד של האופנוע?', 'מותר רק בנסיעה בדרך עירונית.', 'מותר רק אם הנוסע בן 18 לפחות.', 'אסור.', 'מותר.', 3, 16, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'האם מותר לאופנוע לנסוע לצד אופנוע אחר באותו נתיב?', 'מותר רק בדרך מהירה.', 'מותר בדרך עירונית בלבד.', 'מותר רק לצורך עקיפתו כחוק.', 'אסור בכל מקרה, גם בזמן עקיפה.', 3, 17, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'באיזה תנאי מותרת רכיבה על אופנוע?', 'בתנאי שרוכב האופנוע חובש כרכיות ונועל נעלי רכיבה.', 'בתנאי שעל ראש הרוכב מונחת קסדה מכל סוג שהוא.', 'בתנאי שהרוכב חובש קסדה תקנית הרכוסה ומהודקת לראשו באופן שתימנע נפילתה בנסיעה.', 'בתנאי שרוכב האופנוע מודא לפני תחילת הנסיעה שמיכל הדלק מלא.', 3, 18, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'מדוע בעת הרכיבה על אופנוע יש לשמור על רווח מלפנים, מאחור ומהצדדים?', 'כדי להבטיח זמן ומרחק תגובה מספקים במקרה של סכנה.', 'כדי להימנע משאיפת עשן וכלוכל שכלי רכב אחרים פולטים בדרך.', 'כדי לצמצם את שדה הראייה ואת היכולת להשתמש בשול הדרך.', 'כדי שיהיה אפשר לסטות מנתיב לנתיב בקלות.', 1, 19, NULL);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index, image_url)
VALUES (7, 'מהי המהירות הסבירה לרכיבה על אופנוע?', 'כל מהירות שאינה מקשה על הנהג לשלוט באופנוע.', 'מהירות שבה הרוכב אינו עובר את מגבלות הנסיעה של האופנוע.', 'המהירות המרבית שנקבעה בחוק.', 'מהירות המתחשבת בתנאי הדרך ובחוק ומבטיחה שליטה מלאה באופנוע.', 4, 20, NULL);

