/*
  # Fix Lesson Images Storage Permissions

  1. Storage Policies
    - Allow public read access to lesson-images bucket
    - Allow public insert access to lesson-images bucket (for uploading)
    - Allow public update access to lesson-images bucket (for upsert)

  This ensures anyone can upload and view lesson images without authentication issues.
*/

-- Drop existing policies if any
DROP POLICY IF EXISTS "Public read access for lesson images" ON storage.objects;
DROP POLICY IF EXISTS "Public insert access for lesson images" ON storage.objects;
DROP POLICY IF EXISTS "Public update access for lesson images" ON storage.objects;

-- Allow public read access
CREATE POLICY "Public read access for lesson images"
ON storage.objects FOR SELECT
TO public
USING (bucket_id = 'lesson-images');

-- Allow public insert access
CREATE POLICY "Public insert access for lesson images"
ON storage.objects FOR INSERT
TO public
WITH CHECK (bucket_id = 'lesson-images');

-- Allow public update access (for upsert)
CREATE POLICY "Public update access for lesson images"
ON storage.objects FOR UPDATE
TO public
USING (bucket_id = 'lesson-images')
WITH CHECK (bucket_id = 'lesson-images');