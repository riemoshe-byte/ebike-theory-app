/*
  # Fix Topic 15 Question 23 - Clear invalid image URL

  1. Changes
    - Remove the invalid local file path from image_url
    - Set it to null so user can re-upload properly through the admin interface
    
  2. Details
    - Question 23 in Topic 15 (order_index 22)
    - Current URL is a local path instead of Supabase storage URL
*/

UPDATE questions
SET image_url = NULL
WHERE topic_id = 15 
  AND order_index = 22;
