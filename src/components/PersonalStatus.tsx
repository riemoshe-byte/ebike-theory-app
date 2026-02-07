import { useState, useEffect } from 'react';
import { ArrowLeft, TrendingUp, TrendingDown, Minus, CheckCircle, AlertCircle, Home } from 'lucide-react';
import { supabase } from '../lib/supabase';
import Footer from './Footer';
import { ensureAuthenticated } from '../lib/auth';

interface TopicStatus {
  topicId: number;
  topicTitle: string;
  recentScore: number;
  previousScore: number;
  trend: 'up' | 'down' | 'stable';
  totalAnswered: number;
  isReady: boolean;
}

interface PersonalStatusProps {
  onBack: () => void;
  onBackToHome: () => void;
}

export default function PersonalStatus({ onBack, onBackToHome }: PersonalStatusProps) {
  const [topicStatuses, setTopicStatuses] = useState<TopicStatus[]>([]);
  const [loading, setLoading] = useState(true);
  const [overallReady, setOverallReady] = useState(false);
  const [averageScore, setAverageScore] = useState(0);

  useEffect(() => {
    loadPersonalStatus();
  }, []);

  async function loadPersonalStatus() {
    try {
      setLoading(true);

      const user = await ensureAuthenticated();
      const userId = user?.id;

      if (!userId) {
        setLoading(false);
        return;
      }

      const { data: topics } = await supabase
        .from('topics')
        .select('id, title')
        .order('id');

      if (!topics) {
        setLoading(false);
        return;
      }

      const statuses: TopicStatus[] = [];
      let readyCount = 0;
      let totalScore = 0;
      let topicsWithData = 0;

      for (const topic of topics) {
        const { data: answers } = await supabase
          .from('user_answers')
          .select('is_correct, created_at')
          .eq('topic_id', topic.id)
          .eq('user_id', userId)
          .order('created_at', { ascending: false });

        if (!answers || answers.length === 0) {
          continue;
        }

        const last20 = answers.slice(0, 20);
        const previous20 = answers.slice(20, 40);

        const recentScore = last20.length > 0
          ? (last20.filter(a => a.is_correct).length / last20.length) * 100
          : 0;

        const previousScore = previous20.length > 0
          ? (previous20.filter(a => a.is_correct).length / previous20.length) * 100
          : recentScore;

        let trend: 'up' | 'down' | 'stable' = 'stable';
        if (previous20.length > 0) {
          const diff = recentScore - previousScore;
          if (diff > 5) trend = 'up';
          else if (diff < -5) trend = 'down';
        }

        const isReady = last20.length >= 15 && recentScore >= 80;
        if (isReady) readyCount++;

        totalScore += recentScore;
        topicsWithData++;

        statuses.push({
          topicId: topic.id,
          topicTitle: topic.title,
          recentScore: Math.round(recentScore),
          previousScore: Math.round(previousScore),
          trend,
          totalAnswered: answers.length,
          isReady
        });
      }

      setTopicStatuses(statuses);
      setAverageScore(topicsWithData > 0 ? Math.round(totalScore / topicsWithData) : 0);
      setOverallReady(readyCount >= topics.length * 0.8);
      setLoading(false);
    } catch (error) {
      console.error('Error loading personal status:', error);
      setLoading(false);
    }
  }

  function getTrendIcon(trend: 'up' | 'down' | 'stable') {
    switch (trend) {
      case 'up':
        return <TrendingUp className="w-5 h-5 text-green-600" />;
      case 'down':
        return <TrendingDown className="w-5 h-5 text-red-600" />;
      case 'stable':
        return <Minus className="w-5 h-5 text-gray-600" />;
    }
  }

  function getTrendText(trend: 'up' | 'down' | 'stable') {
    switch (trend) {
      case 'up':
        return 'משתפר';
      case 'down':
        return 'יורד';
      case 'stable':
        return 'יציב';
    }
  }

  function getScoreColor(score: number) {
    if (score >= 80) return 'text-green-600';
    if (score >= 60) return 'text-yellow-600';
    return 'text-red-600';
  }

  if (loading) {
    return (
      <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-50 flex items-center justify-center">
        <div className="text-center">
          <div className="animate-spin rounded-full h-16 w-16 border-b-2 border-blue-600 mx-auto"></div>
          <p className="mt-4 text-gray-600">טוען את המצב האישי שלך...</p>
        </div>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-50">
      <div className="max-w-4xl mx-auto p-4 md:p-6">
        <div className="flex items-center justify-between mb-6">
          <button
            onClick={onBack}
            className="flex items-center gap-2 text-gray-600 hover:text-gray-800 transition-colors"
          >
            <ArrowLeft className="w-5 h-5" />
            <span>חזרה</span>
          </button>
          <button
            onClick={onBackToHome}
            className="flex items-center gap-2 text-gray-600 hover:text-gray-800 transition-colors"
          >
            <Home className="w-5 h-5" />
            <span>דף הבית</span>
          </button>
        </div>

        <div className="bg-white rounded-2xl shadow-lg p-6 md:p-8 mb-6">
          <h1 className="text-2xl md:text-3xl font-bold text-gray-800 text-center mb-6">
            המצב האישי שלי
          </h1>

          {topicStatuses.length === 0 ? (
            <div className="text-center py-8">
              <AlertCircle className="w-16 h-16 text-gray-400 mx-auto mb-4" />
              <p className="text-lg text-gray-600 mb-2">עדיין לא התחלת לתרגל</p>
              <p className="text-sm text-gray-500">ענה על שאלות כדי לראות את המצב האישי שלך</p>
            </div>
          ) : (
            <>
              <div className="bg-gradient-to-r from-blue-100 to-indigo-100 rounded-xl p-6 mb-6">
                <div className="flex items-center justify-between mb-4">
                  <div>
                    <h2 className="text-xl font-bold text-gray-800 mb-2">מצב כללי</h2>
                    <p className="text-3xl font-bold text-blue-600">{averageScore}%</p>
                    <p className="text-sm text-gray-600 mt-1">ממוצע הציונים האחרונים שלך</p>
                  </div>
                  <div className="text-center">
                    {overallReady ? (
                      <CheckCircle className="w-16 h-16 text-green-600 mx-auto mb-2" />
                    ) : (
                      <AlertCircle className="w-16 h-16 text-yellow-600 mx-auto mb-2" />
                    )}
                    <p className={`font-bold ${overallReady ? 'text-green-600' : 'text-yellow-600'}`}>
                      {overallReady ? 'מוכן לבחינה!' : 'עוד קצת תרגול'}
                    </p>
                  </div>
                </div>
              </div>

              <div className="space-y-4">
                <h3 className="text-lg font-bold text-gray-800 mb-3">פירוט לפי נושאים</h3>
                {topicStatuses.map((status) => (
                  <div
                    key={status.topicId}
                    className="bg-gray-50 rounded-xl p-4 hover:bg-gray-100 transition-colors"
                  >
                    <div className="flex items-center justify-between mb-2">
                      <h4 className="font-semibold text-gray-800">{status.topicTitle}</h4>
                      {status.isReady && (
                        <CheckCircle className="w-5 h-5 text-green-600" />
                      )}
                    </div>

                    <div className="flex items-center gap-4 text-sm">
                      <div className="flex items-center gap-2">
                        <span className="text-gray-600">ציון נוכחי:</span>
                        <span className={`font-bold text-lg ${getScoreColor(status.recentScore)}`}>
                          {status.recentScore}%
                        </span>
                      </div>

                      <div className="flex items-center gap-1">
                        {getTrendIcon(status.trend)}
                        <span className="text-gray-600">{getTrendText(status.trend)}</span>
                      </div>

                      <div className="text-gray-500">
                        ({status.totalAnswered} שאלות נענו)
                      </div>
                    </div>

                    {!status.isReady && status.totalAnswered >= 15 && (
                      <p className="text-xs text-gray-500 mt-2">
                        כדי להיות מוכן לנושא זה, צריך לענות על לפחות 15 שאלות עם ממוצע של 80%+
                      </p>
                    )}
                    {status.totalAnswered < 15 && (
                      <p className="text-xs text-gray-500 mt-2">
                        ענה על עוד {15 - status.totalAnswered} שאלות כדי לקבל הערכת מוכנות
                      </p>
                    )}
                  </div>
                ))}
              </div>

              <div className="mt-6 p-4 bg-blue-50 rounded-xl">
                <p className="text-sm text-gray-700">
                  <strong>שים לב:</strong> הציון מחושב על בסיס 20 השאלות האחרונות שלך בכל נושא,
                  כך שאם התחלת חלש אבל השתפרת - הציון ישקף את הידע הנוכחי שלך!
                </p>
              </div>
            </>
          )}
        </div>

        <Footer />
      </div>
    </div>
  );
}
