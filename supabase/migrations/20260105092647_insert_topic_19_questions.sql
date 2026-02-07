/*
  # Insert Topic 19 Questions: השליטה בכלי הרכב (Vehicle Control)

  1. Questions Added
    - 13 questions total for Topic 19
    - Question 12 is skipped (marked as "השאלה תושלם בהמשך" in the source)
    - Questions cover vehicle control topics including:
      - Driving on descents and managing brakes
      - Reversing safely
      - Using shoulder of the road
      - Parking brake usage
      - Preventing vehicle sliding
      - Handling sun glare

  2. Answer Randomization
    - All answers are shuffled randomly
    - Correct answer positions vary across questions
    - Maintains answer integrity through shuffle process

  3. Images
    - Question 14 includes an image: topic19_q14.png
    - All other questions have no images (NULL)

  4. Notes
    - Topic ID: 19
    - Order indices match question numbers (1-14, skipping 12)
    - Hebrew text properly escaped for SQL insertion
*/

-- Topic 19: השליטה בכלי הרכב (Vehicle Control)

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (19, 'כיצד יש לנהוג בירידה?', 'יש לשלב להילוך סרק, כדי לחסוך בדלק.', 'יש לשלב להילוך גבוה וללחוץ ברציפות על דוושת הבלם.', 'יש לשלב להילוך כלשהו וללחוץ ברציפות על דוושת המצמד.', 'יש לשלב להילוך שיסייע לבלום את המכונית.', 4, NULL, 1);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (19, 'למה עלול לגרום שימוש רצוף בבלמי כלי הרכב בירידה תלולה וארוכה?', 'לקירור יתר על המידה של הבלמים ולבלימה חלשה מהדרוש.', 'לחימום הבלמים ולבלימה חזקה מהדרוש.', 'לשימוש רצוף בבלמים אין כל השפעה על הבלימה.', 'לחימום יתר של הבלמים ולבלימה חלשה מהדרוש.', 4, NULL, 2);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (19, 'כיצד על הנהג לפעול כשהשמש מסנוורת אותו?', 'עליו להאט את נסיעתו ולהשתמש בסך השמש.', 'עליו להסיט את מבטו הצידה במקום להסתכל קדימה, כדי שלא יסונוור.', 'עליו לעקוף את כלי הרכב שמלפניו, מכיוון שמוטב לנסוע בכביש פנוי.', 'עליו להיצמד לכלי הרכב שמלפניו כדי שזה יחסום את קרני השמש.', 1, NULL, 3);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (19, 'מה צריך להיות קצב הנסיעה אחורנית?', 'בירידה – איטי; בעלייה – מהיר.', 'ביום – מהיר; בלילה – איטי.', 'איטי בכל מצב.', 'בכלי רכב כבד – איטי; בכלי רכב קל – מהיר.', 3, NULL, 4);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (19, 'מה הן המגבלות של הנהג בעת נסיעה לאחור?', 'שדה ראייה מוגבל והפעלה לא נוחה של כלי הרכב.', 'הנסיעה לאחור אורכת זמן רב יותר.', 'קצב נסיעה מהיר מקשה את השליטה על מערכת הבלימה.', 'לנהג מנוסה אין מגבלות בעת הנסיעה לאחור.', 1, NULL, 5);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (19, 'היכן יש להעמיד את כלי הרכב בעת הצורך, לאחר ירידה לשול הדרך?', 'במקום שבו שני הגלגלים הימניים יהיו על השול ושני הגלגלים השמאליים יהיו על הכביש.', 'מעבר לתעלה הצמודה לכביש.', 'רחוק ככל האפשר משפת הכביש.', 'במרחק שאינו עולה על 40 ס"מ משפת הכביש.', 3, NULL, 6);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (19, 'מה הן הפעולות המקדימות שעל נוהג בכלי רכב לעשות בעת העלייה משול הדרך אל הכביש?', 'להטות את כלי הרכב למצב אלכסוני ולהפעיל את אורות המצוקה בכלי הרכב.', 'לעלות באלכסון לכביש מהר ככל האפשר.', 'לבדוק את מצב התנועה בכביש, לאותת במחוון הכיוון ולעלות אליו במתינות.', 'לאותת במחוון הכיוון ולעלות לכביש מהר ככל האפשר.', 3, NULL, 7);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (19, 'מהו השלב הראשון בעלייה לכביש מהשול?', 'התקרבות מהשול אל שפת הכביש.', 'איתות במחוון הכיוון.', 'האצת כלי הרכב למהירות הנסיעה של כלי הרכב שבכביש.', 'סיבוב ההגה לכיוון הכביש בזווית של 45 מעלות.', 2, NULL, 8);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (19, 'מהו התפקיד העיקרי של בלם העזר (בלם היד)?', 'להגביר את עוצמת הבלימה של בלם הרגל.', 'לאפשר לנהג לבלום וללחוץ על דוושת התאוצה באותו הזמן.', 'למנוע פגיעה במכוניות חונות כשמתחילים לנסוע.', 'למנוע תזוזה של כלי הרכב בזמן שהוא חונה.', 4, NULL, 9);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (19, 'באיזה מן המצבים שלפניך יש להשתמש בבלם העזר (בלם היד)?', 'כאשר מסיימים את הנסיעה ומחנים את המכונית.', 'כאשר נוהגים בירידה ארוכה ורוצים למנוע שחיקה של רפידות הבלמים.', 'כאשר מתחילים בנסיעה בתנאי ראות לקויה או מזג אוויר סוער.', 'כאשר נוהגים בשטח בנוי ששדה הראייה בו מוגבל.', 1, NULL, 10);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (19, 'באיזה מצב חובה להשתמש בבלם העזר (בלם החנייה)?', 'בכל פעם שמחנים את כלי הרכב.', 'רק כאשר מחנים את כלי הרכב בירידה.', 'בכל פעם שעוצרים את כלי הרכב.', 'רק כאשר עוצרים את כלי הרכב בעלייה.', 1, NULL, 11);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (19, 'כיצד אפשר למנוע החלקה של כלי הרכב בדרך?', 'בנסיעה במהירות סבירה ובשימוש נכון ומבוקר בבלמים.', 'על ידי החזקת ההגה בחוזקה בשתי הידיים ועל ידי נסיעה במהירות הדומה למהירותם של כלי הרכב האחרים בדרך.', 'על ידי סיבוב ההגה ימינה לייצוב כלי הרכב.', 'בעזרת לחיצה חזקה וממושכת על דוושת הבלם.', 1, NULL, 13);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (19, 'כיצד עליך לנהוג בכניסה לקטע הדרך המוצג בתצלום שלפניך?', 'עליך לעצור את כלי הרכב בבטחה, לשלב להילוך מתאים ולהמשיך בנסיעה', 'עליך להאט בהדרגה בעזרת בלם הרגל ולשלב להילוך נמוך המתאים לשיפוע הדרך.', 'עליך לשלב להילוך גבוה המתאים לשיפוע הדרך וללחוץ ברציפות על בלם הרגל כדי להאט.', 'עליך להשתמש במערכת הבלמים בלבד, ללא התאמה מיוחדת של ההילוכים.', 2, 'topic19_q14.png', 14);
