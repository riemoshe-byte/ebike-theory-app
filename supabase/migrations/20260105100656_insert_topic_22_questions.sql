/*
  # Insert Topic 22 Questions: לקראת לימוד נהיגה, קבלת רישיון ונהיגה בליווי (Learning to Drive, Getting License, and Accompanied Driving)

  1. Questions Added
    - 9 questions total for Topic 22 (Questions 8 and 10 skipped as they have no answers in the answer table)
    - Questions cover new driver requirements including:
      - Who requires accompaniment as a "new driver"
      - License renewal conditions for new drivers
      - Passenger limitations for young new drivers
      - Authority actions for traffic violations
      - Requirements for accompanying drivers

  2. Answer Randomization
    - All answers are shuffled randomly
    - Correct answer positions vary across questions
    - Maintains answer integrity through shuffle process

  3. Images
    - No images for this topic (all NULL)

  4. Notes
    - Topic ID: 22
    - Order indices match question numbers (1, 2, 3, 4, 5, 6, 7, 9, 11)
    - Questions 8 and 10 were skipped due to missing answers in the answer table
    - Hebrew text properly escaped for SQL insertion
*/

-- Topic 22: לקראת לימוד נהיגה, קבלת רישיון ונהיגה בליווי (Learning to Drive, Getting License, and Accompanied Driving)

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (22, 'מי חייב במלווה ל"נהג חדש" כשהוא נוהג ברכב נוסעים פרטי?', 'כל מי שקיבל לראשונה רישיון נהיגה ברכב נוסעים פרטי וגילו אינו עולה על 30 שנים.', 'כל מי שקיבל לראשונה רישיון נהיגה ברכב נוסעים פרטי וגילו אינו עולה על 21 שנים.', 'כל מי שקיבל לראשונה רישיון נהיגה ברכב נוסעים פרטי וגילו אינו עולה על 24 שנים.', 'כל מי שקיבל לראשונה רישיון נהיגה ברכב נוסעים פרטי או ברכב משא שמשקלו הכולל עד 12 טון.', 4, NULL, 1);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (22, 'באיזה מהמקרים האלה לא יחודש רישיון נהיגה של "נהג חדש"?', 'אם הורשע בנהיגה בכלי רכב מנועי ללא ביטוח תקף.', 'אם הורשע בעקיפה בניגוד לחוק.', 'אם הורשע באי־הצמדת שלט "נהג חדש" לשמשה האחורית של כלי הרכב.', 'אם הורשע באי־עצירה במקום שמוצב בו תמרור "תן זכות קדימה לתנועה בדרך החוצה".', 2, NULL, 2);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (22, 'באיזה מהמקרים האלה לא יחודש רישיון נהיגה של "נהג חדש"?', 'אם הורשע בנהיגה בכלי רכב מנועי ללא ביטוח תקף.', 'אם הורשע באי־הצבת משולש אזהרה לאחר שהעמיד את כלי רכבו בדרך בעקבות תקלה.', 'אם הורשע בנהיגה בכלי רכב מנועי בהשפעת אלכוהול או סמים.', 'אם הורשע באי־עצירה בצומת שמוצב בו תמרור "עצור".', 3, NULL, 3);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (22, 'באיזה מהמקרים האלה לא יחודש רישיון נהיגה של "נהג חדש"?', 'אם הורשע בנהיגה בכלי רכב מנועי ללא ביטוח תקף.', 'אם הורשע באי־עצירה במקום שמוצב בו תמרור "אבנים מתדרדרות".', 'אם הורשע בנהיגה ללא מלווה.', 'אם הורשע באי־הצמדת שלט "נהג חדש" לשמשה האחורית של כלי הרכב.', 3, NULL, 4);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (22, 'באיזה מהמקרים האלה לא יחודש רישיון נהיגה של "נהג חדש"?', 'אם הורשע בנהיגה בכלי רכב מנועי כשתעודת הביטוח שלו אינה תקפה.', 'אם הורשע בנהיגה במהירות העולה על המותר בחוק.', 'אם הורשע באי־הצמדת השלט "נהג חדש" לשמשה האחורית של כלי הרכב.', 'אם הורשע באי־עצירה במקום שבו מוצב תמרור האזהרה "מקום מסוכן".', 2, NULL, 5);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (22, 'כמה נוסעים מותר ל"נהג חדש" שטרם מלאו לו 21 שנים להסיע כשלא יושב לצידו מלווה?', 'שלושה אנשים.', 'ארבעה אנשים.', 'אדם אחד.', 'שני אנשים.', 4, NULL, 6);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (22, 'כיצד תנהג רשות הרישוי ב"נהג חדש" שהורשע בנהיגה במהירות מופרזת?', 'רשות הרישוי תחדש את רישיונו כמו לכל נהג, בתנאי שלא הורשע ביותר מעבירה אחת בתקופה שהיה "נהג חדש".', 'רשות הרישוי תחדש את רישיונו ללא הגבלת "נהג חדש".', 'רשות הרישוי רשאית לזמן אותו למבחני נהיגה, ואם יעמוד בהם, ייחשב שוב ל"נהג חדש" למשך שנתיים.', 'רשות הרישוי תחדש את רישיונו, אלא אם במהלך התקופה עבר גם עבירה של "עקיפה במקום אסור" או "אי־עצירה בתמרור ''עצור''".', 3, NULL, 7);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (22, 'מי רשאי להיות מלווה ל"נהג חדש"?', 'מי שיש לו רישיון נהיגה שלוש שנים לפחות לאותו סוג כלי רכב ומלאו לו 12 שנים, או מי שיש לו רישיון נהיגה שנתיים לפחות לאותו סוג כלי רכב ומלאו לו 30 שנים.', 'כל מי שיש לו רישיון נהיגה לאותו סוג כלי רכב ומלאו לו 12 שנים, בלי קשר לוותק שלו בנהיגה.', 'מי שיש לו רישיון נהיגה חמש שנים לפחות לאותו סוג כלי רכב ומלאו לו 12 שנים, או מי שיש לו רישיון נהיגה שלוש שנים לפחות לאותו סוג כלי רכב ומלאו לו 30 שנים.', 'מי שיש לו רישיון נהיגה ולא הורשע בעבירות תנועה בשנתיים שקדמו למועד הליווי.', 1, NULL, 9);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (22, 'כיצד תנהג רשות הרישוי במקרה שהורשע "נהג חדש" בבית המשפט באשמת נהיגה במהירות מופרזת?', 'רשות הרישוי תחדש את רישיונו כפי שהיא נוהגת בכל נהג; היא אינה רשאית להתנות תנאים כלשהם לצורך חידוש רישיון הנהיגה.', 'רשות הרישוי חדש את רישיונו כפי שהיא נוהגת בכל נהג, בתנאי שלא הורשע ביותר מעבירה אחת בתקופה שבה היה "נהג חדש".', 'רשות הרישוי תחדש את רישיונו כפי שהיא נוהגת בכל נהג, ותסיר ממנו את ההגבלות של "נהג חדש".', 'רשות הרישוי רשאית לזמן אותו למבחני נהיגה, ואם יעמוד בהם ייחשב שוב ל"נהג חדש" במשך שנתיים.', 4, NULL, 11);
