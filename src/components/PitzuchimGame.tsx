import React, { useState, useEffect } from 'react';
import { Trophy, Home, X, Brain, Check } from 'lucide-react';
import { supabase } from '../lib/supabase';
import { getCurrentUserId } from '../lib/auth';
import type { Question } from '../types';
import { VideoPlayer } from './VideoPlayer';

type TileState = 'empty' | 'green' | 'red' | 'black';
type GamePhase = 'difficulty' | 'playing' | 'ended';
type Turn = 'player' | 'computer';
type Difficulty = 'easy' | 'medium' | 'hard';

interface Tile {
  id: number;
  state: TileState;
}

interface GameState {
  tiles: Tile[];
  playerScore: number;
  computerScore: number;
  turn: Turn;
  phase: GamePhase;
  difficulty: Difficulty | null;
  currentQuestion: Question | null;
  selectedTile: number | null;
  tileSelectedBy: 'player' | 'computer' | null;
  showQuestion: boolean;
  computerThinking: boolean;
  computerSelectingTile: boolean;
  disabledAnswers: number[];
  winner: 'player' | 'computer' | 'tie' | null;
  winningLine: number[] | null;
  selectedAnswer: number | null;
  showFeedback: boolean;
  isCorrectAnswer: boolean;
  computerWrongAnswer: number | null;
  playerWrongAnswer: number | null;
}

const DIFFICULTIES = {
  easy: { label: 'קל', accuracy: 0.4, color: 'bg-green-500' },
  medium: { label: 'בינוני', accuracy: 0.65, color: 'bg-yellow-500' },
  hard: { label: 'קשה', accuracy: 0.85, color: 'bg-red-500' },
};

export default function PitzuchimGame({ onBack }: { onBack: () => void }) {
  const [gameState, setGameState] = useState<GameState>({
    tiles: Array.from({ length: 36 }, (_, i) => ({ id: i + 1, state: 'empty' })),
    playerScore: 0,
    computerScore: 0,
    turn: 'player',
    phase: 'difficulty',
    difficulty: null,
    currentQuestion: null,
    selectedTile: null,
    tileSelectedBy: null,
    showQuestion: false,
    computerThinking: false,
    computerSelectingTile: false,
    disabledAnswers: [],
    winner: null,
    winningLine: null,
    selectedAnswer: null,
    showFeedback: false,
    isCorrectAnswer: false,
    computerWrongAnswer: null,
    playerWrongAnswer: null,
  });

  const [showExitConfirm, setShowExitConfirm] = useState(false);
  const [allQuestions, setAllQuestions] = useState<Question[]>([]);

  useEffect(() => {
    loadQuestions();
  }, []);

  useEffect(() => {
    if (gameState.turn === 'computer' && gameState.phase === 'playing' && !gameState.showQuestion) {
      setTimeout(() => computerTurn(), 1000);
    }
  }, [gameState.turn, gameState.phase, gameState.showQuestion]);

  useEffect(() => {
    if (allQuestions.length > 0) {
      preloadImages();
    }
  }, [allQuestions]);

  const preloadImages = () => {
    allQuestions.forEach(question => {
      if (question.image_url) {
        const img = new Image();
        img.src = question.image_url;
      }
    });
  };

  const loadQuestions = async () => {
    const { data, error } = await supabase
      .from('questions')
      .select('*')
      .limit(500);

    if (!error && data) {
      setAllQuestions(data);
    }
  };

  const selectDifficulty = (diff: Difficulty) => {
    setGameState(prev => ({
      ...prev,
      difficulty: diff,
      phase: 'playing',
    }));
  };

  const getRandomQuestion = (): Question | null => {
    if (allQuestions.length === 0) return null;
    const randomIndex = Math.floor(Math.random() * allQuestions.length);
    return allQuestions[randomIndex];
  };

  const checkWinningCondition = (tiles: Tile[]): { winner: 'player' | 'computer' | null; line: number[] | null } => {
    const lines: number[][] = [
      ...Array.from({ length: 6 }, (_, i) => Array.from({ length: 6 }, (_, j) => i * 6 + j)),
      ...Array.from({ length: 6 }, (_, i) => Array.from({ length: 6 }, (_, j) => j * 6 + i)),
    ];

    for (const line of lines) {
      const colors = line.map(idx => tiles[idx].state);
      if (colors.every(c => c === 'green')) {
        return { winner: 'player', line };
      }
      if (colors.every(c => c === 'red')) {
        return { winner: 'computer', line };
      }
    }

    return { winner: null, line: null };
  };

  const getStrategicTile = (tiles: Tile[]): number => {
    const lines: number[][] = [
      ...Array.from({ length: 6 }, (_, i) => Array.from({ length: 6 }, (_, j) => i * 6 + j)),
      ...Array.from({ length: 6 }, (_, i) => Array.from({ length: 6 }, (_, j) => j * 6 + i)),
    ];

    for (const line of lines) {
      const states = line.map(idx => tiles[idx].state);
      const redCount = states.filter(s => s === 'red').length;
      const emptyCount = states.filter(s => s === 'empty').length;
      const greenCount = states.filter(s => s === 'green').length;

      if (redCount === 5 && emptyCount === 1) {
        return line[states.indexOf('empty')];
      }
    }

    for (const line of lines) {
      const states = line.map(idx => tiles[idx].state);
      const greenCount = states.filter(s => s === 'green').length;
      const emptyCount = states.filter(s => s === 'empty').length;

      if (greenCount === 5 && emptyCount === 1) {
        return line[states.indexOf('empty')];
      }
    }

    for (const line of lines) {
      const states = line.map(idx => tiles[idx].state);
      const redCount = states.filter(s => s === 'red').length;
      const emptyCount = states.filter(s => s === 'empty').length;

      if (redCount === 4 && emptyCount > 0) {
        const emptyIdx = states.findIndex(s => s === 'empty');
        if (emptyIdx !== -1) return line[emptyIdx];
      }
    }

    for (const line of lines) {
      const states = line.map(idx => tiles[idx].state);
      const greenCount = states.filter(s => s === 'green').length;
      const emptyCount = states.filter(s => s === 'empty').length;

      if (greenCount === 4 && emptyCount > 0) {
        const emptyIdx = states.findIndex(s => s === 'empty');
        if (emptyIdx !== -1) return line[emptyIdx];
      }
    }

    for (const line of lines) {
      const states = line.map(idx => tiles[idx].state);
      const redCount = states.filter(s => s === 'red').length;
      const emptyCount = states.filter(s => s === 'empty').length;

      if (redCount >= 3 && emptyCount > 0) {
        const emptyIdx = states.findIndex(s => s === 'empty');
        if (emptyIdx !== -1) return line[emptyIdx];
      }
    }

    for (const line of lines) {
      const states = line.map(idx => tiles[idx].state);
      const greenCount = states.filter(s => s === 'green').length;
      const emptyCount = states.filter(s => s === 'empty').length;

      if (greenCount >= 3 && emptyCount > 0) {
        const emptyIdx = states.findIndex(s => s === 'empty');
        if (emptyIdx !== -1) return line[emptyIdx];
      }
    }

    const emptyTiles = tiles.filter(t => t.state === 'empty');
    if (emptyTiles.length > 0) {
      return emptyTiles[Math.floor(Math.random() * emptyTiles.length)].id - 1;
    }

    return 0;
  };

  const handleTileClick = (tileIndex: number) => {
    if (gameState.tiles[tileIndex].state !== 'empty' || gameState.turn !== 'player' || gameState.showQuestion) {
      return;
    }

    const question = getRandomQuestion();
    if (!question) return;

    setGameState(prev => ({
      ...prev,
      selectedTile: tileIndex,
      tileSelectedBy: 'player',
      currentQuestion: question,
      showQuestion: true,
      disabledAnswers: [],
    }));
  };

  const saveAnswer = async (questionId: string, topicId: number, selectedAnswer: number, isCorrect: boolean) => {
    try {
      const userId = await getCurrentUserId();
      if (userId) {
        await supabase.from('user_answers').insert({
          user_id: userId,
          question_id: questionId,
          topic_id: topicId,
          selected_answer: selectedAnswer + 1,
          is_correct: isCorrect,
        });
      }
    } catch (error) {
      console.error('Error saving answer:', error);
    }
  };

  const handleAnswer = async (answerIndex: number) => {
    if (!gameState.currentQuestion || gameState.showFeedback) return;

    const isCorrect = (answerIndex + 1) === gameState.currentQuestion.correct_answer;

    setGameState(prev => ({
      ...prev,
      selectedAnswer: answerIndex,
      showFeedback: true,
      isCorrectAnswer: isCorrect,
    }));

    await saveAnswer(gameState.currentQuestion.id, gameState.currentQuestion.topic_id, answerIndex, isCorrect);
  };

  const proceedAfterAnswer = (isCorrect: boolean) => {
    if (gameState.turn === 'player') {
      if (isCorrect) {
        const newTiles = [...gameState.tiles];
        newTiles[gameState.selectedTile!].state = 'green';
        const newScore = gameState.playerScore + 10;

        const { winner, line } = checkWinningCondition(newTiles);
        if (winner === 'player') {
          setGameState(prev => ({
            ...prev,
            tiles: newTiles,
            playerScore: newScore + 100,
            showQuestion: false,
            phase: 'ended',
            winner: 'player',
            winningLine: line,
          }));
          return;
        }

        const allFilled = newTiles.every(t => t.state !== 'empty');
        if (allFilled) {
          const finalWinner = newScore > gameState.computerScore ? 'player' :
                            newScore < gameState.computerScore ? 'computer' : 'tie';
          setGameState(prev => ({
            ...prev,
            tiles: newTiles,
            playerScore: newScore,
            showQuestion: false,
            phase: 'ended',
            winner: finalWinner,
          }));
          return;
        }

        const nextTurn = gameState.tileSelectedBy === 'computer' ? 'player' : 'computer';
        setGameState(prev => ({
          ...prev,
          tiles: newTiles,
          playerScore: newScore,
          showQuestion: false,
          turn: nextTurn,
          currentQuestion: null,
          selectedTile: null,
          tileSelectedBy: null,
          selectedAnswer: null,
          showFeedback: false,
          isCorrectAnswer: false,
          disabledAnswers: [],
          computerWrongAnswer: null,
          playerWrongAnswer: null,
        }));
      } else {
        if (gameState.tileSelectedBy === 'computer') {
          const newTiles = [...gameState.tiles];
          newTiles[gameState.selectedTile!].state = 'black';

          const allFilled = newTiles.every(t => t.state !== 'empty');
          if (allFilled) {
            const finalWinner = gameState.playerScore > gameState.computerScore ? 'player' :
                              gameState.playerScore < gameState.computerScore ? 'computer' : 'tie';
            setGameState(prev => ({
              ...prev,
              tiles: newTiles,
              showQuestion: false,
              phase: 'ended',
              winner: finalWinner,
            }));
            return;
          }

          setGameState(prev => ({
            ...prev,
            tiles: newTiles,
            showQuestion: false,
            turn: 'player',
            currentQuestion: null,
            selectedTile: null,
            tileSelectedBy: null,
            selectedAnswer: null,
            showFeedback: false,
            isCorrectAnswer: false,
            disabledAnswers: [],
            computerWrongAnswer: null,
            playerWrongAnswer: null,
          }));
        } else {
          const playerAnswer = gameState.selectedAnswer!;
          setGameState(prev => ({
            ...prev,
            turn: 'computer',
            selectedAnswer: null,
            showFeedback: false,
            isCorrectAnswer: false,
            disabledAnswers: [...prev.disabledAnswers, playerAnswer],
            playerWrongAnswer: playerAnswer,
            computerThinking: true,
          }));

          setTimeout(() => {
            const accuracy = DIFFICULTIES[gameState.difficulty!].accuracy;
            const isComputerCorrect = Math.random() < accuracy;

            const newDisabledAnswers = [...gameState.disabledAnswers, gameState.selectedAnswer!];
            const availableAnswers = [0, 1, 2, 3].filter(i => !newDisabledAnswers.includes(i));
            let computerAnswer: number;

            if (isComputerCorrect) {
              computerAnswer = gameState.currentQuestion!.correct_answer - 1;
            } else {
              const wrongAnswers = availableAnswers.filter(i => (i + 1) !== gameState.currentQuestion!.correct_answer);
              computerAnswer = wrongAnswers.length > 0
                ? wrongAnswers[Math.floor(Math.random() * wrongAnswers.length)]
                : availableAnswers[0];
            }

            setGameState(prev => ({
              ...prev,
              selectedAnswer: computerAnswer,
              showFeedback: true,
              isCorrectAnswer: isComputerCorrect,
              computerThinking: false,
            }));
          }, 5000);
        }
      }
    } else {
      if (isCorrect) {
        const newTiles = [...gameState.tiles];
        newTiles[gameState.selectedTile!].state = 'red';
        const newScore = gameState.computerScore + 10;

        const { winner, line } = checkWinningCondition(newTiles);
        if (winner === 'computer') {
          setGameState(prev => ({
            ...prev,
            tiles: newTiles,
            computerScore: newScore + 100,
            showQuestion: false,
            phase: 'ended',
            winner: 'computer',
            winningLine: line,
          }));
          return;
        }

        const allFilled = newTiles.every(t => t.state !== 'empty');
        if (allFilled) {
          const finalWinner = gameState.playerScore > newScore ? 'player' :
                            gameState.playerScore < newScore ? 'computer' : 'tie';
          setGameState(prev => ({
            ...prev,
            tiles: newTiles,
            computerScore: newScore,
            showQuestion: false,
            phase: 'ended',
            winner: finalWinner,
          }));
          return;
        }

        const nextTurn = gameState.tileSelectedBy === 'player' ? 'computer' : 'player';
        setGameState(prev => ({
          ...prev,
          tiles: newTiles,
          computerScore: newScore,
          showQuestion: false,
          turn: nextTurn,
          currentQuestion: null,
          selectedTile: null,
          tileSelectedBy: null,
          selectedAnswer: null,
          showFeedback: false,
          isCorrectAnswer: false,
          disabledAnswers: [],
          computerWrongAnswer: null,
          playerWrongAnswer: null,
        }));
      } else {
        if (gameState.tileSelectedBy === 'player') {
          const newTiles = [...gameState.tiles];
          newTiles[gameState.selectedTile!].state = 'black';

          const allFilled = newTiles.every(t => t.state !== 'empty');
          if (allFilled) {
            const finalWinner = gameState.playerScore > gameState.computerScore ? 'player' :
                              gameState.playerScore < gameState.computerScore ? 'computer' : 'tie';
            setGameState(prev => ({
              ...prev,
              tiles: newTiles,
              showQuestion: false,
              phase: 'ended',
              winner: finalWinner,
            }));
            return;
          }

          setGameState(prev => ({
            ...prev,
            tiles: newTiles,
            showQuestion: false,
            turn: 'computer',
            currentQuestion: null,
            selectedTile: null,
            tileSelectedBy: null,
            selectedAnswer: null,
            showFeedback: false,
            isCorrectAnswer: false,
            disabledAnswers: [],
            computerWrongAnswer: null,
            playerWrongAnswer: null,
          }));
        } else {
          const computerAnswer = gameState.selectedAnswer!;
          setGameState(prev => ({
            ...prev,
            turn: 'player',
            selectedAnswer: null,
            showFeedback: false,
            isCorrectAnswer: false,
            disabledAnswers: [...prev.disabledAnswers, computerAnswer],
            computerWrongAnswer: computerAnswer,
          }));
        }
      }
    }
  };

  const computerTurn = () => {
    setGameState(prev => ({ ...prev, computerThinking: true }));

    setTimeout(() => {
      const tileIndex = getStrategicTile(gameState.tiles);
      const question = getRandomQuestion();
      if (!question) return;

      setGameState(prev => ({
        ...prev,
        selectedTile: tileIndex,
        tileSelectedBy: 'computer',
        currentQuestion: question,
        computerSelectingTile: true,
        computerThinking: false,
      }));

      setTimeout(() => {
        setGameState(prev => ({
          ...prev,
          showQuestion: true,
          computerSelectingTile: false,
          disabledAnswers: [],
        }));

        setTimeout(() => {
          const accuracy = DIFFICULTIES[gameState.difficulty!].accuracy;
          const isCorrect = Math.random() < accuracy;

          let computerAnswer: number;
          if (isCorrect) {
            computerAnswer = question.correct_answer - 1;
          } else {
            const wrongAnswers = [0, 1, 2, 3].filter(i => (i + 1) !== question.correct_answer);
            computerAnswer = wrongAnswers[Math.floor(Math.random() * wrongAnswers.length)];
          }

          setGameState(prev => ({
            ...prev,
            selectedAnswer: computerAnswer,
            showFeedback: true,
            isCorrectAnswer: isCorrect,
          }));
        }, 5000);
      }, 4000);
    }, 1000);
  };

  const handleContinueGame = () => {
    if (!gameState.selectedTile && gameState.selectedTile !== 0) return;

    proceedAfterAnswer(gameState.isCorrectAnswer);
  };

  const resetGame = () => {
    setGameState({
      tiles: Array.from({ length: 36 }, (_, i) => ({ id: i + 1, state: 'empty' })),
      playerScore: 0,
      computerScore: 0,
      turn: 'player',
      phase: 'difficulty',
      difficulty: null,
      currentQuestion: null,
      selectedTile: null,
      tileSelectedBy: null,
      showQuestion: false,
      computerThinking: false,
      computerSelectingTile: false,
      disabledAnswers: [],
      winner: null,
      winningLine: null,
      selectedAnswer: null,
      showFeedback: false,
      isCorrectAnswer: false,
      computerWrongAnswer: null,
      playerWrongAnswer: null,
    });
  };

  const handleBackClick = () => {
    if (gameState.phase === 'playing') {
      setShowExitConfirm(true);
    } else {
      onBack();
    }
  };

  if (gameState.phase === 'difficulty') {
    return (
      <div className="min-h-screen bg-gradient-to-br from-blue-900 via-purple-900 to-pink-900 p-6">
        <div className="max-w-4xl mx-auto">
          <button
            onClick={onBack}
            className="mb-6 flex items-center gap-2 text-white hover:text-gray-300 transition-colors"
          >
            <Home className="w-5 h-5" />
            <span>חזרה לתפריט הראשי</span>
          </button>

          <div className="bg-white/10 backdrop-blur-lg rounded-2xl p-12 text-center max-w-4xl mx-auto">
            <h1 className="text-5xl font-bold text-white mb-4">🎯 פיצוחים</h1>
            <p className="text-xl text-white/90 mb-12">בחר רמת קושי</p>

            <div className="flex flex-col md:flex-row gap-6 justify-center items-center max-w-2xl mx-auto">
              {Object.entries(DIFFICULTIES).map(([key, { label, color }]) => (
                <button
                  key={key}
                  onClick={() => selectDifficulty(key as Difficulty)}
                  className={`${color} hover:scale-105 transform transition-all p-10 rounded-xl text-white font-bold text-3xl shadow-xl w-full md:w-48 flex items-center justify-center`}
                >
                  {label}
                </button>
              ))}
            </div>
          </div>
        </div>
      </div>
    );
  }

  if (gameState.phase === 'ended') {
    return (
      <div className="min-h-screen bg-gradient-to-br from-blue-900 via-purple-900 to-pink-900 p-6 flex items-center justify-center">
        <div className="bg-white/10 backdrop-blur-lg rounded-2xl p-12 text-center max-w-2xl">
          {gameState.winner === 'player' ? (
            <>
              <Trophy className="w-32 h-32 text-yellow-400 mx-auto mb-6" />
              <h2 className="text-5xl font-bold text-white mb-4">כל הכבוד! ניצחת!</h2>
              <p className="text-3xl text-white/90 mb-2">הניקוד שלך: {gameState.playerScore}</p>
              <p className="text-2xl text-white/70">הניקוד של המחשב: {gameState.computerScore}</p>
            </>
          ) : gameState.winner === 'computer' ? (
            <>
              <Brain className="w-32 h-32 text-red-400 mx-auto mb-6" />
              <h2 className="text-5xl font-bold text-white mb-4">לא נורא, נסה שוב!</h2>
              <p className="text-3xl text-white/90 mb-2">הניקוד של המחשב: {gameState.computerScore}</p>
              <p className="text-2xl text-white/70">הניקוד שלך: {gameState.playerScore}</p>
            </>
          ) : (
            <>
              <div className="text-8xl mb-6">🤝</div>
              <h2 className="text-5xl font-bold text-white mb-4">המשחק הסתיים בשוויון!</h2>
              <p className="text-3xl text-white/90">שניכם קיבלתם: {gameState.playerScore} נקודות</p>
            </>
          )}

          <div className="flex flex-col gap-4 mt-12">
            <button
              onClick={resetGame}
              className="bg-green-500 hover:bg-green-600 text-white font-bold text-xl py-4 px-8 rounded-xl transition-colors flex items-center justify-center"
            >
              משחק חדש
            </button>
            <button
              onClick={onBack}
              className="bg-blue-500 hover:bg-blue-600 text-white font-bold text-xl py-4 px-8 rounded-xl transition-colors flex items-center justify-center gap-2"
            >
              <Home className="w-6 h-6" />
              חזרה לתפריט הראשי
            </button>
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-900 via-purple-900 to-pink-900 p-6">
      <div className="max-w-6xl mx-auto">
        <button
          onClick={handleBackClick}
          className="mb-4 flex items-center gap-2 text-white hover:text-gray-300 transition-colors"
        >
          <Home className="w-5 h-5" />
          <span>חזרה לתפריט הראשי</span>
        </button>

        <div className="bg-white/10 backdrop-blur-lg rounded-2xl p-6 mb-6">
          <div className="flex justify-between items-center text-2xl font-bold">
            <div className="text-green-400">אני: {gameState.playerScore}</div>
            <div className="text-red-400">מחשב: {gameState.computerScore}</div>
          </div>
          <div className="text-center mt-4 text-2xl font-bold">
            <span className={`${gameState.turn === 'player' ? 'text-green-400' : 'text-red-400'} animate-blink-glow`}>
              {gameState.turn === 'player' ? '🎯 התור שלך!' : '🤖 תור המחשב'}
            </span>
          </div>
        </div>

        {gameState.computerThinking && (
          <div className="bg-white/10 backdrop-blur-lg rounded-2xl p-8 mb-6 text-center">
            <Brain className="w-16 h-16 text-red-400 mx-auto mb-4 animate-pulse" />
            <p className="text-2xl text-white font-bold">המחשב חושב...</p>
          </div>
        )}

        <div className="grid grid-cols-6 gap-3 mb-6">
          {gameState.tiles.map((tile, index) => {
            const isWinningTile = gameState.winningLine?.includes(index);
            const isComputerSelecting = gameState.computerSelectingTile && gameState.selectedTile === index;
            const isComputerSelected = gameState.tileSelectedBy === 'computer' && gameState.selectedTile === index && gameState.showQuestion;
            return (
              <button
                key={tile.id}
                onClick={() => handleTileClick(index)}
                disabled={tile.state !== 'empty' || gameState.turn !== 'player' || gameState.showQuestion || gameState.computerSelectingTile}
                className={`
                  aspect-square rounded-xl text-2xl font-bold transition-all flex items-center justify-center
                  ${tile.state === 'empty' ? 'bg-white/20 hover:bg-white/30 text-white' : ''}
                  ${tile.state === 'green' ? 'bg-green-500 text-white' : ''}
                  ${tile.state === 'red' ? 'bg-red-500 text-white' : ''}
                  ${tile.state === 'black' ? 'bg-gray-800 text-white' : ''}
                  ${isWinningTile ? 'ring-4 ring-yellow-400 animate-pulse' : ''}
                  ${isComputerSelecting ? 'ring-8 ring-red-400 animate-pulse scale-110 bg-red-400' : ''}
                  ${isComputerSelected ? 'ring-4 ring-red-400 animate-pulse' : ''}
                  ${tile.state === 'empty' && gameState.turn === 'player' && !gameState.showQuestion && !gameState.computerSelectingTile ? 'cursor-pointer' : 'cursor-not-allowed'}
                  disabled:opacity-50
                `}
              >
                {tile.id}
              </button>
            );
          })}
        </div>

        {gameState.showQuestion && gameState.currentQuestion && (
          <div className="fixed inset-0 bg-black/70 backdrop-blur-sm flex items-center justify-center p-6 z-50">
            <div className="bg-white rounded-2xl p-8 max-w-3xl w-full max-h-[90vh] overflow-y-auto relative pb-24">
              <div className="flex justify-between items-start mb-6">
                <h3 className="text-2xl font-bold text-gray-800">שאלה #{gameState.selectedTile! + 1}</h3>
                <div className={`text-lg font-semibold ${gameState.turn === 'computer' ? 'text-red-600' : 'text-blue-600'} ${!gameState.computerThinking ? 'animate-blink-glow' : ''}`}>
                  {gameState.turn === 'player' ? 'התור שלך' : gameState.computerThinking ? '🤖 המחשב חושב...' : '🤖 תור המחשב'}
                </div>
              </div>

              <p className="text-xl text-gray-700 mb-8 leading-relaxed">
                {gameState.currentQuestion.question_text}
              </p>

              {gameState.currentQuestion.video_url && (
                <div className="mb-8">
                  <div className="aspect-video mb-2">
                    <VideoPlayer videoUrl={gameState.currentQuestion.video_url} />
                  </div>
                  <p className="text-sm text-gray-600 text-center">
                    צפו בסרטון לפני שעונים על השאלה
                  </p>
                </div>
              )}

              {gameState.currentQuestion.image_url && (
                <img
                  src={gameState.currentQuestion.image_url}
                  alt="תמונת שאלה"
                  className="w-full max-w-md mx-auto mb-8 rounded-xl"
                />
              )}

              <div className="space-y-4">
                {[0, 1, 2, 3].map((index) => {
                  const answerKey = `answer_${index + 1}` as keyof Question;
                  const answerText = gameState.currentQuestion[answerKey] as string;
                  const isDisabled = gameState.disabledAnswers.includes(index);
                  const isSelected = gameState.selectedAnswer === index;
                  const isCorrectAnswer = (index + 1) === gameState.currentQuestion.correct_answer;
                  const isComputerWrongAnswer = gameState.computerWrongAnswer === index;

                  let buttonClass = 'bg-blue-500 hover:bg-blue-600 text-white cursor-pointer shadow-lg hover:shadow-xl';
                  const isComputerTurn = gameState.turn === 'computer';
                  let showIcon = false;
                  let iconType: 'check' | 'x' | null = null;

                  if (isComputerWrongAnswer) {
                    buttonClass = 'bg-red-500 text-white cursor-not-allowed shadow-xl';
                    showIcon = true;
                    iconType = 'x';
                  } else if (isDisabled) {
                    buttonClass = 'bg-gray-300 text-gray-600 cursor-not-allowed opacity-50';
                  } else if (gameState.showFeedback && gameState.selectedAnswer !== null && gameState.turn === 'player') {
                    if (isSelected) {
                      buttonClass = gameState.isCorrectAnswer
                        ? 'bg-green-500 text-white cursor-not-allowed shadow-xl'
                        : 'bg-red-500 text-white cursor-not-allowed shadow-xl';
                      showIcon = true;
                      iconType = gameState.isCorrectAnswer ? 'check' : 'x';
                    } else if (isCorrectAnswer && !gameState.isCorrectAnswer && gameState.computerWrongAnswer !== null) {
                      buttonClass = 'bg-green-500 text-white cursor-not-allowed shadow-xl';
                      showIcon = true;
                      iconType = 'check';
                    } else {
                      buttonClass = 'bg-gray-300 text-gray-600 cursor-not-allowed opacity-50';
                    }
                  } else if (gameState.showFeedback && gameState.selectedAnswer !== null && gameState.turn === 'computer') {
                    if (isSelected) {
                      buttonClass = gameState.isCorrectAnswer
                        ? 'bg-green-500 text-white cursor-not-allowed shadow-xl'
                        : 'bg-red-500 text-white cursor-not-allowed shadow-xl';
                      showIcon = true;
                      iconType = gameState.isCorrectAnswer ? 'check' : 'x';
                    } else if (isCorrectAnswer && !gameState.isCorrectAnswer && gameState.playerWrongAnswer !== null && gameState.tileSelectedBy === 'player') {
                      buttonClass = 'bg-green-500 text-white cursor-not-allowed shadow-xl';
                      showIcon = true;
                      iconType = 'check';
                    } else {
                      buttonClass = 'bg-gray-300 text-gray-600 cursor-not-allowed opacity-50';
                    }
                  } else if (isComputerTurn) {
                    buttonClass = 'bg-gray-400 text-white cursor-not-allowed';
                  }

                  return (
                    <button
                      key={index}
                      onClick={() => handleAnswer(index)}
                      disabled={isDisabled || isComputerWrongAnswer || (gameState.showFeedback && gameState.computerWrongAnswer === null) || isComputerTurn}
                      className={`
                        w-full text-right p-6 rounded-xl font-semibold text-lg transition-all relative
                        ${buttonClass}
                      `}
                    >
                      <span className="block flex items-center justify-between">
                        <span>{answerText || `תשובה ${index + 1}`}</span>
                        {showIcon && iconType === 'check' && (
                          <span className="mr-3">
                            <Check className="w-7 h-7" />
                          </span>
                        )}
                        {showIcon && iconType === 'x' && (
                          <span className="mr-3">
                            <X className="w-7 h-7" />
                          </span>
                        )}
                      </span>
                    </button>
                  );
                })}
              </div>

              {gameState.showFeedback && !gameState.computerThinking && gameState.selectedAnswer !== null && (
                <div className="fixed bottom-0 left-0 right-0 bg-white border-t-4 border-blue-500 p-6 flex justify-center shadow-2xl">
                  <button
                    onClick={handleContinueGame}
                    className="bg-gradient-to-r from-blue-500 to-blue-600 hover:from-blue-600 hover:to-blue-700 text-white font-bold py-4 px-12 rounded-xl transition-all shadow-lg hover:shadow-xl text-xl"
                  >
                    המשך במשחק
                  </button>
                </div>
              )}

              {gameState.computerThinking && (
                <div className="mt-8 flex justify-center">
                  <div className="text-xl font-semibold text-gray-600 animate-pulse">
                    המחשב מעבד את השאלה...
                  </div>
                </div>
              )}
            </div>
          </div>
        )}

        {showExitConfirm && (
          <div className="fixed inset-0 bg-black/70 backdrop-blur-sm flex items-center justify-center p-6 z-50">
            <div className="bg-white rounded-2xl p-8 max-w-md w-full">
              <h3 className="text-2xl font-bold text-gray-800 mb-4 text-center">האם אתה בטוח?</h3>
              <p className="text-lg text-gray-600 mb-8 text-center">האם אתה בטוח שברצונך לצאת? ההתקדמות במשחק תאבד.</p>
              <div className="flex gap-4 justify-center">
                <button
                  onClick={() => {
                    setShowExitConfirm(false);
                    onBack();
                  }}
                  className="bg-red-500 hover:bg-red-600 text-white font-bold py-3 px-8 rounded-xl transition-colors"
                >
                  כן, צא
                </button>
                <button
                  onClick={() => setShowExitConfirm(false)}
                  className="bg-gray-500 hover:bg-gray-600 text-white font-bold py-3 px-8 rounded-xl transition-colors"
                >
                  ביטול
                </button>
              </div>
            </div>
          </div>
        )}
      </div>
    </div>
  );
}
