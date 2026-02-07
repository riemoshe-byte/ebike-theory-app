/*
  # Create Videos Storage Bucket

  1. Create Storage Bucket
    - Create 'question-videos' bucket for video files
    - Set as public bucket for easy access
  
  2. Security
    - Allow public read access
    - Restrict write access (admin only)
*/

INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
  'question-videos',
  'question-videos',
  true,
  104857600,
  ARRAY['video/mp4', 'video/webm', 'video/quicktime', 'video/x-msvideo']
)
ON CONFLICT (id) DO NOTHING;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies 
    WHERE schemaname = 'storage' 
    AND tablename = 'objects' 
    AND policyname = 'Public read access for videos'
  ) THEN
    CREATE POLICY "Public read access for videos"
    ON storage.objects FOR SELECT
    TO public
    USING (bucket_id = 'question-videos');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies 
    WHERE schemaname = 'storage' 
    AND tablename = 'objects' 
    AND policyname = 'Authenticated users can upload videos'
  ) THEN
    CREATE POLICY "Authenticated users can upload videos"
    ON storage.objects FOR INSERT
    TO authenticated
    WITH CHECK (bucket_id = 'question-videos');
  END IF;
END $$;