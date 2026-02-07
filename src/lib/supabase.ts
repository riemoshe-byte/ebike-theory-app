import { createClient } from '@supabase/supabase-js';

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

if (!supabaseUrl || !supabaseAnonKey) {
  console.error('Missing environment variables:', {
    url: supabaseUrl ? 'exists' : 'missing',
    key: supabaseAnonKey ? 'exists' : 'missing'
  });
  throw new Error('Missing Supabase environment variables. Please check your configuration.');
}

export const supabase = createClient(supabaseUrl, supabaseAnonKey);

export function getStorageUrl(path: string | null, bucket: 'question-images' | 'question-videos' | 'lesson-images' = 'question-images'): string | null {
  if (!path) return null;

  let url = path;

  if (!path.startsWith('http://') && !path.startsWith('https://')) {
    const cleanPath = path.startsWith('/') ? path.substring(1) : path;
    const { data: { publicUrl } } = supabase.storage
      .from(bucket)
      .getPublicUrl(cleanPath);
    url = publicUrl;
  }

  const urlWithoutQuery = url.split('?')[0];
  const timestamp = new Date().getTime();
  return `${urlWithoutQuery}?v=${timestamp}`;
}

export interface Topic {
  id: number;
  title: string;
  video_url: string | null;
  lesson_image_url: string | null;
  order_index: number;
  created_at: string;
}

export interface Question {
  id: string;
  topic_id: number;
  question_text: string;
  answer_1: string;
  answer_2: string;
  answer_3: string;
  answer_4: string;
  correct_answer: number;
  image_url: string | null;
  video_url: string | null;
  order_index: number;
  created_at: string;
}

export async function getTopics(): Promise<Topic[]> {
  const { data, error } = await supabase
    .from('topics')
    .select('*')
    .order('order_index');

  if (error) throw error;

  return (data || []).map(t => ({
    ...t,
    lesson_image_url: getStorageUrl(t.lesson_image_url, 'lesson-images'),
    video_url: t.video_url && !isYouTubeUrl(t.video_url) ? getStorageUrl(t.video_url, 'question-videos') : t.video_url
  }));
}

export async function getTopic(topicId: number): Promise<Topic | null> {
  const { data, error } = await supabase
    .from('topics')
    .select('*')
    .eq('id', topicId)
    .maybeSingle();

  if (error) throw error;

  if (!data) return null;

  return {
    ...data,
    lesson_image_url: getStorageUrl(data.lesson_image_url, 'lesson-images'),
    video_url: data.video_url && !isYouTubeUrl(data.video_url) ? getStorageUrl(data.video_url, 'question-videos') : data.video_url
  };
}

export async function getQuestionsByTopic(topicId: number): Promise<Question[]> {
  const { data, error } = await supabase
    .from('questions')
    .select('*')
    .eq('topic_id', topicId)
    .order('order_index');

  if (error) throw error;

  return (data || []).map(q => ({
    ...q,
    image_url: getStorageUrl(q.image_url, 'question-images'),
    video_url: q.video_url && !isYouTubeUrl(q.video_url) ? getStorageUrl(q.video_url, 'question-videos') : q.video_url
  }));
}

export async function getAllQuestions(): Promise<Question[]> {
  const { data, error } = await supabase
    .from('questions')
    .select('*')
    .order('topic_id', { ascending: true });

  if (error) throw error;

  return (data || []).map(q => ({
    ...q,
    image_url: getStorageUrl(q.image_url, 'question-images'),
    video_url: q.video_url && !isYouTubeUrl(q.video_url) ? getStorageUrl(q.video_url, 'question-videos') : q.video_url
  }));
}

export function isYouTubeUrl(url: string): boolean {
  if (!url) return false;
  return url.includes('youtube.com') || url.includes('youtu.be');
}

export function getYouTubeEmbedUrl(url: string): string {
  if (!url) return '';

  let videoId = '';

  if (url.includes('youtube.com/watch?v=')) {
    videoId = url.split('v=')[1]?.split('&')[0] || '';
  } else if (url.includes('youtu.be/')) {
    videoId = url.split('youtu.be/')[1]?.split('?')[0] || '';
  } else if (url.includes('youtube.com/embed/')) {
    videoId = url.split('embed/')[1]?.split('?')[0] || '';
  }

  if (!videoId) {
    console.error('Could not extract video ID from URL:', url);
    return '';
  }

 return `https://www.youtube.com/embed/${videoId}?playsinline=1&rel=0&modestbranding=1&enablejsapi=1&widgetid=1`;
}

export async function uploadQuestionImage(questionId: string, file: File): Promise<string> {
  const fileExt = file.name.split('.').pop();
  const fileName = `${questionId}_${Date.now()}.${fileExt}`;
  const filePath = `${fileName}`;

  const { error: uploadError } = await supabase.storage
    .from('question-images')
    .upload(filePath, file, {
      cacheControl: '3600',
      upsert: true
    });

  if (uploadError) throw uploadError;

  const { data: { publicUrl } } = supabase.storage
    .from('question-images')
    .getPublicUrl(filePath);

  const { error: updateError } = await supabase
    .from('questions')
    .update({ image_url: publicUrl })
    .eq('id', questionId);

  if (updateError) throw updateError;

  return publicUrl;
}

export async function uploadLessonImage(topicId: number, file: File): Promise<string> {
  const fileExt = file.name.split('.').pop();
  const fileName = `topic_${topicId}_${Date.now()}.${fileExt}`;
  const filePath = `${fileName}`;

  const { error: uploadError } = await supabase.storage
    .from('lesson-images')
    .upload(filePath, file, {
      cacheControl: '3600',
      upsert: true
    });

  if (uploadError) throw uploadError;

  const { data: { publicUrl } } = supabase.storage
    .from('lesson-images')
    .getPublicUrl(filePath);

  const { error: updateError } = await supabase
    .from('topics')
    .update({ lesson_image_url: publicUrl })
    .eq('id', topicId);

  if (updateError) throw updateError;

  return publicUrl;
}

export async function uploadExamLessonImage(file: File): Promise<string> {
  const fileExt = file.name.split('.').pop();
  const fileName = `exam_lesson_${Date.now()}.${fileExt}`;
  const filePath = `${fileName}`;

  const { error: uploadError } = await supabase.storage
    .from('lesson-images')
    .upload(filePath, file, {
      cacheControl: '3600',
      upsert: true
    });

  if (uploadError) throw uploadError;

  const { data: { publicUrl } } = supabase.storage
    .from('lesson-images')
    .getPublicUrl(filePath);

  return publicUrl;
}

export async function uploadTopicVideo(topicId: number, file: File): Promise<string> {
  const fileExt = file.name.split('.').pop();
  const fileName = `topic_${topicId}_video.${fileExt}`;
  const filePath = `${fileName}`;

  const { error: uploadError } = await supabase.storage
    .from('question-videos')
    .upload(filePath, file, {
      cacheControl: '3600',
      upsert: true
    });

  if (uploadError) throw uploadError;

  const { data: { publicUrl } } = supabase.storage
    .from('question-videos')
    .getPublicUrl(filePath);

  const { error: updateError } = await supabase
    .from('topics')
    .update({ video_url: publicUrl })
    .eq('id', topicId);

  if (updateError) throw updateError;

  return publicUrl;
}

export async function uploadExamVideo(file: File): Promise<string> {
  const fileExt = file.name.split('.').pop();
  const fileName = `exam_video.${fileExt}`;
  const filePath = `${fileName}`;

  const { error: uploadError } = await supabase.storage
    .from('question-videos')
    .upload(filePath, file, {
      cacheControl: '3600',
      upsert: true
    });

  if (uploadError) throw uploadError;

  const { data: { publicUrl } } = supabase.storage
    .from('question-videos')
    .getPublicUrl(filePath);

  return publicUrl;
}

export async function getExamVideoUrl(): Promise<string | null> {
  const { data: { publicUrl } } = supabase.storage
    .from('question-videos')
    .getPublicUrl('exam_video.mp4');

  const { data, error } = await supabase.storage
    .from('question-videos')
    .list('', {
      limit: 100,
      search: 'exam_video'
    });

  if (error || !data || data.length === 0) {
    return null;
  }

  return publicUrl;
}
