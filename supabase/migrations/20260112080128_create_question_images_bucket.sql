/*
  # Create storage bucket for question images

  1. Storage
    - Creates `question-images` bucket for storing question images
    - Sets bucket to public (images can be accessed without auth)
    - Adds policy to allow anyone to read images
    - Adds policy to allow anyone to upload images (can be restricted later if needed)
  
  2. Security
    - Public read access for all images
    - Upload access enabled (you can restrict this later based on your needs)
*/

INSERT INTO storage.buckets (id, name, public)
VALUES ('question-images', 'question-images', true)
ON CONFLICT (id) DO NOTHING;

CREATE POLICY "Anyone can view question images"
ON storage.objects FOR SELECT
TO public
USING (bucket_id = 'question-images');

CREATE POLICY "Anyone can upload question images"
ON storage.objects FOR INSERT
TO public
WITH CHECK (bucket_id = 'question-images');

CREATE POLICY "Anyone can update question images"
ON storage.objects FOR UPDATE
TO public
USING (bucket_id = 'question-images');
