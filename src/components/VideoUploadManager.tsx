import { useState, useEffect } from 'react';
import { ArrowRight, Upload, Check, Video, Image, Loader2 } from 'lucide-react';
import { supabase, getQuestionsByTopic, Question } from '../lib/supabase';

interface Topic {
  id: number;
  title: string;
  video_url: string | null;
}

interface VideoUploadManagerProps {
  onBack: () => void;
}

type UploadMode = 'questions' | 'topics';

export default function VideoUploadManager({ onBack }: VideoUploadManagerProps) {
  const [mode, setMode] = useState<UploadMode>('questions');
  const [topicId, setTopicId] = useState(1);
  const [questions, setQuestions] = useState<Question[]>([]);
  const [topics, setTopics] = useState<Topic[]>([]);
  const [examVideoUrl, setExamVideoUrl] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);
  const [uploadingId, setUploadingId] = useState<string | null>(null);

  useEffect(() => {
    if (mode === 'questions') {
      loadQuestions();
    } else {
      loadTopics();
    }
  }, [topicId, mode]);

  async function loadQuestions() {
    setLoading(true);
    try {
      const data = await getQuestionsByTopic(topicId);
      setQuestions(data);
    } catch (error) {
      console.error('Error loading questions:', error);
    } finally {
      setLoading(false);
    }
  }

  async function loadTopics() {
    setLoading(true);
    try {
      const { data, error } = await supabase
        .from('topics')
        .select('id, title, video_url')
        .order('order_index');

      if (error) throw error;
      setTopics(data || []);

      const { data: { publicUrl } } = supabase.storage
        .from('question-videos')
        .getPublicUrl('exam_video.mp4');

      const { data: files } = await supabase.storage
        .from('question-videos')
        .list('', {
          limit: 100,
          search: 'exam_video'
        });

      if (files && files.length > 0) {
        setExamVideoUrl(publicUrl);
      } else {
        setExamVideoUrl(null);
      }
    } catch (error) {
      console.error('Error loading topics:', error);
    } finally {
      setLoading(false);
    }
  }

  async function handleVideoUpload(questionId: string, file: File, orderIndex: number) {
    const maxSizeMB = 50;
    const maxSizeBytes = maxSizeMB * 1024 * 1024;

    if (file.size > maxSizeBytes) {
      const fileSizeMB = (file.size / (1024 * 1024)).toFixed(2);
      alert(
        `🚫 הקובץ גדול מדי!\n\n` +
        `גודל הקובץ: ${fileSizeMB} MB\n` +
        `גודל מקסימלי: ${maxSizeMB} MB\n\n` +
        `💡 טיפ: דחוס את הסרטון באמצעות:\n` +
        `• VLC Media Player (File > Convert)\n` +
        `• HandBrake (תוכנה חינמית)\n` +
        `• אתרים מקוונים כמו cloudconvert.com\n\n` +
        `או הקטן את הרזולוציה ל-720p או פחות`
      );
      return;
    }

    setUploadingId(questionId);
    try {
      console.log('Starting video upload...', { file: file.name, size: file.size, type: file.type });

      const fileExt = file.name.split('.').pop();
      const fileName = `topic${topicId}_q${orderIndex}.${fileExt}`;
      const filePath = `${fileName}`;

      console.log('Uploading to:', filePath);

      const { data: uploadData, error: uploadError } = await supabase.storage
        .from('question-videos')
        .upload(filePath, file, { upsert: true });

      if (uploadError) {
        console.error('Upload error:', uploadError);
        throw new Error(`שגיאת העלאה: ${uploadError.message}`);
      }

      console.log('Upload successful:', uploadData);

      const { data: { publicUrl } } = supabase.storage
        .from('question-videos')
        .getPublicUrl(filePath);

      console.log('Public URL:', publicUrl);

      const { error: updateError } = await supabase
        .from('questions')
        .update({ video_url: publicUrl })
        .eq('id', questionId);

      if (updateError) {
        console.error('Update error:', updateError);
        throw new Error(`שגיאת עדכון: ${updateError.message}`);
      }

      console.log('Database updated successfully');
      alert('הסרטון הועלה בהצלחה!');
      await loadQuestions();
    } catch (error) {
      console.error('Error uploading video:', error);
      const errorMessage = error instanceof Error ? error.message : 'שגיאה לא ידועה';
      alert(`שגיאה בהעלאת הסרטון:\n${errorMessage}`);
    } finally {
      setUploadingId(null);
    }
  }

  async function handleImageUpload(questionId: string, file: File, orderIndex: number) {
    setUploadingId(questionId);
    try {
      console.log('Starting image upload...', { file: file.name, size: file.size, type: file.type });

      const fileExt = file.name.split('.').pop();
      const fileName = `topic${topicId}_q${orderIndex}.${fileExt}`;
      const filePath = `${fileName}`;

      console.log('Uploading to:', filePath);

      const { data: uploadData, error: uploadError } = await supabase.storage
        .from('question-images')
        .upload(filePath, file, { upsert: true });

      if (uploadError) {
        console.error('Upload error:', uploadError);
        throw new Error(`שגיאת העלאה: ${uploadError.message}`);
      }

      console.log('Upload successful:', uploadData);

      const { data: { publicUrl } } = supabase.storage
        .from('question-images')
        .getPublicUrl(filePath);

      console.log('Public URL:', publicUrl);

      const { error: updateError } = await supabase
        .from('questions')
        .update({ image_url: publicUrl })
        .eq('id', questionId);

      if (updateError) {
        console.error('Update error:', updateError);
        throw new Error(`שגיאת עדכון: ${updateError.message}`);
      }

      console.log('Database updated successfully');
      alert('התמונה הועלתה בהצלחה!');
      await loadQuestions();
    } catch (error) {
      console.error('Error uploading image:', error);
      const errorMessage = error instanceof Error ? error.message : 'שגיאה לא ידועה';
      alert(`שגיאה בהעלאת התמונה:\n${errorMessage}`);
    } finally {
      setUploadingId(null);
    }
  }

  async function handleTopicVideoUpload(topicId: number, file: File) {
    const maxSizeMB = 50;
    const maxSizeBytes = maxSizeMB * 1024 * 1024;

    if (file.size > maxSizeBytes) {
      const fileSizeMB = (file.size / (1024 * 1024)).toFixed(2);
      alert(
        `🚫 הקובץ גדול מדי!\n\n` +
        `גודל הקובץ: ${fileSizeMB} MB\n` +
        `גודל מקסימלי: ${maxSizeMB} MB\n\n` +
        `💡 טיפ: דחוס את הסרטון באמצעות:\n` +
        `• VLC Media Player (File > Convert)\n` +
        `• HandBrake (תוכנה חינמית)\n` +
        `• אתרים מקוונים כמו cloudconvert.com\n\n` +
        `או הקטן את הרזולוציה ל-720p או פחות`
      );
      return;
    }

    setUploadingId(topicId.toString());
    try {
      const fileExt = file.name.split('.').pop();
      const fileName = `topic_${topicId}_video.${fileExt}`;
      const filePath = `${fileName}`;

      const { error: uploadError } = await supabase.storage
        .from('question-videos')
        .upload(filePath, file, { upsert: true });

      if (uploadError) {
        throw new Error(`שגיאת העלאה: ${uploadError.message}`);
      }

      const { data: { publicUrl } } = supabase.storage
        .from('question-videos')
        .getPublicUrl(filePath);

      const { error: updateError } = await supabase
        .from('topics')
        .update({ video_url: publicUrl })
        .eq('id', topicId);

      if (updateError) {
        throw new Error(`שגיאת עדכון: ${updateError.message}`);
      }

      alert('הסרטון הועלה בהצלחה!');
      await loadTopics();
    } catch (error) {
      console.error('Error uploading video:', error);
      const errorMessage = error instanceof Error ? error.message : 'שגיאה לא ידועה';
      alert(`שגיאה בהעלאת הסרטון:\n${errorMessage}`);
    } finally {
      setUploadingId(null);
    }
  }

  async function handleExamVideoUpload(file: File) {
    const maxSizeMB = 50;
    const maxSizeBytes = maxSizeMB * 1024 * 1024;

    if (file.size > maxSizeBytes) {
      const fileSizeMB = (file.size / (1024 * 1024)).toFixed(2);
      alert(
        `🚫 הקובץ גדול מדי!\n\n` +
        `גודל הקובץ: ${fileSizeMB} MB\n` +
        `גודל מקסימלי: ${maxSizeMB} MB\n\n` +
        `💡 טיפ: דחוס את הסרטון באמצעות:\n` +
        `• VLC Media Player (File > Convert)\n` +
        `• HandBrake (תוכנה חינמית)\n` +
        `• אתרים מקוונים כמו cloudconvert.com\n\n` +
        `או הקטן את הרזולוציה ל-720p או פחות`
      );
      return;
    }

    setUploadingId('exam');
    try {
      const fileExt = file.name.split('.').pop();
      const fileName = `exam_video.${fileExt}`;
      const filePath = `${fileName}`;

      const { error: uploadError } = await supabase.storage
        .from('question-videos')
        .upload(filePath, file, { upsert: true });

      if (uploadError) {
        throw new Error(`שגיאת העלאה: ${uploadError.message}`);
      }

      const { data: { publicUrl } } = supabase.storage
        .from('question-videos')
        .getPublicUrl(filePath);

      const timestamp = new Date().getTime();
      const videoUrlWithCache = `${publicUrl}?v=${timestamp}`;

      setExamVideoUrl(videoUrlWithCache);
      alert('הסרטון הועלה בהצלחה!');
    } catch (error) {
      console.error('Error uploading video:', error);
      const errorMessage = error instanceof Error ? error.message : 'שגיאה לא ידועה';
      alert(`שגיאה בהעלאת הסרטון:\n${errorMessage}`);
    } finally {
      setUploadingId(null);
    }
  }

  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 via-white to-green-50" dir="rtl">
      <div className="max-w-4xl mx-auto p-6">
        <div className="bg-white rounded-2xl shadow-xl p-8">
          <div className="flex items-center justify-between mb-8">
            <button
              onClick={onBack}
              className="flex items-center gap-2 text-gray-600 hover:text-gray-900 transition-colors"
            >
              <ArrowRight className="w-5 h-5" />
              <span>חזרה</span>
            </button>
            <h1 className="text-3xl font-bold text-gray-900">העלאת מדיה</h1>
          </div>

          <div className="mb-6 bg-amber-50 border-2 border-amber-200 rounded-xl p-4">
            <div className="flex items-start gap-3">
              <div className="text-2xl">⚠️</div>
              <div className="flex-1">
                <h3 className="font-bold text-amber-900 mb-1">הגבלת גודל קבצים</h3>
                <p className="text-sm text-amber-800">
                  גודל מקסימלי לסרטון: <strong>50 MB</strong>
                </p>
                <p className="text-xs text-amber-700 mt-2">
                  💡 אם הסרטון גדול מדי, דחוס אותו באמצעות VLC או HandBrake
                </p>
              </div>
            </div>
          </div>

          <div className="mb-6 flex gap-4">
            <button
              onClick={() => setMode('questions')}
              className={`flex-1 px-6 py-3 rounded-xl font-semibold transition-colors ${
                mode === 'questions'
                  ? 'bg-blue-600 text-white'
                  : 'bg-gray-200 text-gray-700 hover:bg-gray-300'
              }`}
            >
              שאלות
            </button>
            <button
              onClick={() => setMode('topics')}
              className={`flex-1 px-6 py-3 rounded-xl font-semibold transition-colors ${
                mode === 'topics'
                  ? 'bg-green-600 text-white'
                  : 'bg-gray-200 text-gray-700 hover:bg-gray-300'
              }`}
            >
              נושאים
            </button>
          </div>

          {mode === 'questions' && (
            <div className="mb-6">
              <label className="block text-sm font-medium text-gray-700 mb-2">
                בחר נושא:
              </label>
              <select
                value={topicId}
                onChange={(e) => setTopicId(Number(e.target.value))}
                className="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:border-blue-500 focus:outline-none transition-colors"
              >
                {Array.from({ length: 23 }, (_, i) => i + 1).map((num) => (
                  <option key={num} value={num}>
                    נושא {num}
                  </option>
                ))}
              </select>
            </div>
          )}

          {loading ? (
            <div className="flex items-center justify-center py-12">
              <Loader2 className="w-8 h-8 animate-spin text-blue-500" />
            </div>
          ) : mode === 'questions' ? (
            <div className="space-y-4">
              {questions.map((question, index) => (
                <div
                  key={question.id}
                  className="border-2 border-gray-200 rounded-xl p-4 hover:border-blue-300 transition-colors"
                >
                  <div className="flex items-start gap-4">
                    <div className="flex-shrink-0 w-12 h-12 bg-blue-100 rounded-full flex items-center justify-center font-bold text-blue-600">
                      {index + 1}
                    </div>

                    <div className="flex-1">
                      <p className="text-gray-900 mb-3 leading-relaxed">
                        {question.question_text}
                      </p>

                      <div className="space-y-3">
                        <div className="flex items-center gap-3 flex-wrap">
                          {question.video_url ? (
                            <div className="flex items-center gap-2 text-green-600">
                              <Check className="w-5 h-5" />
                              <span className="text-sm font-medium">סרטון קיים</span>
                            </div>
                          ) : (
                            <div className="flex items-center gap-2 text-gray-400">
                              <Video className="w-5 h-5" />
                              <span className="text-sm">אין סרטון</span>
                            </div>
                          )}

                          {question.image_url ? (
                            <div className="flex items-center gap-2 text-green-600">
                              <Check className="w-5 h-5" />
                              <span className="text-sm font-medium">תמונה קיימת</span>
                            </div>
                          ) : (
                            <div className="flex items-center gap-2 text-gray-400">
                              <Image className="w-5 h-5" />
                              <span className="text-sm">אין תמונה</span>
                            </div>
                          )}
                        </div>

                        <div className="flex items-center gap-3 flex-wrap">
                          <label className="cursor-pointer">
                            <input
                              type="file"
                              accept="video/*"
                              className="hidden"
                              disabled={uploadingId === question.id}
                              onChange={(e) => {
                                const file = e.target.files?.[0];
                                if (file) {
                                  handleVideoUpload(question.id, file, question.order_index);
                                }
                              }}
                            />
                            <div className="flex items-center gap-2 px-4 py-2 bg-blue-500 text-white rounded-lg hover:bg-blue-600 transition-colors">
                              {uploadingId === question.id ? (
                                <>
                                  <Loader2 className="w-4 h-4 animate-spin" />
                                  <span className="text-sm">מעלה...</span>
                                </>
                              ) : (
                                <>
                                  <Video className="w-4 h-4" />
                                  <span className="text-sm">
                                    {question.video_url ? 'החלף סרטון' : 'העלה סרטון'}
                                  </span>
                                </>
                              )}
                            </div>
                          </label>

                          <label className="cursor-pointer">
                            <input
                              type="file"
                              accept="image/*"
                              className="hidden"
                              disabled={uploadingId === question.id}
                              onChange={(e) => {
                                const file = e.target.files?.[0];
                                if (file) {
                                  handleImageUpload(question.id, file, question.order_index);
                                }
                              }}
                            />
                            <div className="flex items-center gap-2 px-4 py-2 bg-green-500 text-white rounded-lg hover:bg-green-600 transition-colors">
                              {uploadingId === question.id ? (
                                <>
                                  <Loader2 className="w-4 h-4 animate-spin" />
                                  <span className="text-sm">מעלה...</span>
                                </>
                              ) : (
                                <>
                                  <Image className="w-4 h-4" />
                                  <span className="text-sm">
                                    {question.image_url ? 'החלף תמונה' : 'העלה תמונה'}
                                  </span>
                                </>
                              )}
                            </div>
                          </label>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              ))}
            </div>
          ) : (
            <div className="space-y-4">
              <div className="border-2 border-orange-200 rounded-xl p-4 bg-orange-50">
                <div className="flex items-start gap-4">
                  <div className="flex-shrink-0 w-12 h-12 bg-orange-500 rounded-full flex items-center justify-center font-bold text-white">
                    B
                  </div>
                  <div className="flex-1">
                    <p className="text-gray-900 mb-3 leading-relaxed font-bold">
                      בחינת תאוריה לתרגול - שיעור לקראת הבחינה
                    </p>
                    <div className="flex items-center gap-3 flex-wrap mb-3">
                      {examVideoUrl ? (
                        <div className="flex items-center gap-2 text-green-600">
                          <Check className="w-5 h-5" />
                          <span className="text-sm font-medium">סרטון קיים</span>
                        </div>
                      ) : (
                        <div className="flex items-center gap-2 text-gray-400">
                          <Video className="w-5 h-5" />
                          <span className="text-sm">אין סרטון</span>
                        </div>
                      )}
                    </div>
                    <label className="cursor-pointer">
                      <input
                        type="file"
                        accept="video/*"
                        className="hidden"
                        disabled={uploadingId === 'exam'}
                        onChange={(e) => {
                          const file = e.target.files?.[0];
                          if (file) {
                            handleExamVideoUpload(file);
                          }
                        }}
                      />
                      <div className="flex items-center gap-2 px-4 py-2 bg-orange-500 text-white rounded-lg hover:bg-orange-600 transition-colors inline-flex">
                        {uploadingId === 'exam' ? (
                          <>
                            <Loader2 className="w-4 h-4 animate-spin" />
                            <span className="text-sm">מעלה...</span>
                          </>
                        ) : (
                          <>
                            <Video className="w-4 h-4" />
                            <span className="text-sm">
                              {examVideoUrl ? 'החלף סרטון' : 'העלה סרטון'}
                            </span>
                          </>
                        )}
                      </div>
                    </label>
                  </div>
                </div>
              </div>

              {topics.map((topic) => (
                <div
                  key={topic.id}
                  className="border-2 border-gray-200 rounded-xl p-4 hover:border-green-300 transition-colors"
                >
                  <div className="flex items-start gap-4">
                    <div className="flex-shrink-0 w-12 h-12 bg-green-100 rounded-full flex items-center justify-center font-bold text-green-600">
                      {topic.id}
                    </div>
                    <div className="flex-1">
                      <p className="text-gray-900 mb-3 leading-relaxed font-bold">
                        {topic.title}
                      </p>
                      <div className="flex items-center gap-3 flex-wrap mb-3">
                        {topic.video_url ? (
                          <div className="flex items-center gap-2 text-green-600">
                            <Check className="w-5 h-5" />
                            <span className="text-sm font-medium">סרטון קיים</span>
                          </div>
                        ) : (
                          <div className="flex items-center gap-2 text-gray-400">
                            <Video className="w-5 h-5" />
                            <span className="text-sm">אין סרטון</span>
                          </div>
                        )}
                      </div>
                      <label className="cursor-pointer">
                        <input
                          type="file"
                          accept="video/*"
                          className="hidden"
                          disabled={uploadingId === topic.id.toString()}
                          onChange={(e) => {
                            const file = e.target.files?.[0];
                            if (file) {
                              handleTopicVideoUpload(topic.id, file);
                            }
                          }}
                        />
                        <div className="flex items-center gap-2 px-4 py-2 bg-green-500 text-white rounded-lg hover:bg-green-600 transition-colors inline-flex">
                          {uploadingId === topic.id.toString() ? (
                            <>
                              <Loader2 className="w-4 h-4 animate-spin" />
                              <span className="text-sm">מעלה...</span>
                            </>
                          ) : (
                            <>
                              <Video className="w-4 h-4" />
                              <span className="text-sm">
                                {topic.video_url ? 'החלף סרטון' : 'העלה סרטון'}
                              </span>
                            </>
                          )}
                        </div>
                      </label>
                    </div>
                  </div>
                </div>
              ))}
            </div>
          )}
        </div>
      </div>
    </div>
  );
}
