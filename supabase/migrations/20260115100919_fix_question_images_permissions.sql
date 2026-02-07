/*
  # Fix Question Images Bucket Permissions

  1. Security Updates
    - Allow public INSERT access for image uploads
    - Allow public UPDATE access for image updates (upsert)
    - Allow public DELETE access for replacing images
  
  2. Changes Made
    - Add policy for public INSERT operations
    - Add policy for public UPDATE operations
    - Add policy for public DELETE operations
    - This allows the VideoUploadManager to work without authentication
*/

-- Drop existing authenticated-only policies if they exist
DROP POLICY IF EXISTS "Authenticated users can upload images" ON storage.objects;

-- Create public access policies for all operations
DO $$
BEGIN
  -- Allow anyone to upload images
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies 
    WHERE schemaname = 'storage' 
    AND tablename = 'objects' 
    AND policyname = 'Anyone can upload images'
  ) THEN
    CREATE POLICY "Anyone can upload images"
    ON storage.objects FOR INSERT
    TO public
    WITH CHECK (bucket_id = 'question-images');
  END IF;

  -- Allow anyone to update images
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies 
    WHERE schemaname = 'storage' 
    AND tablename = 'objects' 
    AND policyname = 'Anyone can update images'
  ) THEN
    CREATE POLICY "Anyone can update images"
    ON storage.objects FOR UPDATE
    TO public
    USING (bucket_id = 'question-images')
    WITH CHECK (bucket_id = 'question-images');
  END IF;

  -- Allow anyone to delete images (for replacing)
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies 
    WHERE schemaname = 'storage' 
    AND tablename = 'objects' 
    AND policyname = 'Anyone can delete images'
  ) THEN
    CREATE POLICY "Anyone can delete images"
    ON storage.objects FOR DELETE
    TO public
    USING (bucket_id = 'question-images');
  END IF;
END $$;
