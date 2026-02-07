/*
  # Insert Topic 4 Questions - Principles of Safe Driving

  1. Changes
    - Insert 24 questions for topic 4 (עקרונות ההתנהגות הבטיחותית)
    - Questions cover safety principles including:
      - Principle of doubt and uncertainty
      - Principle of visibility and prominence
      - Principle of diversity
      - Principle of safety envelope (gap)
      - Principle of competence and skill
      - Principle of comprehensive consideration
    
  2. Question Details
    - All questions have 4 answer options with shuffled order
    - 14 questions include image references (question_170.png through question_183.png)
    - Order index ranges from 0 to 23
    - All questions are in Hebrew language
*/

-- Question 4.1
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'אחת מתקנות התעבורה קובעת שחובה לנהוג בכלי רכב במהירות סבירה המתחשבת בכל הנסיבות הקיימות והצפויות, ובתנאי הדרך והתנועה בה. לאיזו מעקרונות ההתנהגות הבטיחותית קשורה זו הנקת בעיקר?',
  'לעקרון ההראות והבולטות ולעקרון הבקיאות והכישרות.',
  'לעקרון השוני והרבגוניות ולעקרון הבקיאות והכישרות.',
  'לעקרון ההתייחסות הכוללת ולעקרון הספק והאירידאות.',
  'לעקרון הסכנות והקיימות והצפוריות, ולעקרון הבקיאות והכישרות.',
  3,
  NULL,
  NULL,
  0
);

-- Question 4.2
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'אחת מתקנות התעבורה קובעת שבנתיב המיועד להתחבורה ציבורית תיאסר הנסיעה של כלי רכב אחרים. לאיזו מעקרונות ההתנהגות הבטיחותית תקנה זו קשורה בעיקר?',
  'לעקרון הספק והאירידאות.',
  'לעקרון הבולטות.',
  'לעקרון השוני והרבגוניות.',
  'לעקרון מעטפת הבטיחות (הפער).',
  3,
  NULL,
  NULL,
  1
);

-- Question 4.3
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'הנוהג בדרך עירונית חייב להניח שיש בקרבת מקום הולכי רגל שעשויים לנסות לחצות את הכביש, ועליו לנהוג בהתאם. לאיזו מעקרונות ההתנהגות הבטיחותית חובה זו קשורה בעיקר?',
  'לעקרון הבולטות.',
  'לעקרון הספק והאירידאות.',
  'לעקרון השוני והרבגוניות.',
  'לעקרון הבקיאות והכישרות.',
  2,
  NULL,
  NULL,
  2
);

-- Question 4.4
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'אחת מתקנות התעבורה קובעת כי נהג חייב להאט ואף לעצור במידת הצורך אם הוא מתקרב לקבוצת ילדים, להתקהלות או למעבר חציה שבקרבתו אנשים.',
  'לעקרון ההתייחסות הכוללת ולעקרון השוני והרבגוניות.',
  'לעקרון הבולטות.',
  'לעקרון הספק והאירידאות.',
  'לעקרון השוני והרבגוניות ולעקרון הבקיאות והכישרות.',
  3,
  NULL,
  NULL,
  3
);

-- Question 4.5
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'אחת מתקנות התעבורה קובעת כי נהג שנוסע מאחורי כלי רכב אחר, חייב לשמור על חוור שיאפשר לו לעצור בכל עת כדי למנוע תאונה. לאילו מעקרונות ההתנהגות הבטיחותית חובה זו קשורה בעיקר?',
  'לעקרון מעטפת הבטיחות (הפער).',
  'לעקרון ההתייחסות הכוללת.',
  'לעקרון הבולטות.',
  'לעקרון השוני והרבגוניות.',
  1,
  NULL,
  NULL,
  4
);

-- Question 4.6
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'על פי איזה עיקרון מעקרונות ההתנהגות הבטיחותית חלה חובה להשתמש במשולש אזהרה כאשר מעמידים כלי רכב בצד הכביש במקרה של תקלה?',
  'עקרון השוני והרבגוניות.',
  'עקרון ההתייחסות הכוללת.',
  'עקרון הבולטות.',
  'עקרון הספק וה איירודאות.',
  3,
  NULL,
  NULL,
  5
);

-- Question 4.7
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'לפניכם תמרורים הקשורים לסכנות שעלולות להיגרם בדרך. איזה עיקרון מעקרונות ההתנהגות הבטיחותית בא לידי ביטוי בכל התמרורים האלה?',
  'עקרון הבולטות.',
  'עקרון השוני והרבגוניות.',
  'עקרון הספק והאירידאות.',
  'עקרון ההתייחסות הכוללת.',
  3,
  '/question_170.png',
  NULL,
  6
);

-- Question 4.8
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'התמרור שלפניכם מוצב בכניסה לדרך בעלת מאפיינים מיוחדים. בהתאם לאילו עקרונות מעקרונות ההתנהגות הבטיחותית יש לנהוג על פי תמרור זה?',
  'עקרון מעטפת הבטיחות (הפער).',
  'עקרון הבולטות.',
  'עקרון השוני והרבגוניות.',
  'עקרון הספק והאירודאות.',
  3,
  '/question_171.png',
  NULL,
  7
);

-- Question 4.9
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'התמרורים שלפניכם אוסרים את הכניסה של כלי רכב מסוימים לדרך כלשהי. איזה עיקרון מעקרונות ההתנהגות הבטיחותית בא לידי ביטוי בכל התמרורים האלה?',
  'עקרון השוני והרבגוניות.',
  'עקרון הספק והאירידאות.',
  'עקרון ההתייחסות הכוללת.',
  'עקרון הבולטות.',
  1,
  '/question_172.png',
  NULL,
  8
);

-- Question 4.10
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'לפניכם מוצב התמרור הזה. איזה עיקרון מעקרונות ההתנהגות הבטיחותית בא לידי ביטוי בהוראה של התמרור?',
  'עקרון הספק והאי-וודאות.',
  'עקרון ההתייחסות הכוללת.',
  'עקרון השוני והרבגוניות.',
  'עקרון הבולטות.',
  3,
  '/question_173.png',
  NULL,
  9
);

-- Question 4.11
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'לפניכם מוצב התמרור הזה. איזה עיקרון מעקרונות ההתנהגות הבטיחותית בא לידי ביטוי בהוראה של התמרור?',
  'עקרון הבולטות.',
  'עקרון השוני והרבגוניות.',
  'עקרון המעטפת (הפער).',
  'עקרון הבקיאות והכישרות.',
  2,
  '/question_174.png',
  NULL,
  10
);

-- Question 4.12
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'לפניכם מוצב התמרור הזה. איזה עיקרון מעקרונות ההתנהגות הבטיחותית בא לידי ביטוי בהוראה של התמרור?',
  'עקרון הספק והאירידאות ועקרון מעטפת הבטיחות (הפער).',
  'עקרון הבקיאות והכישרות ועקרון השוני והרבגוניות.',
  'עקרון ההתייחסות הכוללת.',
  'עקרון הבקיאות והכישרות ועקרון השוני והרבגוניות.',
  1,
  '/question_175.png',
  NULL,
  11
);

-- Question 4.13
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'לפניכם מוצב התמרור הזה. איזה עיקרון מעקרונות ההתנהגות הבטיחותית בא לידי ביטוי בהוראה של התמרור?',
  'עקרון מעטפת הבטיחות (הפער).',
  'עקרון הבולטות.',
  'עקרון הספק והאי-וודאות.',
  'עקרון השוני והרבגוניות.',
  2,
  '/question_176.png',
  NULL,
  12
);

-- Question 4.14
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'אחת מתקנות התעבורה קובעת שאסור לאדם לנהוג בכלי רכב אלא אם הוא יודע להפעילו כראוי ובבטחה, וכלי הרכב חייב להיות תקין באופן שלא יסכן את הנוסעים בו ואת משתמשי הדרך האחרים. איזה מעקרונות ההתנהגות הבטיחותית תקנה זו משמשת?',
  'עקרון הספק והאי-וודאות.',
  'עקרון ההתייחסות הכוללת.',
  'עקרון מעטפת הבטיחות (עקרון הפער).',
  'עקרון הבקיאות והכישרות.',
  4,
  NULL,
  NULL,
  13
);

-- Question 4.15
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'במרבית זמן הנהיגה המבט של הנהג מופנה לפנים, משום שכלי רכבו נע קדימה. עם זאת, הוא חייב לשים לב לתנועה הסובבת אותו ולא להתעלם מכלי הרכב שנעים מימינו, משמאלו ומאחוריו. איזה מעקרונות ההתנהגות הבטיחותית חובה זו משמשת?',
  'עקרון השוני והרבגוניות.',
  'עקרון ההתייחסות הכוללת.',
  'עקרון הספק והאי-וודאות.',
  'עקרון מעטפת הבטיחות (עקרון הפער).',
  2,
  NULL,
  NULL,
  14
);

-- Question 4.16
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'נהגת הבחינה נתקלה בכדור שהתגלגל לכביש מבין מכוניות חונות. היא האטה את מהירות נסיעתה והייתה מוכנה לבלימת חירום. איזה מעקרונות ההתנהגות הבטיחותית בא לידי ביטוי בפעולה של הנהגת?',
  'עקרון הספק והאי-וודאות ועקרון מעטפת הבטיחות (הפער).',
  'עקרון ההתייחסות הכוללת ועקרון השוני והרבגוניות.',
  'עקרון הבולטות ועקרון הבקיאות והכישרות.',
  'עקרון השוני והרבגוניות ועקרון הבולטות.',
  1,
  NULL,
  NULL,
  15
);

-- Question 4.17
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  '"זכות קדימה היא זכות שמקבלים ולא זכות שלוקחים". איזה מעקרונות ההתנהגות הבטיחותית בא לידי ביטוי באמירה זו?',
  'עקרון השוני והרבגוניות.',
  'עקרון הספק והאירידאות.',
  'עקרון הבולטות.',
  'עקרון מעטפת הבטיחות (הפער).',
  2,
  NULL,
  NULL,
  16
);

-- Question 4.18
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'לפניכם מוצב התמרור הזה: איזה עיקרון מעקרונות ההתנהגות הבטיחותית בא לידי ביטוי בהוראה של התמרור?',
  'עיקרון הבולטות.',
  'עקרון הספק ואי הוודאות.',
  'עיקרון השוני והרבגוניות.',
  'עקרון מעטפת הבטיחות (הפער).',
  3,
  '/question_177.png',
  NULL,
  17
);

-- Question 4.19
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'לפניכם מוצב התמרור הזה: איזה עיקרון מעקרונות ההתנהגות הבטיחותית בא לידי ביטוי בהוראה של התמרור?',
  'עיקרון השוני והרב גוניות.',
  'עיקרון הבולטות.',
  'עקרון הספק ואי הוודאות.',
  'עיקרון מעטפת הבטיחות (הפער).',
  1,
  '/question_178.png',
  NULL,
  18
);

-- Question 4.20
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'לפניכם מוצב התמרור הזה: איזה עיקרון מעקרונות ההתנהגות הבטיחותית בא לידי ביטוי בהוראה של התמרור?',
  'עקרון ההתייחסות הכוללת.',
  'עיקרון הבולטות.',
  'עקרון מעטפת הבטיחות (הפער).',
  'עיקרון השוני והרבגוניות.',
  4,
  '/question_179.png',
  NULL,
  19
);

-- Question 4.21
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'לפניכם מוצב התמרור הזה: איזה עיקרון מעקרונות ההתנהגות הבטיחותית בא לידי ביטוי בהוראה של התמרור?',
  'עקרון הספק והאי-וודאות.',
  'עיקרון השוני והרבגוניות.',
  'עקרון מעטפת הבטיחות (הפער).',
  'עקרון הבולטות.',
  2,
  '/question_180.png',
  NULL,
  20
);

-- Question 4.22
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'לפניכם מוצב התמרור הזה: איזה עיקרון מעקרונות ההתנהגות הבטיחותית בא לידי ביטוי בהוראה של התמרור?',
  'עקרון ההתייחסות הכוללת.',
  'עיקרון השוני והרב גוניות.',
  'עקרון הספק והאי-וודאות.',
  'עקרון הבולטות.',
  2,
  '/question_181.png',
  NULL,
  21
);

-- Question 4.23
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'לפניכם מוצב התמרור הזה: איזה עיקרון מעקרונות ההתנהגות הבטיחותית בא לידי ביטוי בהוראה של התמרור?',
  'עיקרון הכישרות והבקיאות.',
  'עקרון ההתייחסות הכוללת ועקרון השוני והרבגוניות.',
  'עקרון השוני והרבגוניות.',
  'עקרון הבקיאות והכישרות ועקרון הבולטות.',
  3,
  '/question_182.png',
  NULL,
  22
);

-- Question 4.24
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  4,
  'לפניכם מוצב התמרור הזה: איזה עיקרון מעקרונות ההתנהגות הבטיחותית בא לידי ביטוי בהוראה של התמרור?',
  'עקרון ההתייחסות הכוללת.',
  'עקרון השוני והרבגוניות.',
  'עקרון הבולטות.',
  'עקרון הבקיאות והכישרות.',
  1,
  '/question_183.png',
  NULL,
  23
);
