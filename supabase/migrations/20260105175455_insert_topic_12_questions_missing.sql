/*
  # הוספת השאלות החסרות לנושא 12

  1. שאלות חדשות
    - השאלות החסרות (2, 6-8, 10-11, 20-26) בנושא "תפיסת סיכונים וזיהוי מוקדם של סכנות בדרך"
    - רוב השאלות כוללות סרטוני יוטיוב המוצגים כ-video_url
    - השאלות עוסקות בזיהוי סיכונים ממשיים ופוטנציאליים בדרך
*/

-- שאלה 2
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  12,
  'איזה מהפרטים שמופיעים בסרטון עלול לגרום לסכנה?',
  'רוח צד מכיוון הים, שיכולה להקשות על ההיגוי.',
  'הולכי רגל שחוצים במקום אסור.',
  'מכונית שחונה בחנייה כפולה בנתיב הנגדי.',
  'מכוניות שחונות בשני צידי הכביש בניגוד לחוק.',
  3,
  NULL,
  'https://www.youtube.com/watch?v=bMUN3463Tm8',
  2
);

-- שאלה 6
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  12,
  'איזו סכנה פוטנציאלית באה לידי ביטוי בסרטון?',
  'אי אפשר לסטות לצד הדרך במקרה הצורך.',
  'המכונית שמגיעה מימין עלולה להתפרץ לנתיב הנסיעה.',
  'עמודי התאורה מצד שמאל צמודים לשפת הכביש.',
  'העצים חוסמים את שדה הראייה מימין.',
  2,
  NULL,
  'https://www.youtube.com/watch?v=IxzsiwFm2rQ',
  6
);

-- שאלה 7
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  12,
  'איזו סכנה פוטנציאלית באה לידי ביטוי בסרטון?',
  'המונית שנוסעת בנתיב הימני עלולה להתפרץ לנתיב השמאלי בגלל כלי רכב החונים חנייה כפולה בנתיב נסיעתה.',
  'המשאית שעצרה לפרוק סחורה ואינה מאפשרת להבחין ברמזור בזמן.',
  'כלי רכב שחוצים את הצומת מהכביש שמשמאל בזמן שהרמזור אדום.',
  'כלי רכב שחונים חנייה כפולה חוסמים את המכוניות החונות כחוק ובכך מונעים לחלוטין את תנועתן.',
  1,
  NULL,
  'https://www.youtube.com/watch?v=RweWCDLMhR8',
  7
);

-- שאלה 8
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  12,
  'האם המכונית הלבנה שעומדת בנתיב הנגדי עלולה לגרום לסכנה?',
  'המכונית עלולה לגרום לסכנה רק אם תתחיל בנסיעה.',
  'המכונית אינה יכולה לגרום לסכנה משום שהיא אינה נוסעת.',
  'המכונית עלולה לגרום לסכנה משום שהיא עלולה לאלץ מכוניות שעשויות להגיע מן הנתיב הנגדי לסטות לנתיב נסיעתכם.',
  'המכונית עלולה לגרום לסכנה כי אי אפשר להבחין בה במועד ולכן היא מאלצת את כל הנהגים המשתמשים בכביש לבלום בלימת פתע.',
  3,
  NULL,
  'https://www.youtube.com/watch?v=6HnV5a81WbQ',
  8
);

-- שאלה 10
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  12,
  'איזו סכנה באה לידי ביטוי בסרטון?',
  'המשאית שחונה חנייה כפולה עלולה להסתיר הולכי רגל החוצים את הכביש.',
  'המשאית שפורקת סחורה אינה מאפשרת להבחין ברמזור בזמן.',
  'התנועה שחוצה את הצומת בזמן שהרמזור אדום.',
  'כלי הרכב שחונים חנייה כפולה חוסמים את המכוניות החונות כחוק ומונעים את תנועתן.',
  1,
  NULL,
  'https://www.youtube.com/watch?v=RweWCDLMhR8',
  10
);

-- שאלה 11
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  12,
  'איזה מהפרטים שמופיעים בסרטון עלול לגרום לסכנה?',
  'שיפוע הכביש מקשה על הנהג להבחין במכוניות הנוסעות בנתיב הנגדי.',
  'שדה הראייה אינו מאפשר להבחין במכוניות שעלולות להגיע מהדרך שמימין.',
  'כביש צר שאינו מאפשר תנועה לשני הכיוונים בו־זמנית.',
  'אי אפשר להבחין בצומת המרומזר ממרחק מספיק.',
  1,
  NULL,
  'https://www.youtube.com/watch?v=9I0OQDR93ew',
  11
);

-- שאלה 20
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  12,
  'מה הסכנה הפוטנציאלית בקטע הדרך שבתצלום שלפניכם?',
  'אין כל סכנה בקטע דרך זה.',
  'קו ההפרדה מונע מכם עקיפה או פנייה.',
  'בשל העלייה התלולה המנוע עלול להתחמם יתר על המידה.',
  'כלי רכב שבא מן הכיוון הנגדי עלול להופיע בנתיב נסיעתכם.',
  4,
  'topic12_q20.png',
  NULL,
  20
);

-- שאלה 21
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  12,
  'מה הסכנה הפוטנציאלית בקטע הדרך שבתצלום שלפניכם?',
  'סטייה לנתיב הנגדי בשל הנסיעה בעקומה חדה במורד.',
  'אין כל סכנה בקטע דרך זה.',
  'קו ההפרדה מונע מכם עקיפה או פנייה.',
  'בשל העלייה התלולה המנוע עלול להתחמם יתר על המידה.',
  1,
  'topic12_q21.png',
  NULL,
  21
);

-- שאלה 22
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  12,
  'איזה גורם סיכון בא לידי ביטוי בסרטון שלפניכם?',
  'הס נוּור מקשה על ההבחנה בהולכי הרגל.',
  'מכוניות שחונות בצד הדרך אינן מאפשרות את הנסיעה בנתיב הימני.',
  'הולך רגל התחיל לחצות במעבר החציה.',
  'הנהגים של כלי הרכב שבאים מהכיוון הנגדי אינם מקפידים על נהיגה בימין הכביש.',
  1,
  NULL,
  'https://youtu.be/d9_7PoUds1E',
  22
);

-- שאלה 23
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  12,
  'איזו סכנה ממשית באה לידי ביטוי בסרטון שלפניכם?',
  'פגיעה בהולכי הרגל שאינם מקפידים לחצות במעבר החציה.',
  'המונית שחוסמת את נתיב הנסיעה מאלצת לעקוף אותה.',
  'תנאי התאורה ומזג האוויר אינם מאפשרים להבחין במכוניות שנוסעות בנתיב הנגדי.',
  'נהג של מכונית חונה עלול לפתוח את הדלת ולצאת ממנה אל נתיב הנסיעה שלכם.',
  1,
  NULL,
  'https://youtu.be/6pY__03wdXM',
  23
);

-- שאלה 24
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  12,
  'האם מצבורי הסחורות שמוצבים על המדרכות מהווים גורם סיכון?',
  'מצבורי הסחורות אינם מהווים גורם סיכון משום שהם אינם חוסמים את נתיב הנסיעה.',
  'מצבורי הסחורות מהווים גורם סיכון משום שהם מונעים את החנייה סמוך למדרכה הימנית.',
  'מצבורי הסחורות מהווים גורם סיכון משום שהם חוסמים את המדרכות למעבר הולכי רגל.',
  'מצבורי הסחורות אינם מהווים גורם סיכון משום שהם מאלצים את הנהג להאט.',
  3,
  NULL,
  'https://youtu.be/411gaoxl3H4',
  24
);

-- שאלה 25
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  12,
  'איזה מהמשפטים שלפניכם נכון?',
  'רק מצבורי הסחורות שמונחים על הכביש מהווים גורם סיכון.',
  'מצבורי הסחורות אינם גורמים לסיכון מפני שהם אינם חוסמים את נתיב הנסיעה.',
  'בכביש זה יכולה להיווצר סכנה רק בקטעי הדרך שבהם חונים כלי רכב.',
  'בגלל מצבורי הסחורות שעל המדרכות, הולכי רגל ייאלצו ללכת בכביש.',
  4,
  NULL,
  'https://youtu.be/411gaoxl3H4',
  25
);

-- שאלה 26
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, video_url, order_index)
VALUES (
  12,
  'איזה גורם סיכון מופיע בסרטון?',
  'הס נוּור אינו מאפשר להבחין במתרחש בכביש.',
  'האוטובוס שעומד בתחנה אינו מאפשר להבחין במתרחש בנתיב הנסיעה.',
  'המכוניות שחונות בצד הדרך אינן מאפשרות את התנועה בנתיב הימני.',
  'הנהגים של כלי הרכב שבאים מן הכיוון הנגדי אינם מקפידים על נהיגה בימין הכביש.',
  1,
  NULL,
  'https://www.youtube.com/watch?v=-z9uUXWEcF4',
  26
);
