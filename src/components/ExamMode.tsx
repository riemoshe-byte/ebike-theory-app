import { useState, useEffect } from 'react';
import { ArrowRight, Check, X, Award, AlertCircle, Loader2 } from 'lucide-react';
import { getAllQuestions, Question, getExamVideoUrl, supabase } from '../lib/supabase';
import { UserAnswer, ExamResult } from '../types';
import { adMobService } from '../lib/admob';
import { VideoPlayer } from './VideoPlayer';
import Footer from './Footer';
import { ensureAuthenticated, getCurrentUserId } from '../lib/auth';

interface ExamModeProps {
  onBack: () => void;
}

const DEFAULT_EXAM_VIDEO_URL = 'https://www.youtube.com/embed/gd6ES_aAdI0?playsinline=1';
const QUESTIONS_PER_EXAM = 30;
const PASSING_GRADE = 80;
const POINTS_PER_QUESTION = 100 / QUESTIONS_PER_EXAM;

export default function ExamMode({ onBack }: ExamModeProps) {
  const [phase, setPhase] = useState<'intro' | 'exam' | 'results'>('intro');
  const [examQuestions, setExamQuestions] = useState<Question[]>([]);
  const [currentQuestionIndex, setCurrentQuestionIndex] = useState(0);
  const [userAnswers, setUserAnswers] = useState<Map<string, UserAnswer>>(new Map());
  const [examResult, setExamResult] = useState<ExamResult | null>(null);
  const [loading, setLoading] = useState(false);
  const [examVideoUrl, setExamVideoUrl] = useState<string | null>(null);
  const [imageLoaded, setImageLoaded] = useState(false);

  useEffect(() => {
    loadExamVideo();
  }, []);

  // Preload all exam images and videos when exam starts
  useEffect(() => {
    if (phase === 'exam' && examQuestions.length > 0) {
      // Preload all images and videos for faster navigation
      examQuestions.forEach((question, index) => {
        const priority = index < 10 ? 'high' : 'low';

        // Preload image
        if (question.image_url) {
          const link = document.createElement('link');
          link.rel = 'preload';
          link.as = 'image';
          link.href = question.image_url;
          if (priority === 'high') {
            link.setAttribute('fetchpriority', 'high');
          }
          document.head.appendChild(link);

          const img = new Image();
          if (priority === 'high') {
            img.fetchPriority = 'high';
          }
          img.src = question.image_url;
        }

        // Preload video (only for non-YouTube videos)
        if (question.video_url && !question.video_url.includes('youtube.com') && !question.video_url.includes('youtu.be')) {
          const link = document.createElement('link');
          link.rel = 'preload';
          link.as = 'video';
          link.href = question.video_url;
          if (priority === 'high') {
            link.setAttribute('fetchpriority', 'high');
          }
          document.head.appendChild(link);

          const video = document.createElement('video');
          video.preload = 'auto';
          video.src = question.video_url;
        }
      });

      // Cleanup function to remove preload links when exam ends
      return () => {
        const preloadLinks = document.head.querySelectorAll('link[rel="preload"]');
        preloadLinks.forEach(link => link.remove());
      };
    }
  }, [examQuestions, phase]);

  // Preload next questions dynamically as user progresses through exam
  useEffect(() => {
    if (phase === 'exam' && examQuestions.length > 0 && currentQuestionIndex >= 0) {
      // Preload next 3 questions for smooth navigation
      for (let i = 1; i <= 3; i++) {
        const nextIndex = currentQuestionIndex + i;
        if (nextIndex < examQuestions.length) {
          const nextQuestion = examQuestions[nextIndex];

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
  }, [currentQuestionIndex, examQuestions, phase]);

  // Handle current question image loading state
  useEffect(() => {
    if (phase === 'exam' && examQuestions.length > 0) {
      setImageLoaded(false);

      const currentQuestion = examQuestions[currentQuestionIndex];
      if (currentQuestion?.image_url) {
        const img = new Image();
        img.onload = () => setImageLoaded(true);
        img.onerror = () => setImageLoaded(true);
        img.src = currentQuestion.image_url;
      } else {
        setImageLoaded(true);
      }
    }
  }, [currentQuestionIndex, examQuestions, phase]);

  async function loadExamVideo() {
    try {
      const videoUrl = await getExamVideoUrl();
      setExamVideoUrl(videoUrl);
    } catch (error) {
      console.error('Error loading exam video:', error);
    }
  }

  async function startExam() {
    setLoading(true);
    try {
      const allQuestions = await getAllQuestions();

      if (allQuestions.length < QUESTIONS_PER_EXAM) {
        alert('אין מספיק שאלות במאגר להרכבת בחינה');
        return;
      }

      const questionsByTopic = new Map<number, Question[]>();
      allQuestions.forEach(q => {
        if (!questionsByTopic.has(q.topic_id)) {
          questionsByTopic.set(q.topic_id, []);
        }
        questionsByTopic.get(q.topic_id)!.push(q);
      });

      const selectedQuestions: Question[] = [];
      const topics = Array.from(questionsByTopic.keys());

      topics.forEach(topicId => {
        const topicQuestions = questionsByTopic.get(topicId)!;
        const randomQuestion = topicQuestions[Math.floor(Math.random() * topicQuestions.length)];
        selectedQuestions.push(randomQuestion);
      });

      while (selectedQuestions.length < QUESTIONS_PER_EXAM) {
        const randomQuestion = allQuestions[Math.floor(Math.random() * allQuestions.length)];
        if (!selectedQuestions.find(q => q.id === randomQuestion.id)) {
          selectedQuestions.push(randomQuestion);
        }
      }

      const shuffled = selectedQuestions
        .slice(0, QUESTIONS_PER_EXAM)
        .sort(() => Math.random() - 0.5);

      setExamQuestions(shuffled);
      setPhase('exam');
    } catch (error) {
      console.error('Error starting exam:', error);
      alert('שגיאה בטעינת השאלות');
    } finally {
      setLoading(false);
    }
  }

  async function handleAnswer(questionId: string, selectedAnswer: number, correctAnswer: number) {
    const isCorrect = selectedAnswer === correctAnswer;
    const currentQuestion = examQuestions[currentQuestionIndex];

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
          topic_id: currentQuestion.topic_id,
          selected_answer: selectedAnswer,
          is_correct: isCorrect
        });
    } catch (error) {
      console.error('Error saving answer:', error);
    }
  }

  function submitExam() {
    const answers = Array.from(userAnswers.values());
    const correctCount = answers.filter(a => a.isCorrect).length;
    const score = Math.round(correctCount * POINTS_PER_QUESTION);
    const passed = score >= PASSING_GRADE;

    setExamResult({
      answers,
      score,
      passed
    });
    setPhase('results');
    setCurrentQuestionIndex(0);
    window.scrollTo(0, 0);
  }

  function goToNextQuestion() {
    if (currentQuestionIndex < examQuestions.length - 1) {
      setCurrentQuestionIndex(currentQuestionIndex + 1);
      adMobService.incrementPageCount();
      window.scrollTo(0, 0);
    }
  }

  function goToPreviousQuestion() {
    if (currentQuestionIndex > 0) {
      setCurrentQuestionIndex(currentQuestionIndex - 1);
    }
  }

  function resetExam() {
    setPhase('intro');
    setExamQuestions([]);
    setCurrentQuestionIndex(0);
    setUserAnswers(new Map());
    setExamResult(null);
  }

  if (phase === 'intro') {
    return (
      <div className="min-h-screen bg-gradient-to-br from-green-50 to-emerald-50 p-4">
        <div className="max-w-4xl mx-auto py-8">
          <button
            onClick={onBack}
            className="flex items-center gap-2 text-green-600 hover:text-green-700 mb-6 transition-colors"
          >
            <ArrowRight className="w-5 h-5" />
            <span className="text-lg">חזרה לתפריט הראשי</span>
          </button>

          <h1 className="text-4xl font-bold text-gray-800 mb-8 text-center">בחינת תאוריה לתרגול</h1>

          {examVideoUrl && (
            <div className="bg-white rounded-2xl shadow-lg p-6 mb-8">
              <h2 className="text-xl font-bold text-gray-800 mb-4 text-center">שיעור לקראת הבחינה</h2>
              <div className="aspect-video">
                <VideoPlayer videoUrl={examVideoUrl} />
              </div>
            </div>
          )}

          <div className="bg-white rounded-2xl shadow-lg p-8 text-center">
            <h2 className="text-2xl font-bold text-gray-800 mb-4">פרטי הבחינה</h2>
            <div className="space-y-3 text-right mb-8">
              <p className="text-lg text-gray-700">• הבחינה כוללת {QUESTIONS_PER_EXAM} שאלות</p>
              <p className="text-lg text-gray-700">• כל שאלה שווה {POINTS_PER_QUESTION.toFixed(2)} נקודות</p>
              <p className="text-lg text-gray-700">• ציון עובר: {PASSING_GRADE} נקודות</p>
              <p className="text-lg text-gray-700">• השאלות מגיעות מכל 23 הנושאים</p>
            </div>
            <div className="flex items-center justify-center">
              <button
                onClick={startExam}
                disabled={loading}
                className="bg-green-600 text-white px-8 py-4 rounded-xl text-lg font-semibold hover:bg-green-700 transition-colors shadow-lg hover:shadow-xl disabled:opacity-50 disabled:cursor-not-allowed"
              >
                {loading ? 'טוען...' : 'התחל בחינה'}
              </button>
            </div>
          </div>

          <Footer />
        </div>

      </div>
    );
  }

  if (phase === 'exam') {
    const currentQuestion = examQuestions[currentQuestionIndex];
    const userAnswer = userAnswers.get(currentQuestion.id);
    const allAnswered = userAnswers.size === examQuestions.length;

    return (
      <div className="min-h-screen bg-gradient-to-br from-green-50 to-emerald-50 p-4">
        <div className="max-w-4xl mx-auto py-8">
          <button
            onClick={onBack}
            className="flex items-center gap-2 text-green-600 hover:text-green-700 mb-6 transition-colors"
          >
            <ArrowRight className="w-5 h-5" />
            <span className="text-lg">חזרה לתפריט הראשי</span>
          </button>

          <div className="mb-6 flex justify-between items-center">
            <span className="text-lg text-gray-600">
              שאלה {currentQuestionIndex + 1} מתוך {examQuestions.length}
            </span>
            <span className="text-sm text-gray-500">
              נענו: {userAnswers.size}/{examQuestions.length}
            </span>
          </div>

          <div className="bg-white rounded-2xl shadow-lg p-8 mb-6">
            {currentQuestion.video_url && (
              <div className="mb-6">
                <div className="aspect-video mb-2">
                  <VideoPlayer videoUrl={currentQuestion.video_url} />
                </div>
                <p className="text-sm text-gray-600 text-center">צפה בסרטון לפני שעונה על השאלה</p>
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

                let buttonClass = 'w-full text-right p-4 rounded-xl border-2 transition-all duration-200 ';

                if (isSelected) {
                  buttonClass += 'bg-blue-50 border-blue-500 ';
                } else {
                  buttonClass += 'bg-white border-gray-300 hover:border-blue-400 hover:bg-blue-50 ';
                }

                return (
                  <button
                    key={answerNum}
                    onClick={() => handleAnswer(currentQuestion.id, answerNum, currentQuestion.correct_answer)}
                    className={buttonClass}
                  >
                    <div className="flex items-center justify-between">
                      <span className={`font-semibold px-3 py-1 rounded-full text-sm flex-shrink-0 ${
                        isSelected ? 'bg-blue-100 text-blue-700' : 'bg-gray-100 text-gray-700'
                      }`}>
                        {answerNum}
                      </span>
                      <span className="text-lg text-gray-800 flex-1 text-right pl-4">{answerText}</span>
                    </div>
                  </button>
                );
              })}
            </div>
          </div>

          <div className="flex justify-between items-center mb-6">
            <button
              onClick={goToPreviousQuestion}
              disabled={currentQuestionIndex === 0}
              className="text-gray-600 hover:text-gray-800 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
            >
              <ArrowRight className="w-6 h-6" />
            </button>

            {allAnswered && currentQuestionIndex === examQuestions.length - 1 ? (
              <button
                onClick={submitExam}
                className="bg-green-600 text-white px-8 py-4 rounded-xl text-lg font-semibold hover:bg-green-700 transition-colors shadow-lg hover:shadow-xl"
              >
                סיים בחינה
              </button>
            ) : (
              <button
                onClick={goToNextQuestion}
                disabled={currentQuestionIndex === examQuestions.length - 1}
                className="bg-blue-600 text-white px-8 py-4 rounded-xl text-lg font-semibold hover:bg-blue-700 transition-colors shadow-lg hover:shadow-xl disabled:opacity-50 disabled:cursor-not-allowed"
              >
                שאלה הבאה
              </button>
            )}
          </div>

          <div className="bg-white rounded-2xl shadow-lg p-6">
            <h3 className="text-lg font-semibold text-gray-800 mb-4 text-center">מעבר לשאלה</h3>
            <div className="flex flex-wrap gap-2 justify-center">
              {examQuestions.map((question, index) => {
                const answer = userAnswers.get(question.id);
                const isCurrent = index === currentQuestionIndex;

                let buttonClass = 'w-12 h-12 rounded-lg font-semibold transition-all duration-200 flex items-center justify-center ';

                if (isCurrent) {
                  buttonClass += 'bg-blue-600 text-white ring-4 ring-blue-300 scale-110 ';
                } else if (answer) {
                  buttonClass += 'bg-green-500 text-white hover:bg-green-600 ';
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

  if (phase === 'results' && examResult) {
    const currentQuestion = examQuestions[currentQuestionIndex];
    const userAnswer = userAnswers.get(currentQuestion.id);

    return (
      <div className="min-h-screen bg-gradient-to-br from-green-50 to-emerald-50 p-4">
        <div className="max-w-4xl mx-auto py-8">
          <div className={`rounded-2xl shadow-lg p-8 mb-8 text-center ${
            examResult.passed ? 'bg-green-100 border-2 border-green-500' : 'bg-red-100 border-2 border-red-500'
          }`}>
            {examResult.passed ? (
              <Award className="w-20 h-20 text-green-600 mx-auto mb-4" />
            ) : (
              <AlertCircle className="w-20 h-20 text-red-600 mx-auto mb-4" />
            )}
            <h1 className="text-4xl font-bold mb-4">
              {examResult.passed ? 'עברת את הבחינה!' : 'לא עברת - נסה שוב'}
            </h1>
            <p className="text-3xl font-bold mb-2">
              הציון שלך: {examResult.score}
            </p>
            <p className="text-xl text-gray-700">
              ענית נכון על {examResult.answers.filter(a => a.isCorrect).length} מתוך {examQuestions.length} שאלות
            </p>
          </div>

          <div className="bg-white rounded-2xl shadow-lg p-6 mb-6">
            <div className="mb-4 flex justify-between items-center">
              <span className="text-lg font-semibold text-gray-700">
                שאלה {currentQuestionIndex + 1} מתוך {examQuestions.length}
              </span>
              <span className={`px-3 py-1 rounded-full text-sm font-semibold ${
                userAnswer?.isCorrect ? 'bg-green-100 text-green-700' : 'bg-red-100 text-red-700'
              }`}>
                {userAnswer?.isCorrect ? 'נכון' : 'שגוי'}
              </span>
            </div>

            {currentQuestion.video_url && (
              <div className="mb-6">
                <div className="aspect-video mb-2">
                  <VideoPlayer videoUrl={currentQuestion.video_url} />
                </div>
              </div>
            )}

            {currentQuestion.image_url && (
              <div className="mb-6">
                <img
                  src={currentQuestion.image_url}
                  alt="תמונה לשאלה"
                  className="max-w-full h-auto rounded-lg mx-auto"
                  loading="eager"
                />
              </div>
            )}

            <h2 className="text-xl font-bold text-gray-800 mb-4 text-right leading-relaxed">
              {currentQuestion.question_text}
            </h2>

            <div className="space-y-3">
              {[1, 2, 3, 4].map((answerNum) => {
                const answerText = currentQuestion[`answer_${answerNum}` as keyof Question] as string;
                const isSelected = userAnswer?.selectedAnswer === answerNum;
                const isCorrect = currentQuestion.correct_answer === answerNum;

                let buttonClass = 'w-full text-right p-4 rounded-xl border-2 ';

                if (isCorrect) {
                  buttonClass += 'bg-green-50 border-green-500 ';
                } else if (isSelected) {
                  buttonClass += 'bg-red-50 border-red-500 ';
                } else {
                  buttonClass += 'bg-gray-50 border-gray-200 ';
                }

                return (
                  <div key={answerNum} className={buttonClass}>
                    <div className="flex items-center justify-between">
                      <div className="flex items-center gap-2 flex-shrink-0">
                        <span className="bg-gray-100 text-gray-700 font-semibold px-3 py-1 rounded-full text-sm">
                          {answerNum}
                        </span>
                        {isCorrect && (
                          <Check className="w-6 h-6 text-green-600" />
                        )}
                        {isSelected && !isCorrect && (
                          <X className="w-6 h-6 text-red-600" />
                        )}
                      </div>
                      <span className="text-lg text-gray-800 flex-1 text-right pl-4">{answerText}</span>
                    </div>
                  </div>
                );

              })}
            </div>
          </div>

          <div className="flex justify-between items-center mb-6">
            <button
              onClick={goToPreviousQuestion}
              disabled={currentQuestionIndex === 0}
              className="text-gray-600 hover:text-gray-800 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
            >
              <ArrowRight className="w-6 h-6" />
            </button>

            <button
              onClick={goToNextQuestion}
              disabled={currentQuestionIndex === examQuestions.length - 1}
              className="bg-blue-600 text-white px-6 py-3 rounded-xl font-semibold hover:bg-blue-700 transition-colors disabled:opacity-50 disabled:cursor-not-allowed"
            >
              שאלה הבאה
            </button>
          </div>

          <div className="bg-white rounded-2xl shadow-lg p-6 mb-6">
            <h3 className="text-lg font-semibold text-gray-800 mb-4 text-center">מעבר לשאלה</h3>
            <div className="flex flex-wrap gap-2 justify-center">
              {examQuestions.map((question, index) => {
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

          <div className="flex gap-4">
            <button
              onClick={resetExam}
              className="flex-1 bg-green-600 text-white px-6 py-4 rounded-xl text-lg font-semibold hover:bg-green-700 transition-colors shadow-lg hover:shadow-xl"
            >
              בחינה חדשה
            </button>
            <button
              onClick={onBack}
              className="flex-1 bg-gray-600 text-white px-6 py-4 rounded-xl text-lg font-semibold hover:bg-gray-700 transition-colors shadow-lg hover:shadow-xl"
            >
              חזרה לתפריט הראשי
            </button>
          </div>

          <Footer />
        </div>

      </div>
    );
  }

  return null;
}
