/*
  # Add Lesson Images Support

  1. Changes
    - Add `lesson_image_url` column to topics table for storing uploaded lesson images
    - Create storage bucket for lesson images with public access
    - Add RLS policies for storage bucket

  2. Security
    - Storage bucket is public for reading (so images can be displayed in the app)
    - Only authenticated users can upload (admin access)
*/

-- Add lesson_image_url column to topics table
ALTER TABLE topics 
ADD COLUMN IF NOT EXISTS lesson_image_url TEXT;

-- Create storage bucket for lesson images
INSERT INTO storage.buckets (id, name, public)
VALUES ('lesson-images', 'lesson-images', true)
ON CONFLICT (id) DO NOTHING;

-- Drop existing policies if they exist
DO $$
BEGIN
  DROP POLICY IF EXISTS "Public can view lesson images" ON storage.objects;
  DROP POLICY IF EXISTS "Authenticated users can upload lesson images" ON storage.objects;
  DROP POLICY IF EXISTS "Authenticated users can update lesson images" ON storage.objects;
  DROP POLICY IF EXISTS "Authenticated users can delete lesson images" ON storage.objects;
END $$;

-- Allow public access to view images
CREATE POLICY "Public can view lesson images"
ON storage.objects
FOR SELECT
TO public
USING (bucket_id = 'lesson-images');

-- Allow authenticated users to upload images (for admin)
CREATE POLICY "Authenticated users can upload lesson images"
ON storage.objects
FOR INSERT
TO authenticated
WITH CHECK (bucket_id = 'lesson-images');

-- Allow authenticated users to update images
CREATE POLICY "Authenticated users can update lesson images"
ON storage.objects
FOR UPDATE
TO authenticated
USING (bucket_id = 'lesson-images');

-- Allow authenticated users to delete images
CREATE POLICY "Authenticated users can delete lesson images"
ON storage.objects
FOR DELETE
TO authenticated
USING (bucket_id = 'lesson-images');