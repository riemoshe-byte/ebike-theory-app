import { useEffect, useState, useRef } from 'react';
import { ArrowRight, Check, X, Home, Loader2 } from 'lucide-react';
import { getQuestionsByTopic, Question, getTopic, uploadLessonImage, supabase } from '../lib/supabase';
import { UserAnswer } from '../types';
import { adMobService } from '../lib/admob';
import { VideoPlayer } from './VideoPlayer';
import Footer from './Footer';
import { ensureAuthenticated, getCurrentUserId } from '../lib/auth';

interface TopicPracticeProps {
  topicId: number;
  topicTitle: string;
  videoUrl: string | null;
  lessonImageUrl: string | null;
  onBack: () => void;
  onBackToHome: () => void;
}

export default function TopicPractice({ topicId, topicTitle, videoUrl, lessonImageUrl, onBack, onBackToHome }: TopicPracticeProps) {
  const [questions, setQuestions] = useState<Question[]>([]);
  const [currentQuestionIndex, setCurrentQuestionIndex] = useState(-1);
  const [userAnswers, setUserAnswers] = useState<Map<string, UserAnswer>>(new Map());
  const [loading, setLoading] = useState(true);
  const [showLesson, setShowLesson] = useState(false);
  const [uploadedImageUrl, setUploadedImageUrl] = useState<string | null>(lessonImageUrl);
  const [uploadedVideoUrl, setUploadedVideoUrl] = useState<string | null>(videoUrl);
  const [lessonLoading, setLessonLoading] = useState(true);
  const [isUploading, setIsUploading] = useState(false);
  const [imageLoaded, setImageLoaded] = useState(false);
  const fileInputRef = useRef<HTMLInputElement>(null);

  const lessonPdfMap: Record<number, string> = {
    1: '/נושא_1.pdf',
    2: '/נושא_2.pdf',
    3: '/נושא_3.pdf',
    4: '/נושא_4.pdf',
    5: '/נושא_5.pdf',
    6: '/נושא_6.pdf',
    7: '/נושא_7.pdf',
    8: '/נושא_8.pdf',
    9: '/נושא_9.pdf',
    10: '/נושא_10.pdf',
    11: '/נושא_11.pdf',
    12: '/נושא_12.pdf',
    13: '/נושא_13.pdf',
    14: '/נושא_14.pdf',
    15: '/נושא_15.pdf',
    16: '/נושא_16.pdf',
    17: '/נושא_17.pdf',
    18: '/נושא_18.pdf',
    19: '/נושא_19.pdf',
    20: '/נושא_20.pdf',
    21: '/נושא_21.pdf',
    22: '/נושא_22.pdf',
  };

  const hasLesson = topicId in lessonPdfMap && topicId !== 23;

  useEffect(() => {
    loadQuestions();
    loadLessonImage();
  }, [topicId]);

  // Preload main topic video for specific topics
  useEffect(() => {
    if (uploadedVideoUrl && [15, 16, 17, 18, 20, 23].includes(topicId)) {
      if (!uploadedVideoUrl.includes('youtube.com') && !uploadedVideoUrl.includes('youtu.be')) {
        const link = document.createElement('link');
        link.rel = 'preload';
        link.as = 'video';
        link.href = uploadedVideoUrl;
        link.setAttribute('fetchpriority', 'high');
        document.head.appendChild(link);

        return () => {
          link.remove();
        };
      }
    }
  }, [uploadedVideoUrl, topicId]);

  // Preload ALL images and videos for the ENTIRE topic immediately
  useEffect(() => {
    if (questions.length > 0) {
      // Preload ALL media files in the topic (no limits)
      // This ensures everything is cached before user needs it, especially important offline
      const mediaFiles: Array<{url: string, type: 'image' | 'video'}> = [];

      questions.forEach((question) => {
        if (question.image_url) {
          mediaFiles.push({ url: question.image_url, type: 'image' });
        }
        if (question.video_url && !question.video_url.includes('youtube.com') && !question.video_url.includes('youtu.be')) {
          mediaFiles.push({ url: question.video_url, type: 'video' });
        }
      });

      // Preload all media files with high priority
      mediaFiles.forEach((media, index) => {
        // Use setTimeout to stagger requests slightly to avoid overwhelming the browser
        setTimeout(() => {
          const link = document.createElement('link');
          link.rel = 'preload';
          link.as = media.type;
          link.href = media.url;
          link.setAttribute('fetchpriority', 'high');
          document.head.appendChild(link);

          if (media.type === 'image') {
            const img = new Image();
            img.fetchPriority = 'high';
            img.src = media.url;
          } else if (media.type === 'video') {
            const video = document.createElement('video');
            video.preload = 'auto';
            video.src = media.url;
          }
        }, index * 50); // Stagger by 50ms each
      });

      // Cleanup function to remove preload links when component unmounts
      return () => {
        const preloadLinks = document.head.querySelectorAll('link[rel="preload"]');
        preloadLinks.forEach(link => link.remove());
      };
    }
  }, [questions, topicId]);

  // Preload next questions dynamically as user progresses
  useEffect(() => {
    if (currentQuestionIndex >= 0 && questions.length > 0) {
      // Preload next 3 questions for smooth navigation
      for (let i = 1; i <= 3; i++) {
        const nextIndex = currentQuestionIndex + i;
        if (nextIndex < questions.length) {
          const nextQuestion = questions[nextIndex];

          // Preload image with high priority
          if (nextQuestion?.image_url) {
            const img = new Image();
            img.fetchPriority = 'high';
            img.src = nextQuestion.image_url;
          }

          // Preload video (only for non-YouTube videos)
          if (nextQuestion?.video_url && !nextQuestion.video_url.includes('youtube.com') && !nextQuestion.video_url.includes('youtu.be')) {
            const video = document.createElement('video');
            video.preload = 'auto';
            video.src = nextQuestion.video_url;
          }
        }
      }
    }
  }, [currentQuestionIndex, questions]);

  // Handle current question image loading state
  useEffect(() => {
    if (currentQuestionIndex >= 0 && questions.length > 0) {
      const currentQuestion = questions[currentQuestionIndex];

      if (currentQuestion?.image_url) {
        setImageLoaded(false);
        const img = new Image();
        img.onload = () => setImageLoaded(true);
        img.onerror = () => setImageLoaded(true);
        img.src = currentQuestion.image_url;
      } else {
        setImageLoaded(true);
      }
    }
  }, [currentQuestionIndex, questions]);

  async function loadQuestions() {
    try {
      const data = await getQuestionsByTopic(topicId);
      setQuestions(data);
    } catch (error) {
      console.error('Error loading questions:', error);
    } finally {
      setLoading(false);
    }
  }

  async function loadLessonImage() {
    try {
      const topic = await getTopic(topicId);
      if (topic && topic.lesson_image_url) {
        setUploadedImageUrl(topic.lesson_image_url);
      } else if (topicId in lessonPdfMap) {
        setUploadedImageUrl(lessonPdfMap[topicId]);
      }
    } catch (error) {
      console.error('Error loading lesson image:', error);
    } finally {
      setLessonLoading(false);
    }
  }

  async function handleAnswer(questionId: string, selectedAnswer: number, correctAnswer: number) {
    const isCorrect = selectedAnswer === correctAnswer;

    setUserAnswers(prev => {
      const newMap = new Map(prev);
      newMap.set(questionId, {
        questionId,
        selectedAnswer,
        isCorrect
      });
      return newMap;
    });

    try {
      await ensureAuthenticated();
      const userId = await getCurrentUserId();

      if (!userId) {
        console.error('No user ID available');
        return;
      }

      await supabase
        .from('user_answers')
        .insert({
          user_id: userId,
          question_id: questionId,
          topic_id: topicId,
          selected_answer: selectedAnswer,
          is_correct: isCorrect
        });
    } catch (error) {
      console.error('Error saving answer:', error);
    }
  }

  function goToNextQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      setCurrentQuestionIndex(currentQuestionIndex + 1);
      adMobService.incrementPageCount();
      window.scrollTo(0, 0);
    }
  }

  function goToPreviousQuestion() {
    if (currentQuestionIndex > -1) {
      setCurrentQuestionIndex(currentQuestionIndex - 1);
    }
  }

  async function handleImageUpload(event: React.ChangeEvent<HTMLInputElement>) {
    const file = event.target.files?.[0];
    if (!file) return;

    if (!file.type.startsWith('image/')) {
      alert('נא לבחור קובץ תמונה בלבד');
      return;
    }

    setIsUploading(true);
    try {
      const imageUrl = await uploadLessonImage(topicId, file);
      setUploadedImageUrl(imageUrl);
      alert('התמונה הועלתה בהצלחה!');
    } catch (error) {
      console.error('Error uploading image:', error);
      alert('שגיאה בהעלאת התמונה');
    } finally {
      setIsUploading(false);
      if (fileInputRef.current) {
        fileInputRef.current.value = '';
      }
    }
  }

  if (loading) {
    return (
      <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-50 flex items-center justify-center">
        <div className="text-2xl text-gray-600">טוען שאלות...</div>
      </div>
    );
  }

  if (showLesson && hasLesson) {
    return (
      <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-50 p-4">
        <div className="max-w-6xl mx-auto py-8">
          <div className="flex items-center justify-between mb-6">
            <button
              onClick={() => setShowLesson(false)}
              className="flex items-center gap-2 text-blue-600 hover:text-blue-700 transition-colors"
            >
              <ArrowRight className="w-5 h-5" />
              <span className="text-lg">חזרה</span>
            </button>

            <button
              onClick={onBackToHome}
              className="flex items-center gap-2 text-gray-600 hover:text-gray-800 transition-colors"
            >
              <span className="text-lg">חזרה לתפריט הראשי</span>
              <Home className="w-5 h-5" />
            </button>
          </div>

          <h1 className="text-3xl font-bold text-gray-800 mb-8 text-center">{topicTitle}</h1>

          <div className="bg-white rounded-2xl shadow-lg p-6">
            {uploadedImageUrl ? (
              <div className="w-full">
                {uploadedImageUrl.endsWith('.pdf') ? (
                  <div className="text-center">
                    <iframe
                      src={uploadedImageUrl}
                      className="w-full rounded-lg shadow-lg"
                      style={{ height: '80vh', minHeight: '600px' }}
                      title="שיעור PDF"
                    />
                  </div>
                ) : (
                  <div className="w-full overflow-auto" style={{ maxHeight: '80vh' }}>
                    <img
                      src={uploadedImageUrl}
                      alt="שיעור"
                      className="w-full h-auto"
                      style={{ display: 'block', margin: '0 auto' }}
                    />
                  </div>
                )}
              </div>
            ) : (
              <div className="text-center">
                {topicId in lessonPdfMap && (
                  <a
                    href={lessonPdfMap[topicId]}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="inline-block bg-blue-600 text-white px-6 py-3 rounded-xl text-base font-semibold hover:bg-blue-700 transition-colors"
                  >
                    פתח PDF במקום
                  </a>
                )}
              </div>
            )}
          </div>

        </div>
      </div>
    );
  }

  if (currentQuestionIndex === -1) {
    return (
      <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-50 p-4">
        <div className="max-w-4xl mx-auto py-8">
          <div className="flex items-center justify-between mb-6">
            <button
              onClick={onBack}
              className="flex items-center gap-2 text-blue-600 hover:text-blue-700 transition-colors"
            >
              <ArrowRight className="w-5 h-5" />
              <span className="text-lg">חזרה לרשימת הנושאים</span>
            </button>

            <button
              onClick={onBackToHome}
              className="flex items-center gap-2 text-gray-600 hover:text-gray-800 transition-colors"
            >
              <span className="text-lg">חזרה לתפריט הראשי</span>
              <Home className="w-5 h-5" />
            </button>
          </div>

          <h1 className="text-3xl font-bold text-gray-800 mb-8 text-center">{topicTitle}</h1>

          {uploadedVideoUrl && (
            <div className="bg-white rounded-2xl shadow-lg p-6 mb-8">
              <h2 className="text-xl font-bold text-gray-800 mb-4 text-center">שיעור בנושא</h2>
              <div className="aspect-video">
                <VideoPlayer videoUrl={uploadedVideoUrl} />
              </div>
            </div>
          )}

          <div className="text-center">
            {questions.length > 0 ? (
              <div>
                <p className="text-lg text-gray-600 mb-6">
                  נושא זה כולל {questions.length} שאלות תרגול
                </p>
                <div className="flex items-center justify-center gap-4">
                  <button
                    onClick={() => setCurrentQuestionIndex(0)}
                    className="bg-blue-600 text-white px-8 py-4 rounded-xl text-lg font-semibold hover:bg-blue-700 transition-colors shadow-lg hover:shadow-xl"
                  >
                    התחל תרגול
                  </button>
                  {hasLesson && (
                    <button
                      onClick={() => setShowLesson(true)}
                      className="bg-green-600 text-white px-8 py-4 rounded-xl text-lg font-semibold hover:bg-green-700 transition-colors shadow-lg hover:shadow-xl"
                    >
                      קריאת השיעור
                    </button>
                  )}
                </div>
              </div>
            ) : (
              <div className="bg-yellow-50 border border-yellow-200 rounded-xl p-6 text-center">
                <p className="text-gray-700">אין שאלות זמינות בנושא זה כרגע</p>
              </div>
            )}
          </div>
        </div>

      </div>
    );
  }

  const currentQuestion = questions[currentQuestionIndex];
  const userAnswer = userAnswers.get(currentQuestion.id);

  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-50 p-4">
      <div className="max-w-4xl mx-auto py-8">
        <div className="flex items-center justify-between mb-6">
          <button
            onClick={goToPreviousQuestion}
            className="flex items-center gap-2 text-blue-600 hover:text-blue-700 transition-colors"
          >
            <ArrowRight className="w-5 h-5" />
            <span className="text-lg">חזרה</span>
          </button>

          <button
            onClick={onBackToHome}
            className="flex items-center gap-2 text-gray-600 hover:text-gray-800 transition-colors"
          >
            <span className="text-lg">חזרה לתפריט הראשי</span>
            <Home className="w-5 h-5" />
          </button>
        </div>

        <div className="mb-6 flex justify-between items-center">
          <span className="text-lg text-gray-600">
            שאלה {currentQuestionIndex + 1} מתוך {questions.length}
          </span>
          <span className="text-sm text-gray-500">{topicTitle}</span>
        </div>

        <div className="bg-white rounded-2xl shadow-lg p-8 mb-6">
          {currentQuestion.video_url && (
            <div className="mb-6">
              <div className="aspect-video mb-2">
                <VideoPlayer videoUrl={currentQuestion.video_url} />
              </div>
              <p className="text-sm text-gray-600 text-center">
                {topicId === 12 ? 'צפו בסרטון שלפניכם ולאחר מכן ענו על השאלה' : 'צפה בסרטון לפני שעונה על השאלה'}
              </p>
            </div>
          )}

          {currentQuestion.image_url && (
            <div className="mb-6 relative">
              {!imageLoaded && (
                <div className="absolute inset-0 flex items-center justify-center bg-gray-100 rounded-lg animate-pulse">
                  <Loader2 className="w-8 h-8 text-blue-600 animate-spin" />
                </div>
              )}
              <img
                src={currentQuestion.image_url}
                alt="תמונה לשאלה"
                className={`max-w-full h-auto rounded-lg mx-auto transition-opacity duration-300 ${
                  imageLoaded ? 'opacity-100' : 'opacity-0'
                }`}
                loading="eager"
                fetchPriority="high"
                onLoad={() => setImageLoaded(true)}
                onError={() => setImageLoaded(true)}
              />
            </div>
          )}

          <h2 className="text-2xl font-bold text-gray-800 mb-6 text-right leading-relaxed">
            {currentQuestion.question_text}
          </h2>

          <div className="space-y-3">
            {[1, 2, 3, 4].map((answerNum) => {
              const answerText = currentQuestion[`answer_${answerNum}` as keyof Question] as string;
              const isSelected = userAnswer?.selectedAnswer === answerNum;
              const isCorrect = currentQuestion.correct_answer === answerNum;
              const showResult = userAnswer !== undefined;

              let buttonClass = 'w-full text-right p-4 rounded-xl border-2 transition-all duration-200 ';

              if (showResult) {
                if (isCorrect) {
                  buttonClass += 'bg-green-50 border-green-500 ';
                } else if (isSelected) {
                  buttonClass += 'bg-red-50 border-red-500 ';
                } else {
                  buttonClass += 'bg-gray-50 border-gray-200 ';
                }
              } else {
                buttonClass += 'bg-white border-gray-300 hover:border-blue-400 hover:bg-blue-50 ';
              }

              return (
                <button
                  key={answerNum}
                  onClick={() => !showResult && handleAnswer(currentQuestion.id, answerNum, currentQuestion.correct_answer)}
                  disabled={showResult}
                  className={buttonClass}
                >
                  <div className="flex items-center justify-between">
                    <div className="flex items-center gap-2 flex-shrink-0">
                      <span className="bg-gray-100 text-gray-700 font-semibold px-3 py-1 rounded-full text-sm">
                        {answerNum}
                      </span>
                      {showResult && isCorrect && (
                        <Check className="w-6 h-6 text-green-600" />
                      )}
                      {showResult && isSelected && !isCorrect && (
                        <X className="w-6 h-6 text-red-600" />
                      )}
                    </div>
                    <span className="text-lg text-gray-800 flex-1 text-right pl-4">{answerText}</span>
                  </div>
                </button>
              );
            })}
          </div>
        </div>

        {userAnswer && currentQuestionIndex < questions.length - 1 && (
          <div className="text-center">
            <button
              onClick={goToNextQuestion}
              className="bg-blue-600 text-white px-8 py-4 rounded-xl text-lg font-semibold hover:bg-blue-700 transition-colors shadow-lg hover:shadow-xl"
            >
              שאלה הבאה
            </button>
          </div>
        )}

        {userAnswer && currentQuestionIndex === questions.length - 1 && (
          <div className="bg-green-50 border border-green-200 rounded-xl p-6 text-center">
            <p className="text-xl font-bold text-green-800 mb-2">סיימת את כל השאלות בנושא זה!</p>
            <p className="text-gray-700">
              ענית נכון על {Array.from(userAnswers.values()).filter(a => a.isCorrect).length} מתוך {questions.length} שאלות
            </p>
          </div>
        )}

        <div className="bg-white rounded-2xl shadow-lg p-6 mt-6">
          <h3 className="text-lg font-semibold text-gray-800 mb-4 text-center">מעבר לשאלה</h3>
          <div className="flex flex-wrap gap-2 justify-center">
            {questions.map((question, index) => {
              const answer = userAnswers.get(question.id);
              const isCurrent = index === currentQuestionIndex;

              let buttonClass = 'w-12 h-12 rounded-lg font-semibold transition-all duration-200 flex items-center justify-center ';

              if (isCurrent) {
                buttonClass += 'bg-blue-600 text-white ring-4 ring-blue-300 scale-110 ';
              } else if (answer?.isCorrect) {
                buttonClass += 'bg-green-500 text-white hover:bg-green-600 ';
              } else if (answer && !answer.isCorrect) {
                buttonClass += 'bg-red-500 text-white hover:bg-red-600 ';
              } else {
                buttonClass += 'bg-gray-200 text-gray-700 hover:bg-gray-300 ';
              }

              return (
                <button
                  key={question.id}
                  onClick={() => {
                    setCurrentQuestionIndex(index);
                    window.scrollTo(0, 0);
                  }}
                  className={buttonClass}
                >
                  {index + 1}
                </button>
              );
            })}
          </div>
        </div>

        <Footer />
      </div>
    </div>
  );
}
