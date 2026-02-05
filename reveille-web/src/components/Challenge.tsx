import { useState, useEffect, useRef } from 'react';
import { useAlarmStore } from '../store/alarmStore';
import type { ChallengeType } from '../store/alarmStore';
import { Quips } from '../content/quips';

interface ChallengeProps {
  challengeType: ChallengeType;
}

export function Challenge({ challengeType }: ChallengeProps) {
  const { completeChallenge } = useAlarmStore();
  const [introQuip, setIntroQuip] = useState('');
  const [showIntro, setShowIntro] = useState(true);

  useEffect(() => {
    setIntroQuip(Quips.challengeIntro(challengeType));
    const timer = setTimeout(() => setShowIntro(false), 3000);
    return () => clearTimeout(timer);
  }, [challengeType]);

  const renderChallenge = () => {
    switch (challengeType) {
      case 'math':
        return <MathChallenge onComplete={completeChallenge} />;
      case 'shake':
        return <ShakeChallenge onComplete={completeChallenge} />;
      case 'memory':
        return <MemoryChallenge onComplete={completeChallenge} />;
      default:
        return (
          <button type="button" onClick={completeChallenge} className="btn-primary touch-manipulation">
            Dismiss
          </button>
        );
    }
  };

  const getIcon = () => {
    switch (challengeType) {
      case 'math': return '🔢';
      case 'shake': return '📳';
      case 'memory': return '🧠';
      default: return '👆';
    }
  };

  const getName = () => {
    switch (challengeType) {
      case 'math': return 'MATH PROBLEM';
      case 'shake': return 'SHAKE PHONE';
      case 'memory': return 'MEMORY GAME';
      default: return 'CHALLENGE';
    }
  };

  return (
    <div className="min-h-screen bg-black flex flex-col items-center pt-16 px-4">
      {/* Header */}
      <div className="text-6xl mb-4">{getIcon()}</div>
      <h1 className="text-xl font-bold tracking-widest text-primary mb-4">
        {getName()}
      </h1>

      {/* Intro quip */}
      {showIntro && (
        <p className="text-zinc-400 text-center max-w-xs mb-8 transition-opacity">
          {introQuip}
        </p>
      )}

      {/* Challenge content */}
      <div className="flex-1 flex items-center justify-center w-full">
        {renderChallenge()}
      </div>
    </div>
  );
}

// Math Challenge
function MathChallenge({ onComplete }: { onComplete: () => void }) {
  const [problem, setProblem] = useState({ a: 0, b: 0, op: '+', answer: 0 });
  const [userAnswer, setUserAnswer] = useState('');
  const [isWrong, setIsWrong] = useState(false);
  const [wrongCount, setWrongCount] = useState(0);
  const inputRef = useRef<HTMLInputElement>(null);

  useEffect(() => {
    generateProblem();
    inputRef.current?.focus();
  }, []);

  const generateProblem = () => {
    const ops = ['+', '-', '×'];
    const op = ops[Math.floor(Math.random() * ops.length)];
    let a: number, b: number, answer: number;

    switch (op) {
      case '+':
        a = Math.floor(Math.random() * 41) + 10;
        b = Math.floor(Math.random() * 41) + 10;
        answer = a + b;
        break;
      case '-':
        a = Math.floor(Math.random() * 70) + 30;
        b = Math.floor(Math.random() * (a - 10)) + 10;
        answer = a - b;
        break;
      case '×':
        a = Math.floor(Math.random() * 11) + 2;
        b = Math.floor(Math.random() * 11) + 2;
        answer = a * b;
        break;
      default:
        a = 1; b = 1; answer = 2;
    }

    setProblem({ a, b, op, answer });
  };

  const checkAnswer = () => {
    const parsed = parseInt(userAnswer);
    if (parsed === problem.answer) {
      onComplete();
    } else {
      setIsWrong(true);
      setWrongCount(prev => prev + 1);
      setUserAnswer('');
      setTimeout(() => setIsWrong(false), 500);
    }
  };

  return (
    <div className="text-center">
      {/* Problem display */}
      <div className="text-6xl font-light mb-8">
        {problem.a} {problem.op} {problem.b}
      </div>

      {/* Input */}
      <input
        ref={inputRef}
        type="number"
        value={userAnswer}
        onChange={(e) => setUserAnswer(e.target.value)}
        onKeyDown={(e) => e.key === 'Enter' && checkAnswer()}
        className={`w-32 text-4xl text-center p-4 rounded-xl bg-zinc-800 
          ${isWrong ? 'bg-red-500/30 animate-shake' : ''}`}
        placeholder="?"
      />

      {/* Hint */}
      {wrongCount > 2 && (
        <p className="text-zinc-500 text-sm mt-4">
          Hint: between {problem.answer - 10} and {problem.answer + 10}
        </p>
      )}

      {/* Submit */}
      <button type="button" onClick={checkAnswer} className="btn-primary mt-8 touch-manipulation">
        Submit
      </button>
    </div>
  );
}

// Shake Challenge
function ShakeChallenge({ onComplete }: { onComplete: () => void }) {
  const [shakeCount, setShakeCount] = useState(0);
  const targetShakes = 30;
  const lastShake = useRef<number>(0);

  useEffect(() => {
    const handleMotion = (event: DeviceMotionEvent) => {
      const acc = event.accelerationIncludingGravity;
      if (!acc) return;

      const magnitude = Math.sqrt(
        (acc.x || 0) ** 2 + (acc.y || 0) ** 2 + (acc.z || 0) ** 2
      );

      const now = Date.now();
      if (magnitude > 15 && now - lastShake.current > 200) {
        lastShake.current = now;
        setShakeCount(prev => {
          const newCount = prev + 1;
          if (newCount >= targetShakes) {
            onComplete();
          }
          return newCount;
        });
      }
    };

    // Request permission on iOS
    if (typeof (DeviceMotionEvent as any).requestPermission === 'function') {
      (DeviceMotionEvent as any).requestPermission()
        .then((response: string) => {
          if (response === 'granted') {
            window.addEventListener('devicemotion', handleMotion);
          }
        });
    } else {
      window.addEventListener('devicemotion', handleMotion);
    }

    return () => window.removeEventListener('devicemotion', handleMotion);
  }, [onComplete]);

  const progress = shakeCount / targetShakes;

  return (
    <div className="text-center">
      {/* Progress circle */}
      <div className="relative w-48 h-48 mx-auto mb-8">
        <svg className="w-full h-full -rotate-90">
          <circle
            cx="96" cy="96" r="88"
            fill="none"
            stroke="#27272a"
            strokeWidth="8"
          />
          <circle
            cx="96" cy="96" r="88"
            fill="none"
            stroke="#f97316"
            strokeWidth="8"
            strokeLinecap="round"
            strokeDasharray={2 * Math.PI * 88}
            strokeDashoffset={2 * Math.PI * 88 * (1 - progress)}
            className="transition-all duration-200"
          />
        </svg>
        <div className="absolute inset-0 flex flex-col items-center justify-center">
          <span className="text-5xl font-bold">{shakeCount}</span>
          <span className="text-zinc-400">/ {targetShakes}</span>
        </div>
      </div>

      <h2 className="text-primary font-bold tracking-widest">SHAKE YOUR PHONE</h2>
      <p className="text-zinc-500 text-sm mt-2">Move it like you mean it</p>

      {/* Dev button */}
      <button
        type="button"
        onClick={() => setShakeCount(prev => Math.min(prev + 5, targetShakes))}
        className="mt-8 text-zinc-600 text-sm touch-manipulation p-4"
      >
        Simulate shake (dev)
      </button>
    </div>
  );
}

// Memory Challenge
function MemoryChallenge({ onComplete }: { onComplete: () => void }) {
  const [pattern, setPattern] = useState<number[]>([]);
  const [userPattern, setUserPattern] = useState<number[]>([]);
  const [showingPattern, setShowingPattern] = useState(true);
  const [highlightedTile, setHighlightedTile] = useState<number | null>(null);

  const colors = ['#ef4444', '#3b82f6', '#22c55e', '#eab308'];

  useEffect(() => {
    // Generate random pattern
    const newPattern = Array.from({ length: 4 }, () => Math.floor(Math.random() * 4));
    setPattern(newPattern);
    playPattern(newPattern);
  }, []);

  const playPattern = async (p: number[]) => {
    setShowingPattern(true);
    for (let i = 0; i < p.length; i++) {
      await new Promise(r => setTimeout(r, 600));
      setHighlightedTile(p[i]);
      await new Promise(r => setTimeout(r, 400));
      setHighlightedTile(null);
    }
    await new Promise(r => setTimeout(r, 300));
    setShowingPattern(false);
  };

  const handleTileTap = (index: number) => {
    if (showingPattern) return;

    setHighlightedTile(index);
    setTimeout(() => setHighlightedTile(null), 200);

    const newUserPattern = [...userPattern, index];
    setUserPattern(newUserPattern);

    // Check if correct
    if (newUserPattern[newUserPattern.length - 1] !== pattern[newUserPattern.length - 1]) {
      // Wrong - reset
      setUserPattern([]);
      playPattern(pattern);
      return;
    }

    // Check if complete
    if (newUserPattern.length === pattern.length) {
      onComplete();
    }
  };

  return (
    <div className="text-center">
      <h2 className="text-primary font-bold tracking-widest mb-8">
        {showingPattern ? 'MEMORIZE' : 'REPEAT'}
      </h2>

      {/* Grid */}
      <div className="grid grid-cols-2 gap-3 w-64 mx-auto mb-8">
        {[0, 1, 2, 3].map((index) => (
          <button
            key={index}
            type="button"
            onClick={() => handleTileTap(index)}
            disabled={showingPattern}
            className="aspect-square rounded-xl transition-all duration-200 touch-manipulation"
            style={{
              backgroundColor: colors[index],
              opacity: highlightedTile === index ? 1 : 0.4,
              transform: highlightedTile === index ? 'scale(1.05)' : 'scale(1)',
              boxShadow: highlightedTile === index ? '0 0 20px ' + colors[index] : 'none',
            }}
          />
        ))}
      </div>

      {!showingPattern && (
        <p className="text-zinc-500">
          {userPattern.length} / {pattern.length}
        </p>
      )}
    </div>
  );
}
