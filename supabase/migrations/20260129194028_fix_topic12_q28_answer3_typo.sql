/*
  # Fix typo in Topic 12 Question 28 Answer 3
  
  Fix spelling error in answer 3: "בתהירות" → "במהירות"
  Question: "מהי הסכנה המופיעה בסרטון שלפניכם?"
*/

UPDATE questions
SET answer_3 = 'פגיעה ברוכב האופנוע שמגיח במהירות ועוקף כלי רכב מימין.'
WHERE topic_id = 12 
  AND question_text = 'מהי הסכנה המופיעה בסרטון שלפניכם?'
  AND answer_3 LIKE '%בתהירות%';
