/*
  # Insert Topic 20 Questions: נהיגת לילה – עייפות בנהיגה (Night Driving - Fatigue)

  1. Questions Added
    - 15 questions total for Topic 20
    - Questions cover night driving topics including:
      - Legal definitions (lighting time, night time)
      - Headlight usage and regulations
      - Dealing with glare from oncoming vehicles
      - High beam vs low beam usage
      - Dimming lights requirements
      - Safety practices for night driving

  2. Answer Randomization
    - All answers are shuffled randomly
    - Correct answer positions vary across questions
    - Maintains answer integrity through shuffle process

  3. Images
    - Question 5 includes an image: topic20_q5.png
    - All other questions have no images (NULL)

  4. Notes
    - Topic ID: 20
    - Order indices match question numbers (1-15)
    - Hebrew text properly escaped for SQL insertion
*/

-- Topic 20: נהיגת לילה – עייפות בנהיגה (Night Driving - Fatigue)

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (20, 'מהו "זמן תאורה" על פי החוק?', 'זמן הלילה וכן זמן אחר שבו הראות לקויה.', 'משך הזמן שבו יש תאורה טבעית ואין צורך להדליק את אורות כלי הרכב.', 'משקיעת השמש ועד לזריחתה למחרת.', 'משך הזמן שבו מערכת האורות בכלי רכב חייבת לפעול בדרך שאינה עירונית.', 1, NULL, 1);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (20, 'מהו "זמן הלילה" על פי החוק?', 'פרק הזמן שבו יש להדליק אורות חנייה בכלי הרכב.', 'מרבע שעה אחרי שקיעת השמש ועד רבע שעה לפני זריחתה למחרת.', 'משקיעת השמש ועד לזריחתה למחרת.', 'זמן שבו יש ערפל כבד.', 2, NULL, 2);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (20, 'האם מותר להמשיך בנסיעה בלילה כאשר אחד משני פנסי החזית אינו תקין?', 'אסור להמשיך בנסיעה רק אם האור הנמוך אינו תקין.', 'מותר להמשיך בנסיעה איטית עד למוסך הקרוב.', 'אסור להמשיך בנסיעה רק אם האור הגבוה אינו תקין.', 'אסור להמשיך בנסיעה, ויש לדאוג לתיקון התקלה לפני שממשיכים בנסיעה.', 4, NULL, 3);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (20, 'כיצד עליך לנהוג כשכלי רכב המגיע מן הכיוון הנגדי מסנוור אותך בלילה?', 'עליך להאט, להיצמד לימין ולהסיט את מבטך לעבר הקו הצהוב שלימינך או לעבר שפת הכביש הימנית.', 'עליך להדליק את האור הגבוה כדי להגדיל את שדה הראייה שלך.', 'עליך לעצור בימין הדרך ולהדליק את אורות החנייה עד שכלי הרכב האחר יחלוף על פניך.', 'עליך לצפור בחוזקה כדי לסמן לנהג של כלי הרכב האחר שהוא מסנוור אותך.', 1, NULL, 4);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (20, 'כיצד עליך לנהוג במצב הנראה בתצלום?', 'עליך להאט, להיצמד לימין ולהסיט את מבטך לעבר הקו הצהוב שלימינך או לעבר שפת הכביש הימנית.', 'עליך להפעיל את ארבעת מחווני הכיוון כדי להסב את תשומת ליבו של נהג כלי הרכב המסנוור.', 'עליך להדליק אור גבוה כדי להגדיל את שדה הראייה שלך.', 'עליך להדליק אור גבוה ולהיצמד למרכז הכביש כדי שנהג כלי הרכב המגיע מן הכיוון הנגדי יוכל להבחין בך.', 1, 'topic20_q5.png', 5);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (20, 'למה עלולה לגרום הדלקת אור גבוה כאשר נוהגים בחשכה?', 'לנזק למצבר.', 'לבזבוז החשמל במצבר.', 'לפגיעה ביכולת הנהג להבחין בעצמים קרובים.', 'לסנוור נהגים אחרים.', 4, NULL, 6);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (20, 'איזו מהפעולות האלה יכולה לצמצם את השפעת הסנוור בעת נהיגה בחשכה?', 'סנוור נהג כלי הרכב המגיע מהכיוון הנגדי בהבהובים קצרים, ככתוב בחוק.', 'הרכבת משקפי שמש, רצוי כהים.', 'ניקוי יסודי של שמשות כלי הרכב.', 'הורדת סך השמש.', 3, NULL, 7);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (20, 'כיצד עליך לנהוג כאשר כלי הרכב הבא ממולך מסנוור אותך בזמן תאורה?', 'עליך לעצום את עיניך לשלוש שניות, כדי למנוע סנוור מתמשך.', 'עליך להדליק את האור הגבוה, כדי לסנוור את הנהג שבא ממולך ולאזן את התאורה בין המכוניות.', 'עליך לסמן לו באמצעות הבהוב באור הגבוה, להאט, להיצמד לימין ולהסיט את מבטך ימינה לעבר שפת הכביש.', 'עליך לצפור בחוזקה ולהדליק את האור הגבוה, כדי ליידע את הנהג ממול שהוא מסנוור אותך.', 3, NULL, 8);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (20, 'מהו "עמעום אורות" על פי החוק?', 'שינוי גובה אלומת האורות.', 'כיבוי האור הנמוך והדלקת האור הגבוה.', 'כיבוי האור הנמוך והדלקת אור ערפל.', 'כיבוי האור הגבוה והדלקת האור הנמוך.', 4, NULL, 9);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (20, 'באיזה מהמקרים האלה חייב הנהג לעמעם את אורות כלי הרכב שלו?', 'כשהוא מתקרב לכלי רכב אחר הנוסע באותה הדרך.', 'כשכלי הרכב מאחוריו פונה ימינה.', 'בכל נסיעה בדרך שאינה עירונית.', 'בכל מקרה שהוא נוסע במורד תלול או בעלייה תלולה.', 1, NULL, 10);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (20, 'באיזה מהמקרים האלה מותר להשתמש באור הגבוה בכלי רכב ב"זמן תאורה"?', 'כשנוסעים בשיירה בדרך שאינה עירונית.', 'כאשר נוהגים בדרך עירונית שיש בה תאורת רחוב ובכל דרך שאינה עירונית.', 'כאשר נוהגים בדרך שאינה עירונית ואין מסנוורים נהגים אחרים.', 'בדרך מהירה בלבד.', 3, NULL, 11);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (20, 'כיצד אפשר למנוע הסתנוורות מכלי רכב המתקרב אליך מן הכיוון הנגדי?', 'על ידי הדלקת אורות גבוהים.', 'על ידי הסטת המבט לימין הכביש.', 'על ידי כיוון מתאים של הפנסים הקדמיים והאחוריים.', 'על ידי העברת המראה הפנימית ממצב יום למצב לילה.', 2, NULL, 12);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (20, 'בנהיגה בלילה, באיזה מקרה על הנהג לעבור משימוש באור גבוה לשימוש באור נמוך?', 'כאשר הוא מתקרב למכונית הנוסעת לפניו.', 'כאשר אורות הערפל של המכונית שנוסעת לפניו דולקים.', 'כאשר הוא יוצא ממנהרה.', 'כאשר הוא יוצא משטח בנוי.', 1, NULL, 13);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (20, 'בנהיגה בלילה, באיזה מקרה עליך לעבור משימוש באור גבוה לשימוש באור נמוך?', 'כאשר אתה נוהג בשטח בנוי.', 'כאשר אתה נכנס למנהרה.', 'כאשר מתקרב אליך כלי רכב מן הכיוון הנגדי.', 'כאשר אתה מפעיל את אורות הערפל.', 3, NULL, 14);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (20, 'כיצד עליך לנהוג בנסיעה בלילה כאשר מגיע מן הכיוון הנגדי כלי רכב שאורותיו מסנוורים אותך?', 'עליך להמשיך בנסיעה באורות נמוכים, באותו מסלול נסיעה ובאותה המהירות.', 'עליך להגביר את מהירות נסיעתך כדי להקטין את פרק הזמן שבו אתה מסונוור.', 'עליך להדליק אורות גבוהים כדי להתגבר על הסנוור של כלי הרכב האחר.', 'עליך להאט, להיצמד לימין ככל האפשר ולא להביט אל האורות.', 4, NULL, 15);
