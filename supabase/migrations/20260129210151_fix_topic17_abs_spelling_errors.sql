/*
  # Fix Topic 17 ABS spelling errors

  1. Changes
    - Fix ABS spelling in multiple questions in topic 17
    - Change "אֵ יי־בִ י־אֶ ס" to "אֵיי־בִי־אֶס"
    - Change "אֵ י־בִ י־אֶ ס" to "אֵיי־בִי־אֶס"
    - Change "א י־ב י־א ס" to "אֵיי־בִי־אֶס"
    - Change "הא י־ב י־א ס" to "האֵיי־בִי־אֶס"
    
  2. Questions affected:
    - Question 7 (order_index 7)
    - Question 19 (order_index 19)
    - Question 20 (order_index 20) - answer 1
    - Question 21 (order_index 21)
    - Question 22 (order_index 22) - question text and answer 2
*/

-- Question 7
UPDATE questions
SET question_text = 'מה תפקידה של מערכת אֵיי־בִי־אֶס (ABS)?'
WHERE topic_id = 17 AND order_index = 7;

-- Question 19
UPDATE questions
SET question_text = 'מה תפקידה של מערכת אֵיי־בִי־אֶס (ABS)?'
WHERE topic_id = 17 AND order_index = 19;

-- Question 20 - answer 1
UPDATE questions
SET answer_1 = 'יש להאט ולהסתמך על מערכת האֵיי־בִי־אֶס (ABS).'
WHERE topic_id = 17 AND order_index = 20;

-- Question 21
UPDATE questions
SET question_text = 'מדוע עלולים מי הגשמים לגרום להחלקת כלי הרכב, גם אם הוא מצויד במערכת למניעת נעילת הגלגלים אֵיי־בִי־אֶס, ABS?'
WHERE topic_id = 17 AND order_index = 21;

-- Question 22 - question text and answer 2
UPDATE questions
SET 
  question_text = 'למה תגרום לחיצה חזקה על דוושת הבלם כאשר מערכת הבלמים בכלי הרכב תקינה וכוללת את המערכת למניעת נעילת הגלגלים (אֵיי־בִי־אֶס, ABS)?',
  answer_2 = 'הלחיצה על הדוושה תגרום להפסקת הפעילות של המערכת למניעת נעילת הגלגלים (אֵיי־בִי־אֶס, ABS).'
WHERE topic_id = 17 AND order_index = 22;
