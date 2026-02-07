/*
  # Fix Question Videos Bucket Permissions

  1. Security Updates
    - Allow public INSERT access for video uploads
    - Allow public UPDATE access for video updates (upsert)
    - Allow public DELETE access for replacing videos
  
  2. Changes Made
    - Add policy for public INSERT operations
    - Add policy for public UPDATE operations
    - Add policy for public DELETE operations
    - This allows the VideoUploadManager to work without authentication
*/

-- Drop existing authenticated-only policies if they exist
DROP POLICY IF EXISTS "Authenticated users can upload videos" ON storage.objects;

-- Create public access policies for all operations
DO $$
BEGIN
  -- Allow anyone to upload videos
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies 
    WHERE schemaname = 'storage' 
    AND tablename = 'objects' 
    AND policyname = 'Anyone can upload videos'
  ) THEN
    CREATE POLICY "Anyone can upload videos"
    ON storage.objects FOR INSERT
    TO public
    WITH CHECK (bucket_id = 'question-videos');
  END IF;

  -- Allow anyone to update videos
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies 
    WHERE schemaname = 'storage' 
    AND tablename = 'objects' 
    AND policyname = 'Anyone can update videos'
  ) THEN
    CREATE POLICY "Anyone can update videos"
    ON storage.objects FOR UPDATE
    TO public
    USING (bucket_id = 'question-videos')
    WITH CHECK (bucket_id = 'question-videos');
  END IF;

  -- Allow anyone to delete videos (for replacing)
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies 
    WHERE schemaname = 'storage' 
    AND tablename = 'objects' 
    AND policyname = 'Anyone can delete videos'
  ) THEN
    CREATE POLICY "Anyone can delete videos"
    ON storage.objects FOR DELETE
    TO public
    USING (bucket_id = 'question-videos');
  END IF;
END $$;
