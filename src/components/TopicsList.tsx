import { useEffect, useState } from 'react';
import { ArrowRight, Video } from 'lucide-react';
import { getTopics, Topic } from '../lib/supabase';
import Footer from './Footer';

interface TopicsListProps {
  onBack: () => void;
  onSelectTopic: (topicId: number) => void;
}

export default function TopicsList({ onBack, onSelectTopic }: TopicsListProps) {
  const [topics, setTopics] = useState<Topic[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    loadTopics();
  }, []);

  async function loadTopics() {
    try {
      const data = await getTopics();
      setTopics(data);
    } catch (error) {
      console.error('Error loading topics:', error);
    } finally {
      setLoading(false);
    }
  }

  if (loading) {
    return (
      <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-50 flex items-center justify-center p-4">
        <div className="text-xl md:text-2xl text-gray-600">טוען נושאים...</div>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-50 p-4">
      <div className="max-w-4xl mx-auto py-4 md:py-8">
        <button
          onClick={onBack}
          className="flex items-center gap-2 text-blue-600 hover:text-blue-700 mb-4 md:mb-6 transition-colors"
        >
          <ArrowRight className="w-5 h-5" />
          <span className="text-base md:text-lg">חזרה לתפריט הראשי</span>
        </button>

        <h1 className="text-2xl sm:text-3xl md:text-4xl font-bold text-gray-800 mb-6 md:mb-8 text-center">בחר נושא לתרגול</h1>

        <div className="grid gap-3 md:gap-4">
          {topics.map((topic) => (
            <button
              key={topic.id}
              onClick={() => onSelectTopic(topic.id)}
              className="bg-white rounded-xl shadow-md p-4 md:p-6 hover:shadow-lg transition-all duration-200 flex items-center justify-between group hover:bg-blue-50"
            >
              <div className="flex items-center gap-3 md:gap-4">
                <div className="bg-blue-100 text-blue-700 font-bold text-lg md:text-xl w-10 h-10 md:w-12 md:h-12 rounded-full flex items-center justify-center group-hover:bg-blue-200 transition-colors flex-shrink-0">
                  {topic.order_index}
                </div>
                <span className="text-base md:text-lg text-gray-800 text-right">{topic.title}</span>
              </div>
              {topic.video_url && (
                <Video className="w-5 h-5 md:w-6 md:h-6 text-blue-500 flex-shrink-0" />
              )}
            </button>
          ))}
        </div>

        <Footer />
      </div>
    </div>
  );
}
