import { BookOpen, FileText, User, Gamepad2, Trophy } from 'lucide-react';
import Footer from './Footer';

interface HomePageProps {
  onSelectMode: (mode: 'topics' | 'exam' | 'status' | 'pitzuchim' | 'millionaire') => void;
  onLogoClick?: () => void;
}

export default function HomePage({ onSelectMode, onLogoClick }: HomePageProps) {
  const handleClick = () => {
    console.log('Logo clicked!');
    if (onLogoClick) {
      onLogoClick();
    }
  };

  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-50 flex items-center justify-center p-4">
      <div className="max-w-4xl w-full">
        <div className="text-center mb-8 md:mb-12">
          <h1
            onClick={handleClick}
            className="text-3xl sm:text-4xl md:text-5xl font-bold text-gray-800 mb-3 md:mb-4 cursor-pointer select-none active:scale-95 transition-transform"
          >
            חינוך תעבורתי
          </h1>
          <p className="text-lg sm:text-xl text-gray-600">הכנה לבחינת התאוריה</p>
        </div>

        <div className="grid md:grid-cols-2 gap-6 mb-6">
          <button
            onClick={() => onSelectMode('topics')}
            className="bg-white rounded-2xl shadow-lg p-6 md:p-8 hover:shadow-xl transition-all duration-300 hover:scale-105 flex flex-col items-center gap-4 md:gap-6 border-2 border-transparent hover:border-blue-400"
          >
            <div className="bg-blue-100 p-4 md:p-6 rounded-full">
              <BookOpen className="w-12 h-12 md:w-16 md:h-16 text-blue-600" />
            </div>
            <div className="text-center w-full">
              <h2 className="text-xl md:text-2xl font-bold text-gray-800 mb-2 text-center">תרגול לפי נושאים</h2>
              <p className="text-sm md:text-base text-gray-600 text-center">23 נושאים עם סרטוני הסבר ושאלות תרגול</p>
            </div>
          </button>

          <button
            onClick={() => onSelectMode('exam')}
            className="bg-white rounded-2xl shadow-lg p-6 md:p-8 hover:shadow-xl transition-all duration-300 hover:scale-105 flex flex-col items-center gap-4 md:gap-6 border-2 border-transparent hover:border-green-400"
          >
            <div className="bg-green-100 p-4 md:p-6 rounded-full">
              <FileText className="w-12 h-12 md:w-16 md:h-16 text-green-600" />
            </div>
            <div className="text-center">
              <h2 className="text-xl md:text-2xl font-bold text-gray-800 mb-2">בחינות תאוריה לתרגול</h2>
              <p className="text-sm md:text-base text-gray-600">30 שאלות מעורבבות מכל הנושאים</p>
            </div>
          </button>
        </div>

        <div className="max-w-md mx-auto space-y-4">
          <button
            onClick={() => onSelectMode('pitzuchim')}
            className="w-full bg-gradient-to-r from-orange-500 to-red-500 rounded-2xl shadow-lg p-6 hover:shadow-xl transition-all duration-300 hover:scale-105 flex items-center justify-center gap-4 border-2 border-transparent hover:border-orange-400"
          >
            <div className="bg-white/20 p-3 rounded-full">
              <Gamepad2 className="w-8 h-8 text-white" />
            </div>
            <div className="text-center">
              <h2 className="text-xl md:text-2xl font-bold text-white">בואו לשחק פיצוחים</h2>
              <p className="text-sm text-white/90">משחק טריוויה מרתק נגד המחשב</p>
            </div>
          </button>

          <button
            onClick={() => onSelectMode('millionaire')}
            className="w-full bg-gradient-to-r from-yellow-500 via-yellow-600 to-amber-600 rounded-2xl shadow-lg p-6 hover:shadow-xl transition-all duration-300 hover:scale-105 flex items-center justify-center gap-4 border-2 border-transparent hover:border-yellow-400"
          >
            <div className="bg-white/20 p-3 rounded-full">
              <Trophy className="w-8 h-8 text-white" />
            </div>
            <div className="text-center">
              <h2 className="text-xl md:text-2xl font-bold text-white">מי רוצה להיות מיליונר</h2>
              <p className="text-sm text-white/90">ענה נכון על 15 שאלות וזכה במיליון!</p>
            </div>
          </button>

          <button
            onClick={() => onSelectMode('status')}
            className="w-full bg-gradient-to-r from-blue-600 to-cyan-600 rounded-2xl shadow-lg p-6 hover:shadow-xl transition-all duration-300 hover:scale-105 flex items-center justify-center gap-4 border-2 border-transparent hover:border-blue-400"
          >
            <div className="bg-white/20 p-3 rounded-full">
              <User className="w-8 h-8 text-white" />
            </div>
            <div className="text-center">
              <h2 className="text-xl md:text-2xl font-bold text-white">המצב האישי שלי</h2>
              <p className="text-sm text-white/90">צפה בהתקדמות ובמוכנות לבחינה</p>
            </div>
          </button>
        </div>

        <div className="mt-8 px-4">
          <p className="text-sm text-gray-600 leading-relaxed text-center">
            ברנקו וייס מרום הגליל
          </p>
          <p className="text-sm text-gray-600 leading-relaxed text-center mt-2">
            להערות והארות: <a href="mailto:riemoshe@gmail.com" className="text-blue-600 hover:underline">riemoshe@gmail.com</a>
          </p>
        </div>

        <Footer />
      </div>
    </div>
  );
}
