import React, { useState, useEffect, useCallback } from 'react';
import { ArrowRight, Phone, Users, Shuffle, CircleDot, Trophy, Sparkles } from 'lucide-react';
import { supabase } from '../lib/supabase';
import { getCurrentUserId } from '../lib/auth';
import type { Question } from '../types';
import { VideoPlayer } from './VideoPlayer';

interface MillionaireGameProps {
  onBack: () => void;
}

const PRIZE_LADDER = [
  { level: 15, amount: 1000000, label: '1,000,000 ש״ח' },
  { level: 14, amount: 500000, label: '500,000 ש״ח' },
  { level: 13, amount: 250000, label: '250,000 ש״ח' },
  { level: 12, amount: 125000, label: '125,000 ש״ח' },
  { level: 11, amount: 64000, label: '64,000 ש״ח' },
  { level: 10, amount: 32000, label: '32,000 ש״ח', isSafetyNet: true },
  { level: 9, amount: 16000, label: '16,000 ש״ח' },
  { level: 8, amount: 8000, label: '8,000 ש״ח' },
  { level: 7, amount: 4000, label: '4,000 ש״ח' },
  { level: 6, amount: 2000, label: '2,000 ש״ח' },
  { level: 5, amount: 1000, label: '1,000 ש״ח', isSafetyNet: true },
  { level: 4, amount: 500, label: '500 ש״ח' },
  { level: 3, amount: 300, label: '300 ש״ח' },
  { level: 2, amount: 200, label: '200 ש״ח' },
  { level: 1, amount: 100, label: '100 ש״ח' },
];

const TIER_CONFIG = {
  1: { topics: [1, 2, 3, 5, 11, 13, 22], levels: [1, 2, 3, 4, 5] },
  2: { topics: [7, 8, 9, 14, 16, 18, 19, 20, 21], levels: [6, 7, 8, 9, 10] },
  3: { topics: [4, 6, 10, 12, 15, 17, 23], levels: [11, 12, 13, 14, 15] },
};

const getHebrewLetter = (num: number): string => {
  const letters = ['א', 'ב', 'ג', 'ד'];
  return letters[num - 1] || '';
};

export default function MillionaireGame({ onBack }: MillionaireGameProps) {
  const [userId, setUserId] = useState<string | null>(null);
  const [currentLevel, setCurrentLevel] = useState(1);
  const [currentQuestion, setCurrentQuestion] = useState<Question | null>(null);
  const [selectedAnswer, setSelectedAnswer] = useState<number | null>(null);
  const [showResult, setShowResult] = useState(false);
  const [isCorrect, setIsCorrect] = useState(false);
  const [gameOver, setGameOver] = useState(false);
  const [finalAmount, setFinalAmount] = useState(0);
  const [showDecision, setShowDecision] = useState(false);
  const [usedLifelines, setUsedLifelines] = useState<string[]>([]);
  const [fiftyFiftyRemoved, setFiftyFiftyRemoved] = useState<number[]>([]);
  const [showAudienceHelp, setShowAudienceHelp] = useState(false);
  const [audienceData, setAudienceData] = useState<number[]>([]);
  const [showPhoneFriend, setShowPhoneFriend] = useState(false);
  const [phoneTimer, setPhoneTimer] = useState(30);
  const [friendAnswer, setFriendAnswer] = useState('');
  const [showConfetti, setShowConfetti] = useState(false);
  const [loading, setLoading] = useState(false);
  const [usedQuestionIds, setUsedQuestionIds] = useState<number[]>([]);

  const getCurrentTier = useCallback(() => {
    if (currentLevel <= 5) return 1;
    if (currentLevel <= 10) return 2;
    return 3;
  }, [currentLevel]);

  const loadQuestion = useCallback(async () => {
    setLoading(true);
    const tier = getCurrentTier();
    const topicIds = TIER_CONFIG[tier as keyof typeof TIER_CONFIG].topics;

    try {
      const { data, error } = await supabase
        .from('questions')
        .select('*')
        .in('topic_id', topicIds)
        .order('id');

      if (error) throw error;

      if (data && data.length > 0) {
        // סינון שאלות ששימשו כבר במשחק הנוכחי
        setUsedQuestionIds(prev => {
          const availableQuestions = data.filter(q => !prev.includes(q.id));

          // אם כל השאלות שימשו, נאפס את הרשימה (מצב קיצון)
          const questionsToUse = availableQuestions.length > 0 ? availableQuestions : data;

          const randomQuestion = questionsToUse[Math.floor(Math.random() * questionsToUse.length)];
          setCurrentQuestion(randomQuestion);

          // החזרת הרשימה המעודכנת עם השאלה החדשה
          return availableQuestions.length > 0 ? [...prev, randomQuestion.id] : [randomQuestion.id];
        });
      }
    } catch (error) {
      console.error('Error loading question:', error);
    } finally {
      setLoading(false);
    }
  }, [getCurrentTier]);

  useEffect(() => {
    const initUserId = async () => {
      const id = await getCurrentUserId();
      setUserId(id);
    };
    initUserId();
  }, []);

  useEffect(() => {
    loadQuestion();
  }, [loadQuestion]);

  useEffect(() => {
    if (showPhoneFriend && phoneTimer > 0) {
      const timer = setTimeout(() => setPhoneTimer(phoneTimer - 1), 1000);
      return () => clearTimeout(timer);
    }
  }, [showPhoneFriend, phoneTimer]);

  const playSound = (type: string) => {
    console.log(`Playing sound: ${type}`);
  };

  const use50_50 = () => {
    if (usedLifelines.includes('50-50') || !currentQuestion) return;

    const correctAnswer = currentQuestion.correct_answer;
    const wrongAnswers = [1, 2, 3, 4].filter(a => a !== correctAnswer);
    const toRemove = wrongAnswers.sort(() => Math.random() - 0.5).slice(0, 2);

    setFiftyFiftyRemoved(toRemove);
    setUsedLifelines([...usedLifelines, '50-50']);
    playSound('lifeline');
  };

  const useAudienceHelp = () => {
    if (usedLifelines.includes('audience') || !currentQuestion) return;

    const tier = getCurrentTier();
    const correctAnswer = currentQuestion.correct_answer;
    const accuracy = tier === 1 ? 90 : tier === 2 ? 60 : 30;

    const data = [0, 0, 0, 0];

    if (Math.random() * 100 < accuracy) {
      data[correctAnswer - 1] = 40 + Math.random() * 30;
    } else {
      const wrongAnswer = [1, 2, 3, 4].filter(a => a !== correctAnswer)[Math.floor(Math.random() * 3)];
      data[wrongAnswer - 1] = 40 + Math.random() * 30;
    }

    const remaining = 100 - data[correctAnswer - 1];
    for (let i = 0; i < 4; i++) {
      if (i !== correctAnswer - 1 && data[i] === 0) {
        data[i] = Math.random() * remaining / 3;
      }
    }

    const sum = data.reduce((a, b) => a + b, 0);
    const normalized = data.map(d => Math.round((d / sum) * 100));

    setAudienceData(normalized);
    setShowAudienceHelp(true);
    setUsedLifelines([...usedLifelines, 'audience']);
    playSound('lifeline');
  };

  const usePhoneFriend = () => {
    if (usedLifelines.includes('phone') || !currentQuestion) return;

    const tier = getCurrentTier();
    const correctAnswer = currentQuestion.correct_answer;
    const confidence = tier === 1 ? 85 : tier === 2 ? 65 : 40;

    let suggestedAnswer;
    if (Math.random() * 100 < confidence) {
      suggestedAnswer = correctAnswer;
    } else {
      const wrong = [1, 2, 3, 4].filter(a => a !== correctAnswer);
      suggestedAnswer = wrong[Math.floor(Math.random() * wrong.length)];
    }

    const answerText = currentQuestion[`answer_${suggestedAnswer}` as keyof Question] as string;
    setFriendAnswer(answerText);
    setShowPhoneFriend(true);
    setPhoneTimer(30);
    setUsedLifelines([...usedLifelines, 'phone']);
    playSound('lifeline');
  };

  const useSwapQuestion = () => {
    if (usedLifelines.includes('swap')) return;

    setUsedLifelines([...usedLifelines, 'swap']);
    setFiftyFiftyRemoved([]);
    loadQuestion();
    playSound('lifeline');
  };

  const handleAnswerSelect = (answerNum: number) => {
    if (showResult) return;
    setSelectedAnswer(answerNum);
  };

  const handleFinalAnswer = async () => {
    if (selectedAnswer === null || !currentQuestion) return;

    const correct = selectedAnswer === currentQuestion.correct_answer;
    setIsCorrect(correct);
    setShowResult(true);

    if (correct) {
      playSound('correct');

      if (userId) {
        try {
          await supabase
            .from('user_answers')
            .insert({
              user_id: userId,
              question_id: currentQuestion.id,
              topic_id: currentQuestion.topic_id,
              selected_answer: selectedAnswer,
              is_correct: true,
            });
        } catch (error) {
          console.error('Error saving answer:', error);
        }
      }

      setTimeout(() => {
        if (currentLevel === 15) {
          setFinalAmount(1000000);
          setGameOver(true);
          setShowConfetti(true);
          playSound('win');
        } else {
          setShowDecision(true);
        }
      }, 2000);
    } else {
      playSound('wrong');

      if (userId) {
        try {
          await supabase
            .from('user_answers')
            .insert({
              user_id: userId,
              question_id: currentQuestion.id,
              topic_id: currentQuestion.topic_id,
              selected_answer: selectedAnswer,
              is_correct: false,
            });
        } catch (error) {
          console.error('Error saving answer:', error);
        }
      }

      let safeAmount = 0;
      if (currentLevel > 10) {
        safeAmount = 32000;
      } else if (currentLevel > 5) {
        safeAmount = 1000;
      }

      setTimeout(() => {
        setFinalAmount(safeAmount);
        setGameOver(true);
      }, 2000);
    }
  };

  const handleContinue = () => {
    setCurrentLevel(currentLevel + 1);
    setSelectedAnswer(null);
    setShowResult(false);
    setShowDecision(false);
    setFiftyFiftyRemoved([]);
    setShowAudienceHelp(false);
    setShowPhoneFriend(false);
    loadQuestion();
  };

  const handleWalkAway = () => {
    const amount = PRIZE_LADDER.find(p => p.level === currentLevel)?.amount || 0;
    setFinalAmount(amount);
    setGameOver(true);
  };

  const handleRestart = () => {
    setCurrentLevel(1);
    setCurrentQuestion(null);
    setSelectedAnswer(null);
    setShowResult(false);
    setIsCorrect(false);
    setGameOver(false);
    setFinalAmount(0);
    setShowDecision(false);
    setUsedLifelines([]);
    setFiftyFiftyRemoved([]);
    setShowAudienceHelp(false);
    setShowPhoneFriend(false);
    setShowConfetti(false);
    setUsedQuestionIds([]);
    loadQuestion();
  };

  if (loading && !currentQuestion) {
    return (
      <div className="min-h-screen bg-gradient-to-br from-indigo-900 via-purple-900 to-blue-900 flex items-center justify-center" dir="rtl">
        <div className="text-white text-2xl">טוען שאלה...</div>
      </div>
    );
  }

  if (gameOver) {
    return (
      <div className="min-h-screen bg-gradient-to-br from-indigo-900 via-purple-900 to-blue-900 flex items-center justify-center p-4" dir="rtl">
        {showConfetti && (
          <div className="fixed inset-0 pointer-events-none overflow-hidden">
            {[...Array(50)].map((_, i) => (
              <div
                key={i}
                className="absolute animate-bounce"
                style={{
                  left: `${Math.random() * 100}%`,
                  top: `-${Math.random() * 20}%`,
                  animationDelay: `${Math.random() * 2}s`,
                  animationDuration: `${2 + Math.random() * 2}s`,
                }}
              >
                <Sparkles className="text-yellow-400" size={24} />
              </div>
            ))}
          </div>
        )}

        <div className="bg-white/10 backdrop-blur-lg rounded-3xl p-8 max-w-2xl w-full text-center border border-white/20">
          <Trophy className="mx-auto mb-6 text-yellow-400" size={80} />
          <h2 className="text-4xl font-bold text-white mb-4">סוף המשחק</h2>
          <div className="text-6xl font-bold text-yellow-400 mb-8" style={{ unicodeBidi: 'plaintext' }}>
            {finalAmount.toLocaleString('he-IL')} ש״ח
          </div>

          {finalAmount === 1000000 && (
            <p className="text-2xl text-white mb-8 animate-pulse">🎉 מזל טוב! זכית במיליון! 🎉</p>
          )}

          <div className="flex gap-4 justify-center">
            <button
              onClick={handleRestart}
              className="bg-green-600 hover:bg-green-700 text-white px-8 py-4 rounded-xl font-bold text-lg transition-all transform hover:scale-105"
            >
              התחל משחק חדש
            </button>
            <button
              onClick={onBack}
              className="bg-gray-600 hover:bg-gray-700 text-white px-8 py-4 rounded-xl font-bold text-lg transition-all transform hover:scale-105"
            >
              חזרה לתפריט
            </button>
          </div>
        </div>
      </div>
    );
  }

  if (showDecision) {
    return (
      <div className="min-h-screen bg-gradient-to-br from-indigo-900 via-purple-900 to-blue-900 flex items-center justify-center p-4" dir="rtl">
        <div className="bg-white/10 backdrop-blur-lg rounded-3xl p-8 max-w-2xl w-full text-center border border-white/20">
          <h2 className="text-3xl font-bold text-white mb-6">תשובה נכונה!</h2>
          <div className="text-5xl font-bold text-green-400 mb-8" style={{ unicodeBidi: 'plaintext' }}>
            {PRIZE_LADDER.find(p => p.level === currentLevel)?.label}
          </div>

          <p className="text-xl text-white mb-8">מה תרצה לעשות?</p>

          <div className="flex gap-4 justify-center">
            <button
              onClick={handleContinue}
              className="bg-blue-600 hover:bg-blue-700 text-white px-8 py-4 rounded-xl font-bold text-lg transition-all transform hover:scale-105 flex items-center gap-2"
            >
              <span>עבור לשאלה הבאה</span>
              <ArrowRight size={24} />
            </button>
            <button
              onClick={handleWalkAway}
              className="bg-yellow-600 hover:bg-yellow-700 text-white px-8 py-4 rounded-xl font-bold text-lg transition-all transform hover:scale-105"
            >
              פרוש עם הכסף
            </button>
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-gradient-to-br from-indigo-900 via-purple-900 to-blue-900 p-4" dir="rtl">
      <div className="max-w-7xl mx-auto">
        <div className="flex justify-between items-center mb-6">
          <button
            onClick={onBack}
            className="bg-white/10 hover:bg-white/20 text-white px-6 py-3 rounded-xl flex items-center gap-2 transition-all backdrop-blur-sm"
          >
            <ArrowRight size={20} />
            <span>חזרה</span>
          </button>

          <h1 className="text-3xl font-bold text-white text-center flex items-center gap-3">
            <Trophy className="text-yellow-400" size={36} />
            <span>מי רוצה להיות מיליונר</span>
          </h1>

          <div></div>
        </div>

        <div className="grid grid-cols-1 lg:grid-cols-4 gap-6">
          <div className="lg:col-span-3 space-y-6">
            {currentQuestion && (
              <>
                <div className="bg-white/10 backdrop-blur-lg rounded-2xl p-6 border border-white/20">
                  <div className="flex items-center gap-4 mb-6">
                    <div className="bg-yellow-500 text-black font-bold px-6 py-2 rounded-full text-xl" style={{ unicodeBidi: 'plaintext' }}>
                      {PRIZE_LADDER.find(p => p.level === currentLevel)?.label}
                    </div>
                    <div className="text-white/80 text-lg">
                      שאלה {currentLevel} מתוך 15
                    </div>
                  </div>

                  <h3 className="text-2xl font-bold text-white mb-6 leading-relaxed">
                    {currentQuestion.question_text}
                  </h3>

                  {currentQuestion.video_url && (
                    <div className="mb-6">
                      <div className="aspect-video mb-2">
                        <VideoPlayer videoUrl={currentQuestion.video_url} />
                      </div>
                      <p className="text-sm text-white/80 text-center">
                        צפו בסרטון לפני שעונים על השאלה
                      </p>
                    </div>
                  )}

                  {currentQuestion.image_url && (
                    <div className="mb-6 flex justify-center">
                      <img
                        src={currentQuestion.image_url}
                        alt="שאלה"
                        className="max-w-md rounded-lg border-2 border-white/20"
                      />
                    </div>
                  )}

                  <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                    {[1, 2, 3, 4].map((num) => {
                      if (fiftyFiftyRemoved.includes(num)) return null;

                      const answerKey = `answer_${num}` as keyof Question;
                      const answerText = currentQuestion[answerKey] as string;
                      const isSelected = selectedAnswer === num;
                      const isCorrectAnswer = currentQuestion.correct_answer === num;

                      let bgColor = 'bg-white/10 hover:bg-white/20';
                      if (showResult) {
                        if (isCorrectAnswer) {
                          bgColor = 'bg-green-500/80';
                        } else if (isSelected) {
                          bgColor = 'bg-red-500/80';
                        }
                      } else if (isSelected) {
                        bgColor = 'bg-yellow-500/80';
                      }

                      return (
                        <button
                          key={num}
                          onClick={() => handleAnswerSelect(num)}
                          disabled={showResult}
                          className={`${bgColor} text-white p-4 rounded-xl text-right transition-all transform hover:scale-105 border border-white/30 disabled:cursor-not-allowed`}
                        >
                          <span className="font-bold ml-2">{getHebrewLetter(num)}.</span>
                          <span>{answerText}</span>
                        </button>
                      );
                    })}
                  </div>

                  {!showResult && selectedAnswer !== null && (
                    <div className="mt-6 text-center">
                      <button
                        onClick={handleFinalAnswer}
                        className="bg-gradient-to-r from-orange-500 to-red-500 hover:from-orange-600 hover:to-red-600 text-white px-12 py-4 rounded-xl font-bold text-xl transition-all transform hover:scale-105 shadow-lg"
                      >
                        תשובה סופית!
                      </button>
                    </div>
                  )}
                </div>

                <div className="bg-white/10 backdrop-blur-lg rounded-2xl p-6 border border-white/20">
                  <h3 className="text-xl font-bold text-white mb-4">גלגלי הצלה</h3>
                  <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
                    <button
                      onClick={use50_50}
                      disabled={usedLifelines.includes('50-50') || showResult}
                      className={`${
                        usedLifelines.includes('50-50')
                          ? 'bg-gray-600 cursor-not-allowed opacity-50'
                          : 'bg-blue-600 hover:bg-blue-700'
                      } text-white p-4 rounded-xl transition-all transform hover:scale-105 flex flex-col items-center gap-2 disabled:transform-none`}
                    >
                      <CircleDot size={32} />
                      <span className="font-bold">50:50</span>
                    </button>

                    <button
                      onClick={useAudienceHelp}
                      disabled={usedLifelines.includes('audience') || showResult}
                      className={`${
                        usedLifelines.includes('audience')
                          ? 'bg-gray-600 cursor-not-allowed opacity-50'
                          : 'bg-green-600 hover:bg-green-700'
                      } text-white p-4 rounded-xl transition-all transform hover:scale-105 flex flex-col items-center gap-2 disabled:transform-none`}
                    >
                      <Users size={32} />
                      <span className="font-bold">עזרת קהל</span>
                    </button>

                    <button
                      onClick={usePhoneFriend}
                      disabled={usedLifelines.includes('phone') || showResult}
                      className={`${
                        usedLifelines.includes('phone')
                          ? 'bg-gray-600 cursor-not-allowed opacity-50'
                          : 'bg-purple-600 hover:bg-purple-700'
                      } text-white p-4 rounded-xl transition-all transform hover:scale-105 flex flex-col items-center gap-2 disabled:transform-none`}
                    >
                      <Phone size={32} />
                      <span className="font-bold">חבר טלפוני</span>
                    </button>

                    <button
                      onClick={useSwapQuestion}
                      disabled={usedLifelines.includes('swap') || showResult}
                      className={`${
                        usedLifelines.includes('swap')
                          ? 'bg-gray-600 cursor-not-allowed opacity-50'
                          : 'bg-orange-600 hover:bg-orange-700'
                      } text-white p-4 rounded-xl transition-all transform hover:scale-105 flex flex-col items-center gap-2 disabled:transform-none`}
                    >
                      <Shuffle size={32} />
                      <span className="font-bold">החלפת שאלה</span>
                    </button>
                  </div>
                </div>

                {showAudienceHelp && (
                  <div className="bg-white/10 backdrop-blur-lg rounded-2xl p-6 border border-white/20">
                    <h3 className="text-xl font-bold text-white mb-4">תוצאות הקהל</h3>
                    <div className="space-y-6">
                      {audienceData.map((percentage, idx) => {
                        if (fiftyFiftyRemoved.includes(idx + 1)) return null;

                        return (
                          <div key={idx} className="space-y-2">
                            <div className="flex items-center gap-3">
                              <div className="text-white font-bold text-lg min-w-[32px]">{getHebrewLetter(idx + 1)}</div>
                              <div className="flex-1">
                                <div className="bg-gray-700/50 rounded-lg h-8 relative overflow-hidden">
                                  <div
                                    className="bg-gradient-to-r from-blue-500 to-blue-400 h-full rounded-lg transition-all duration-1000 ease-out flex items-center justify-end pr-3"
                                    style={{ width: `${percentage}%` }}
                                  >
                                    <span className="text-white font-bold text-sm">{percentage}%</span>
                                  </div>
                                </div>
                              </div>
                            </div>
                          </div>
                        );
                      })}
                    </div>
                  </div>
                )}

                {showPhoneFriend && (
                  <div className="bg-white/10 backdrop-blur-lg rounded-2xl p-6 border border-white/20">
                    <div className="flex justify-between items-center mb-4">
                      <h3 className="text-xl font-bold text-white">חבר טלפוני</h3>
                      <div className="text-2xl font-bold text-yellow-400">{phoneTimer}s</div>
                    </div>
                    <p className="text-white text-lg mb-2">החבר אומר:</p>
                    <p className="text-yellow-300 text-xl font-bold">
                      "אני חושב שהתשובה היא: {friendAnswer}"
                    </p>
                  </div>
                )}
              </>
            )}
          </div>

          <div className="lg:col-span-1">
            <div className="bg-white/10 backdrop-blur-lg rounded-2xl p-6 border border-white/20 sticky top-4">
              <h3 className="text-xl font-bold text-white mb-4 text-center">המעלית</h3>
              <div className="space-y-2">
                {PRIZE_LADDER.map((prize) => (
                  <div
                    key={prize.level}
                    className={`p-3 rounded-lg text-center transition-all ${
                      prize.level === currentLevel
                        ? 'bg-gradient-to-r from-yellow-500 to-orange-500 text-black font-bold scale-110 shadow-lg'
                        : prize.isSafetyNet
                        ? 'bg-white/20 text-white font-bold border-2 border-white'
                        : 'bg-white/5 text-white/70'
                    }`}
                    style={{ unicodeBidi: 'plaintext' }}
                  >
                    {prize.label}
                  </div>
                ))}
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
