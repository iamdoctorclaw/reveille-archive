import { useState, useEffect } from 'react';
import { useAlarmStore } from '../store/alarmStore';
import { Quips } from '../content/quips';

export function AlarmRinging() {
  const { activeAlarm, currentSnoozeCount, snooze, startChallenge, dismissAlarm, recordWakeUp } = useAlarmStore();
  const [currentTime, setCurrentTime] = useState(new Date());
  const [quip, setQuip] = useState('');
  const [showQuip, setShowQuip] = useState(false);

  useEffect(() => {
    // Update time every second
    const timer = setInterval(() => setCurrentTime(new Date()), 1000);
    return () => clearInterval(timer);
  }, []);

  useEffect(() => {
    // Show initial quip
    const hour = new Date().getHours();
    setQuip(Quips.timeBasedGreeting(hour));
    setTimeout(() => setShowQuip(true), 500);

    // Play alarm sound (if we had one)
    // For now, use browser notification
    if ('Notification' in window && Notification.permission === 'granted') {
      new Notification('REVEILLE', {
        body: 'WAKE UP! Your future self is counting on you.',
        icon: '/alarm-icon.png',
        requireInteraction: true,
      });
    }

    // Vibrate if supported
    if ('vibrate' in navigator) {
      navigator.vibrate([500, 200, 500, 200, 500]);
    }
  }, []);

  const handleSnooze = () => {
    const newCount = currentSnoozeCount + 1;
    setQuip(Quips.snoozeRoast(newCount));
    recordWakeUp(true, false);
    
    setTimeout(() => {
      snooze();
    }, 1500);
  };

  const handleDismiss = () => {
    if (activeAlarm?.challengeType && activeAlarm.challengeType !== 'none') {
      startChallenge();
    } else {
      dismissAlarm(false);
    }
  };

  const formatTime = (date: Date) => {
    const h = date.getHours() % 12 || 12;
    const m = date.getMinutes().toString().padStart(2, '0');
    return `${h}:${m}`;
  };

  return (
    <div className="min-h-screen bg-black flex flex-col items-center justify-center relative overflow-hidden">
      {/* Pulsing background */}
      <div className="absolute inset-0 flex items-center justify-center">
        <div className="w-96 h-96 rounded-full bg-primary/20 animate-pulse" />
      </div>
      <div className="absolute inset-0 flex items-center justify-center">
        <div className="w-64 h-64 rounded-full bg-primary/30 animate-pulse delay-75" />
      </div>

      {/* Content */}
      <div className="relative z-10 text-center px-8">
        {/* Time */}
        <div className="text-8xl font-extralight mb-4">
          {formatTime(currentTime)}
        </div>

        {/* Label */}
        {activeAlarm && (
          <div className="text-xl text-primary tracking-widest uppercase mb-8">
            {activeAlarm.label}
          </div>
        )}

        {/* Quip */}
        <div className={`text-lg text-zinc-300 mb-12 transition-opacity duration-500 max-w-sm mx-auto
          ${showQuip ? 'opacity-100' : 'opacity-0'}`}>
          {quip}
        </div>

        {/* Snooze count warning */}
        {currentSnoozeCount > 0 && (
          <div className="mb-8 inline-block px-4 py-2 bg-red-500/20 rounded-full text-red-400 text-sm">
            Snoozes today: {currentSnoozeCount}
          </div>
        )}

        {/* Buttons */}
        <div className="flex gap-8 justify-center">
          <button
            type="button"
            onClick={handleSnooze}
            className="w-28 h-28 rounded-full bg-zinc-800 flex flex-col items-center justify-center
                       active:bg-zinc-700 transition-colors touch-manipulation select-none"
          >
            <span className="text-3xl">😴</span>
            <span className="text-sm mt-1">Snooze</span>
          </button>

          <button
            type="button"
            onClick={handleDismiss}
            className="w-28 h-28 rounded-full bg-primary flex flex-col items-center justify-center
                       active:bg-orange-400 transition-colors text-black touch-manipulation select-none"
          >
            <span className="text-3xl">☀️</span>
            <span className="text-sm mt-1">
              {activeAlarm?.challengeType !== 'none' ? 'Challenge' : "I'm Up"}
            </span>
          </button>
        </div>
      </div>
    </div>
  );
}
