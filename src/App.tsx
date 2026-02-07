import { useState, useEffect } from 'react';
import HomePage from './components/HomePage';
import TopicsList from './components/TopicsList';
import TopicPractice from './components/TopicPractice';
import ExamMode from './components/ExamMode';
import PersonalStatus from './components/PersonalStatus';
import VideoUploadManager from './components/VideoUploadManager';
import PitzuchimGame from './components/PitzuchimGame';
import MillionaireGame from './components/MillionaireGame';
import { Topic } from './lib/supabase';
import { adMobService } from './lib/admob';
import { ensureAuthenticated } from './lib/auth';

type AppMode = 'home' | 'topics' | 'topic-practice' | 'exam' | 'status' | 'pitzuchim' | 'millionaire' | 'admin';

function App() {
  const [mode, setMode] = useState<AppMode>('home');
  const [selectedTopic, setSelectedTopic] = useState<Topic | null>(null);
  const [adminClicks, setAdminClicks] = useState(0);
  const [statusRefreshKey, setStatusRefreshKey] = useState(0);

  useEffect(() => {
    const initApp = async () => {
      await ensureAuthenticated();
      await adMobService.initialize();
      await adMobService.showBanner();
    };

    initApp();

    return () => {
      adMobService.removeBanner();
    };
  }, []);

  function handleSelectMode(selectedMode: 'topics' | 'exam' | 'status' | 'pitzuchim' | 'millionaire') {
    if (selectedMode === 'topics') {
      setMode('topics');
    } else if (selectedMode === 'exam') {
      setMode('exam');
    } else if (selectedMode === 'status') {
      setStatusRefreshKey(prev => prev + 1);
      setMode('status');
    } else if (selectedMode === 'pitzuchim') {
      setMode('pitzuchim');
    } else if (selectedMode === 'millionaire') {
      setMode('millionaire');
    }
  }

  async function handleSelectTopic(topicId: number) {
    const { getTopic } = await import('./lib/supabase');
    const topic = await getTopic(topicId);
    if (topic) {
      setSelectedTopic(topic);
      setMode('topic-practice');
    }
  }

  function handleBackToHome() {
    setMode('home');
    setSelectedTopic(null);
    setAdminClicks(0);
  }

  function handleBackToTopics() {
    setMode('topics');
    setSelectedTopic(null);
  }

  function handleLogoClick() {
    setAdminClicks(prev => {
      const newCount = prev + 1;
      console.log('Admin clicks:', newCount);
      if (newCount >= 7) {
        console.log('Opening admin panel...');
        setMode('admin');
        return 0;
      }
      return newCount;
    });
  }

  if (mode === 'admin') {
    return <VideoUploadManager onBack={handleBackToHome} />;
  }

  if (mode === 'home') {
    return <HomePage onSelectMode={handleSelectMode} onLogoClick={handleLogoClick} />;
  }

  if (mode === 'topics') {
    return <TopicsList onBack={handleBackToHome} onSelectTopic={handleSelectTopic} />;
  }

  if (mode === 'topic-practice' && selectedTopic) {
    return (
      <TopicPractice
        topicId={selectedTopic.id}
        topicTitle={selectedTopic.title}
        videoUrl={selectedTopic.video_url}
        lessonImageUrl={selectedTopic.lesson_image_url}
        onBack={handleBackToTopics}
        onBackToHome={handleBackToHome}
      />
    );
  }

  if (mode === 'exam') {
    return <ExamMode onBack={handleBackToHome} />;
  }

  if (mode === 'status') {
    return <PersonalStatus key={statusRefreshKey} onBack={handleBackToHome} onBackToHome={handleBackToHome} />;
  }

  if (mode === 'pitzuchim') {
    return <PitzuchimGame onBack={handleBackToHome} />;
  }

  if (mode === 'millionaire') {
    return <MillionaireGame onBack={handleBackToHome} />;
  }

  return null;
}

export default App;
