/*
  # הוספת הרשאות עדכון לטבלת topics
  
  1. שינויים
    - הוספת policy שמאפשר לכולם לעדכן את הטבלה topics
    - זה מאפשר העלאת תמונות שיעור והצגתן לכל המשתמשים
  
  2. אבטחה
    - Policy מאפשר UPDATE לכל המשתמשים (anon + authenticated)
    - זה מתאים למערכת חינוכית פתוחה
*/

DO $$ 
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies 
    WHERE tablename = 'topics' 
    AND policyname = 'Anyone can update topics'
  ) THEN
    CREATE POLICY "Anyone can update topics"
      ON topics
      FOR UPDATE
      TO anon, authenticated
      USING (true)
      WITH CHECK (true);
  END IF;
END $$;
