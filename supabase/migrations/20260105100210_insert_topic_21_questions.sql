/*
  # Insert Topic 21 Questions: תאונת דרכים ו"כמעט תאונה" (Road Accidents and "Near Miss")

  1. Questions Added
    - 7 questions total for Topic 21
    - Questions cover road accident procedures including:
      - Obligations after accident with injuries
      - Obligations after property damage accident
      - Hitting parked vehicle procedures
      - License suspension conditions
      - Required information disclosure
      - Assisting at accident scenes

  2. Answer Randomization
    - All answers are shuffled randomly
    - Correct answer positions vary across questions
    - Maintains answer integrity through shuffle process

  3. Images
    - No images for this topic (all NULL)

  4. Notes
    - Topic ID: 21
    - Order indices match question numbers (1-7)
    - Hebrew text properly escaped for SQL insertion
*/

-- Topic 21: תאונת דרכים ו"כמעט תאונה" (Road Accidents and "Near Miss")

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (21, 'נהג בכלי רכב שהיה מעורב בתאונת דרכים שבה נפגע אדם – כיצד עליו לנהוג?', 'עליו לפנות את הכביש ולהודיע למשטרה על התאונה.', 'עליו לפנות את כלי הרכב שלו כדי למנוע הפרעה לתנועה שבדרך ולהזעיק את כוחות ההצלה.', 'עליו להשאיר את כלי הרכב שלו במקום התאונה, אלא אם כן הורה לו שוטר אחרת, או היה הכרח להשתמש בכלי הרכב כדי לפנות נפגעים.', 'אם הוא אינו האשם בתאונה, אלא האחריות על התאונה היא של הנהג האחר, עליו לפנות את כלי הרכב שלו.', 3, NULL, 1);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (21, 'כיצד צריך לפעול נהג כלי רכב שמעורב בתאונת דרכים שיש בה נפגעים?', 'עליו לדווח למשטרה על התאונה בתוך 72 שעות.', 'עליו להחליף פרטים עם שאר המעורבים בתאונה ולעזוב את המקום.', 'עליו לנסוע לתחנת המשטרה ולמסור שם את פרטיו.', 'עליו להגיש לנפגע עזרה כפי יכולתו, להזעיק את כוחות ההצלה ולהמתין לבואם.', 4, NULL, 2);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (21, 'כיצד צריכים לנהוג המעורבים בתאונת דרכים שנגרם בה רק נזק לרכוש?', 'עליהם למסור זה לזה את הפרטים המזהים שלהם ולהמתין לשירותי ההצלה בלי להזיז את כלי הרכב.', 'עליהם לפנות מייד את כלי הרכב מהכביש ולמסור זה לזה את הפרטים המזהים שלהם.', 'עליהם להזעיק את כוחות ההצלה ולהמתין במקום התאונה בלי להזיז את כלי הרכב.', 'עליהם לדווח למשטרה ולהמתין להוראותיה.', 2, NULL, 3);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (21, 'כיצד צריך לפעול נהג שפגע בכלי רכב חונה אם בעלי כלי הרכב הנפגע לא נכח במקום בזמן הפגיעה?', 'עליו לעזוב את המקום במהירות ולמסור למשטרה את פרטי האירוע בשלב מאוחר יותר.', 'עליו להשאיר את כלי הרכב שלו במקום התאונה, לא להזיז אותו ולהמתין לבוא בוחן התנועה.', 'עליו לדווח למשטרה על האירוע ולהמתין במקום לבוא שוטר.', 'עליו להשאיר את פרטיו המזהים במקום בולט לעין, ולדווח לתחנת המשטרה הקרובה בתוך 24 שעות.', 4, NULL, 4);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (21, 'באיזה מקרה יפסול קצין משטרה רישיון נהיגה של נהג למשך 90 יום?', 'כאשר יש חשד סביר שהנהג היה מעורב בתאונה שבה נגרם נזק לרכוש.', 'כאשר הנהג לא ציית לתמרור "עצור".', 'כאשר הנהג לא נתן זכות קדימה.', 'כאשר יש חשד סביר שהנהג אשם בגרימת תאונת דרכים שבה נהרג אדם.', 4, NULL, 5);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (21, 'מה הם הפרטים שנהג כלי רכב המעורב בתאונת דרכים שיש בה נפגעים חייב למסור?', 'אין צורך למסור פרטים כלשהם אם לוחיות הזיהוי של כלי הרכב שלמות וקריאות.', 'שמו, מספר תעודת הזהות שלו ומספר הטלפון שלו.', 'רק מספר רישיון הנהיגה שלו ומספר הרישוי של כלי הרכב שבו נהג.', 'שמו, מענו, מספר רישיון הנהיגה שלו, מספר הרישוי של כלי הרכב שבו נהג ושם הבעלים של כלי הרכב.', 4, NULL, 6);

INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (21, 'כיצד צריך לפעול אדם הנוהג בכלי רכב ועובר במקום שאירעה בו תאונת דרכים שיש בה נפגעים?', 'עליו לעזוב את המקום במהירות כדי שלא לחסום את הדרך ולאחר מכן להזעיק את כוחות ההצלה.', 'עליו לעצור בצד הדרך, לסייע בפינוי כלי הרכב מן הכביש ולאפשר לתנועה לזרום ללא הפרעה.', 'עליו לעצור במקום התאונה, להזעיק את כוחות ההצלה ולהגיש עזרה לנפגעים על פי יכולתו והכשרתו.', 'עליו לעצור בצד הדרך ולסמן את מקום התאונה במשולש אזהרה שייראה למרחק של 50 מטר לפחות.', 3, NULL, 7);
