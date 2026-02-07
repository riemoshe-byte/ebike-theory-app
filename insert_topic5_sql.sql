-- Insert topic 5 questions

-- Question 1
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'מהו כביש חד-סטרי?', 'כביש שתנועת כלי רכב מותרת בו בשני כיוונים.', 'כביש שתנועת כלי רכב מותרת בו בכיוון אחד בלבד.', 'כביש שיש בו רק נתיב נסיעה אחד לכל כיוון.', 'כביש שתנועת כלי רכב לא מותרת במניעה בכיוון אחד בלבד.', 2, 1);

-- Question 2
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'מהו מחלף?', 'מפגש של שני כבישים או יותר באותו מפלס, בדרך שאינה עירונית.', 'מפגש של דרכים במפלסים שונים, המאפשר מעבר בנסיעה מדרך לדרך.', 'שטח המפגש של שלושה כבישים באותו מפלס.', 'מפגש דרכים באחד במפלס בדרך עירונית בלבד.', 1, 2);

-- Question 3
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'באיזה סוג של כביש חלה חובה להשתמש בצידו הימני הקיצוני?', 'רק בכביש דו-סטרי.', 'בכל כביש.', 'רק בכביש חד-סטרי.', 'רק בכביש שאינו עירוני.', 1, 3);

-- Question 4
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (5, 'בתצלום שלפניך מוצגת דרך. באיזה מספר מסומן כביש בתצלום?', '4', '3', '1', '2', 1, 'topic5_q4.png', 4);

-- Question 5
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'אתם נוהגים בכביש חד-סטרי ובנתיב נסיעתכם יש מכשול. כיצד עליכם לנהוג?', 'יש לעקוף את המכשול מימין בלבד.', 'יש לעקוף את המכשול משמאל בלבד.', 'מותר לכם לעקוף את המכשול מצידו הימני או מצידו השמאלי, אלא אם כן סומן אחרת.', 'בדרך עירונית אפשר לעקוף את המכשול מימין או משמאל; בדרך שאינה עירונית – תמיד מימין.', 2, 5);

-- Question 6
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (5, 'בתצלום שלפניך מוצגת דרך. באיזה מספר מסומן נתיב בתצלום?', '3', '2', '4', '1', 2, 'topic5_q6.png', 6);

-- Question 7
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (5, 'בתצלום שלפניך מוצגת דרך. באיזה מספר מסומן שטח ההפרדה באיור?', '2', '3', '1', '4', 3, 'topic5_q7.png', 7);

-- Question 8
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (5, 'בתצלום שלפניך מוצגת דרך. באיזה מספר מסומן שול הדרך באיור?', '2', '3', '1', '4', 3, 'topic5_q8.png', 8);

-- Question 9
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'כיצד עליכם לנהוג ביציאה מחצר או מדרך גישה לבית, כשאתם עומדים לחצות את המדרכה?', 'במקרה כזה כללי נתינת זכות קדימה לכלי רכב אחרים זהים לכללים הנוהגים בצומת.', 'עליכם להאט ואף לעצור אם צריך, כדי לאפשר להולכי רגל לעבור בבטחה.', 'עליכם לתת זכות קדימה לכלי רכב שמגיעים מימין או לא לכלי רכב שמגיעים משמאל.', 'עליכם לנהוג על פי הכלל ״מי שמגיע ראשון יוצא ראשון״; הולכי רגל יאלצו לחכות שתעברו.', 1, 9);

-- Question 10
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'כיצד עליכם לנהוג ביציאה מחצר או מדרך גישה לבית, כשאתם עומדים להיכנס לכביש או לחצותו?', 'במקרה כזה כללי נתינת זכות קדימה לכלי רכב אחרים זהים לכללים הנוהגים בצומת.', 'עליכם לתת זכות קדימה לכלי הרכב המתקרבים אליכם בכביש שאליו אתם נכנסים.', 'עליכם לתת זכות קדימה רק לכלי הרכב הבאים מצד ימין.', 'עליכם לתת זכות קדימה לכלי הרכב המתרחקים מכם בכביש שאליו אתם נכנסים.', 1, 10);

-- Question 11
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (5, 'איזה מהכבישים שבאיור שלפניכם הוא חד-סטרי?', 'רחוב ב ורחוב ג.', 'רחוב א ורחוב ג.', 'רחוב ג בלבד.', 'רחוב א.', 3, 'topic5_q11.png', 11);

-- Question 12
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'מהו אזור מיתון תנועה?', 'אזור שהמהירות המרבית בו היא 30 קמ״ש.', 'אזור שנועד לתנועת כלי רכב איטיים בלבד.', 'אזור שהמהירות המרבית בו היא 40 קמ״ש.', 'אזור שהמהירות המרבית בו היא 25 קמ״ש.', 0, 12);

-- Question 13
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, image_url, order_index)
VALUES (5, 'האם מעבר חציה המחולק על ידי שטח ההפרדה, נחשב לשני מעברי חציה נפרדים?', 'כן, אבל רק אם יש גינה המפרידה ביניהם.', 'כן, מעבר חציה כזה נחשב לשני מעברי חציה נפרדים.', 'כן, אבל רק אם שטח ההפרדה נמשך לכל אורך הכביש.', 'לא, מעבר חציה כזה הוא מעבר חציה אחד ארוך.', 1, 'topic5_q13.png', 13);

-- Question 14
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'מהו סדר הפעולות שעל הנוהג בכלי רכב לעשות כשהוא מתכוון להאט?', 'לסמן לנהג מאחוריך בעזרת היד, להביט במראות כדי לראות את תגובתו ולהאט.', 'להביט במראות, להרפות מדושת הדלק ולהשתמש במלבים או בהילוכים.', 'להפנות את הראש לאחור כדי ללחוץ על דושת המלם ולהאט ובסיום להביט במראות.', 'ללחוץ בחוקה על דושת הבלם כדי ליידע את הנוהג מאחור על התחלת ההאטה.', 1, 14);

-- Question 15
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'מה היתרון בנהיגה בימין הכביש?', 'נהיגה בימין הכביש מסייעת לשמור על מרחק בטוח מכלי הרכב הנוסעים בנתיב הנגדי.', 'אין כל יתרון לנהיגה בימין הכביש.', 'נהיגה בימין הכביש מאפשרת להקטין את מרחק התגובה במקרה של סכנה מיידית.', 'נהיגה בימין הכביש מאפשרת להישאר בתוך המותר – לא יותר מ-40 ס״מ משפת הכביש.', 2, 15);

-- Question 16
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'מה היתרון בנהיגה בימין הכביש?', 'נהיגה בימין הכביש מונעת מכלי הרכב שמאחוריך את האפשרות לעקוף אותך.', 'נהיגה בימין הכביש יוצרת מרחוון ביטחון ביניכם לבין כלי הרכב הנע ממול.', 'אין כל יתרון לנהיגה בימין הכביש.', 'נהיגה בימין הכביש מאפשרת להישאר בתוך המותר – לא יותר מ-40 ס״מ משפת הכביש.', 1, 16);

-- Question 17
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'מהו "שטח מת"?', 'השטח מסביב לכלי הרכב שאינו סלול.', 'חטש סביב לכלי רכב שהנהג איננו יכול להבחין בו ובנמצאים בתוכו.', 'שטח מסביב לכלי רכב שהנהג אינו יכול להביט בו ונמצאים בתוכו.', 'המרחק שהנהג חייב לשמור מכלי רכב אחר בנסיעה לאחור.', 1, 17);

-- Question 18
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'האם מותר לנסוע על אי תנועה?', 'מותר, אך בתנאי שנוסעים עליו לאט ובזהירות.', 'אסור במקרה.', 'מותר, רק אם כן מוצב עליו מכשול בנוי.', 'אסור לנסוע על שטח הפרדה אך מותר לחצות אותו.', 1, 18);

-- Question 19
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'כיצד עליכם לנהוג ביציאה מחצר, מתחנת דלק או מדרך גישה לבית?', 'עליכם לתת זכות קדימה לכלי הרכב המתקרבים אליכם בכביש שאליו אתם נכנסים ולהולכי הרגל שעל המדרכה.', 'עליכם לתת זכות קדימה לכלי רכב שמגיעים מימין אך לא לכלי רכב שמגיעים משמאל.', 'במקרה כזה כללי נתינת זכות קדימה זהים לכללים הנוהגים בצומת.', 'עליכם לתת זכות קדימה לכלי הרכב הבאים מימין בלבד.', 0, 19);

-- Question 20
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'מהו נתיב האצה?', 'נתיב המשמש להגברת המהירות בכניסה לדרך שהתנועה בה מהירה יחסית.', 'נתיב בירידות תלולות וארוכות המשמש למילוט במקרה של תקלה בבלמים.', 'הביתנ המשמש ליציאה מדרך מהירה או מדרך אחרת שאינה עירונית.', 'הנתיב השמאלי ביותר שמיועד לכלי רכב הנוסעים במהירות המרבית המותרת.', 0, 20);

-- Question 21
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'באיזה מהמקרים האלה מותר לחצות אי תנועה המסומן על גבי הדרך?', 'חציית אי תנועה מותרת רק לכלי רכב דו-גלגלי שעוקף טור מכוניות הנע באיטיות.', 'במקרה ששוטר או פקח תנועה מורים לעשות כן.', 'בכל מקרה שבו תוכנת הניווט מורה לנהג לפנות ימינה או שמאלה.', 'במקרה של עומס תנועה חריג בכביש ראשי או בכביש מהיר.', 1, 21);

-- Question 22
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'מהו שטח הפרדה בנוי?', 'שטח המחלק את הדרך לאורכה באמצעות הגבהה או תקן ביטחות.', 'קו רצוף המסומן על גבי הכביש ואסור לחצות אותו.', 'שטח שמסומן בקווים לבנים על גבי הכביש וחצייתו אסורה.', 'שול של דרך עירונית הסמוכה לבתי מגורים או למוסדות חינוך.', 0, 22);

-- Question 23
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'כיצד יש לנהוג ברחוב משולב?', 'יש ליסור בכל כניסה לרחוב משולב או בכל פעם שמתחילים לנסוע בו.', 'יש לנהוג בזהירות כדי להימנע מפגיעה במשתמשי הדרך האחרים.', 'יש לנהוג במהירות נמוכה ובשום מקרה לא לנסוע לאחור.', 'יש להימנע מנסיעה ברחוב משולב בזמן שילדים משחקים בו.', 1, 23);

-- Question 24
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'מהו "אי תנועה"?', 'שטח המיועד להפרדה בין נתיבים ומסומן לשם כך על גבי הכביש.', 'אזור בדרך עירונית המיועד לחניה של כלי רכב דו-גלגלי.', 'מפרץ עצירה המיועד לשימוש במקרה של תקלה בכלי הרכב.', 'רוזא בדרך בין-עירונית שמיועד לעצירה או לחניה.', 0, 24);

-- Question 25
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'באיזה מהמקרים האלה מותר לכלי רכב לעצור על אי תנועה?', 'במקרה שהנהג חייב לענות לשיחת טלפון דחופה.', 'במקרה של תקלה בכלי הרכב.', 'במקרה שהנהג גילה שהוא טעה בדרך.', 'במקרה שהנהג עייף וקוקז למנוחה קצרה.', 1, 25);

-- Question 26
INSERT INTO questions (topic_id, question_text, answer_1, answer_2, answer_3, answer_4, correct_answer, order_index)
VALUES (5, 'מהו רחוב משולב?', 'הדרך המיועדת למשחקי ילדים, להולכי רגל ולתנועת כלי רכב, ובכניסה אליה מוצב תמרור המורה על כך.', 'דרך ראשית שאליה משתלבת התנועה ממכה הרחובות.', 'רחוב המיועד למשחקי ילדים, להולכי רגל ולתנועת כלי רכב שאינם מנועיים בלבד.', 'ביתנ המאפשר השתלבות של כלי רכב בדרך מהירה.', 0, 26);
