# איך להוסיף שאלות למערכת

המערכת כבר מוכנה עם 23 נושאים וסרטוני הסבר. כעת צריך להוסיף את השאלות מקובץ ה-PDF.

## דרכים להוסיף שאלות:

### דרך 1: דרך Supabase Dashboard (מומלץ)

1. היכנס ל-Supabase Dashboard שלך
2. עבור ל-Table Editor
3. בחר את הטבלה `questions`
4. לחץ על "Insert row" והכנס שאלות אחת אחת

### דרך 2: דרך SQL

הרץ קוד SQL כמו הדוגמה הבאה:

```sql
INSERT INTO questions (
  topic_id,
  question_text,
  answer_1,
  answer_2,
  answer_3,
  answer_4,
  correct_answer,
  image_url,
  video_url,
  order_index
) VALUES
(
  1, -- מספר הנושא (1-23)
  'מה המשמעות של תמרור עצור?', -- טקסט השאלה
  'חובה לעצור לפני קו העצירה', -- תשובה 1
  'המתן לרכב מאחור', -- תשובה 2
  'האט לפני הצומת', -- תשובה 3
  'תן זכות קדימה', -- תשובה 4
  1, -- מספר התשובה הנכונה (1-4)
  NULL, -- קישור לתמונה (אם יש)
  NULL, -- קישור לסרטון יוטיוב (אם יש)
  1 -- מספר סידורי בנושא
);
```

### דרך 3: דרך JavaScript/TypeScript

צור קובץ סקריפט שקורא את ה-PDF ומכניס את השאלות:

```typescript
import { supabase } from './src/lib/supabase';

const questions = [
  {
    topic_id: 1,
    question_text: 'מה המשמעות של תמרור עצור?',
    answer_1: 'חובה לעצור לפני קו העצירה',
    answer_2: 'המתן לרכב מאחור',
    answer_3: 'האט לפני הצומת',
    answer_4: 'תן זכות קדימה',
    correct_answer: 1,
    image_url: null,
    video_url: null,
    order_index: 1
  },
  // ... עוד שאלות
];

async function insertQuestions() {
  const { data, error } = await supabase
    .from('questions')
    .insert(questions);

  if (error) {
    console.error('Error:', error);
  } else {
    console.log('Questions inserted successfully!');
  }
}

insertQuestions();
```

## פורמט של שאלה עם תמונה:

```sql
INSERT INTO questions (...) VALUES (
  1,
  'איזה סימן תנועה מוצג בתמונה?',
  'תמרור עצור',
  'תמרור תן זכות קדימה',
  'תמרור אסור להיכנס',
  'תמרור איסור חניה',
  1,
  'https://example.com/image.jpg', -- כתובת התמונה
  NULL,
  1
);
```

## פורמט של שאלה עם סרטון:

```sql
INSERT INTO questions (...) VALUES (
  1,
  'צפה בסרטון וענה: מה עשה הנהג בצורה לא נכונה?',
  'לא השתמש במראות',
  'נסע מהר מדי',
  'לא נתן אות פנייה',
  'לא בדק נקודה עיוורת',
  4,
  NULL,
  'https://www.youtube.com/watch?v=VIDEO_ID', -- קישור ליוטיוב
  1
);
```

## שימו לב:

- `topic_id` חייב להיות בין 1 ל-23
- `correct_answer` חייב להיות בין 1 ל-4
- `order_index` קובע את סדר השאלות בנושא
- אם יש תמונה או סרטון, הכנס את הקישור המלא
- אם אין תמונה או סרטון, השאר `NULL`

## לאחר הוספת השאלות:

האפליקציה תקרא אותן אוטומטית מבסיס הנתונים ותציג אותן בממשק!
