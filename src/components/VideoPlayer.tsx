import { useState } from 'react';
import { Loader2 } from 'lucide-react';
import { isYouTubeUrl, getYouTubeEmbedUrl } from '../lib/supabase';

interface VideoPlayerProps {
  videoUrl: string;
  className?: string;
}

export function VideoPlayer({ videoUrl, className = "w-full h-full rounded-lg" }: VideoPlayerProps) {
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(false);

  if (!videoUrl) return null;

  const isYouTube = isYouTubeUrl(videoUrl);

  if (isYouTube) {
    return (
      <div className="relative w-full h-full">
        {loading && (
          <div className="absolute inset-0 flex items-center justify-center bg-gray-100 rounded-lg">
            <Loader2 className="w-10 h-10 text-blue-600 animate-spin" />
          </div>
        )}
        <iframe
          src={getYouTubeEmbedUrl(videoUrl)}
          className={className}
          allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
          allowFullScreen
          playsInline={true}
          title="YouTube video player"
          onLoad={() => setLoading(false)}
        ></iframe>
      </div>
    );
  }

  return (
    <div className="relative w-full h-full">
      {loading && !error && (
        <div className="absolute inset-0 flex items-center justify-center bg-gray-100 rounded-lg z-10">
          <div className="text-center">
            <Loader2 className="w-10 h-10 text-blue-600 animate-spin mx-auto mb-2" />
            <p className="text-sm text-gray-600">טוען סרטון...</p>
          </div>
        </div>
      )}
      {error && (
        <div className="absolute inset-0 flex items-center justify-center bg-gray-100 rounded-lg z-10">
          <p className="text-sm text-red-600">שגיאה בטעינת הסרטון</p>
        </div>
      )}
      <video
        src={videoUrl}
        className={className}
        controls
        playsInline
        webkit-playsinline="true"
        controlsList="nodownload"
        preload="auto"
        crossOrigin="anonymous"
        onLoadedData={() => setLoading(false)}
        onError={() => {
          setLoading(false);
          setError(true);
        }}
        onCanPlay={() => setLoading(false)}
      >
        הדפדפן שלך אינו תומך בתג וידאו.
      </video>
    </div>
  );
}
