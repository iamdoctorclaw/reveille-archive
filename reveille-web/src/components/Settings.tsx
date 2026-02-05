import { useState, useEffect } from 'react';

export function Settings() {
  const [personalityLevel, setPersonalityLevel] = useState(2);
  const [snoozeDuration, setSnoozeDuration] = useState(9);
  const [notificationsEnabled, setNotificationsEnabled] = useState(false);

  useEffect(() => {
    // Load settings from localStorage
    const saved = localStorage.getItem('reveille-settings');
    if (saved) {
      const parsed = JSON.parse(saved);
      setPersonalityLevel(parsed.personalityLevel ?? 2);
      setSnoozeDuration(parsed.snoozeDuration ?? 9);
    }

    // Check notification permission
    if ('Notification' in window) {
      setNotificationsEnabled(Notification.permission === 'granted');
    }
  }, []);

  useEffect(() => {
    // Save settings
    localStorage.setItem('reveille-settings', JSON.stringify({
      personalityLevel,
      snoozeDuration,
    }));
  }, [personalityLevel, snoozeDuration]);

  const requestNotifications = async () => {
    if ('Notification' in window) {
      const permission = await Notification.requestPermission();
      setNotificationsEnabled(permission === 'granted');
    }
  };

  const personalityNames = ['', 'Gentle', 'Moderate', 'Savage', 'Unhinged'];
  const personalityDescriptions = [
    '',
    'Encouraging with light teasing. The friendly version.',
    'Standard snark and mild roasts. The default experience.',
    'No mercy. Brutal honesty. You asked for it.',
    'Chaotic. Absurdist. Possibly concerning. Maximum chaos.',
  ];

  return (
    <div className="p-4">
      <h1 className="text-2xl font-bold mb-6">Settings</h1>

      {/* Personality */}
      <section className="mb-6">
        <h2 className="text-xs text-zinc-500 uppercase tracking-wider mb-3">
          Personality
        </h2>
        <div className="card">
          <div className="flex justify-between items-center mb-4">
            <span>Personality Level</span>
            <span className="text-primary">{personalityNames[personalityLevel]}</span>
          </div>
          <input
            type="range"
            min="1"
            max="4"
            value={personalityLevel}
            onChange={(e) => setPersonalityLevel(Number(e.target.value))}
            className="w-full accent-primary"
          />
          <p className="text-sm text-zinc-500 mt-3">
            {personalityDescriptions[personalityLevel]}
          </p>
        </div>
        <p className="text-xs text-zinc-600 mt-2 px-2">
          How savage do you want the Sergeant to be?
        </p>
      </section>

      {/* Alarm Settings */}
      <section className="mb-6">
        <h2 className="text-xs text-zinc-500 uppercase tracking-wider mb-3">
          Alarm Settings
        </h2>
        <div className="card space-y-4">
          <div className="flex justify-between items-center">
            <span>Snooze Duration</span>
            <select
              value={snoozeDuration}
              onChange={(e) => setSnoozeDuration(Number(e.target.value))}
              className="bg-zinc-800 rounded-lg px-3 py-2"
            >
              <option value={5}>5 min</option>
              <option value={9}>9 min</option>
              <option value={10}>10 min</option>
              <option value={15}>15 min</option>
            </select>
          </div>

          <div className="flex justify-between items-center">
            <span>Notifications</span>
            {notificationsEnabled ? (
              <span className="text-green-500">✓ Enabled</span>
            ) : (
              <button
                type="button"
                onClick={requestNotifications}
                className="text-primary px-4 py-2 touch-manipulation"
              >
                Enable
              </button>
            )}
          </div>
        </div>
      </section>

      {/* Premium */}
      <section className="mb-6">
        <h2 className="text-xs text-zinc-500 uppercase tracking-wider mb-3">
          Premium
        </h2>
        <div className="card space-y-4">
          <button className="w-full flex items-center gap-3 text-left">
            <span className="text-yellow-500">⭐</span>
            <span className="flex-1">Upgrade to Premium</span>
            <span className="text-zinc-500">→</span>
          </button>
          <button className="w-full text-left text-zinc-400">
            Restore Purchases
          </button>
        </div>
        <p className="text-xs text-zinc-600 mt-2 px-2">
          Unlock all personalities, challenges, and remove ads.
        </p>
      </section>

      {/* About */}
      <section className="mb-6">
        <h2 className="text-xs text-zinc-500 uppercase tracking-wider mb-3">
          About
        </h2>
        <div className="card space-y-4">
          <div className="flex justify-between">
            <span>Version</span>
            <span className="text-zinc-500">1.0.0</span>
          </div>
          <a href="#" className="flex justify-between items-center">
            <span>Privacy Policy</span>
            <span className="text-zinc-500">↗</span>
          </a>
          <a href="#" className="flex justify-between items-center">
            <span>Terms of Service</span>
            <span className="text-zinc-500">↗</span>
          </a>
        </div>
      </section>

      {/* Install PWA hint */}
      <section className="card bg-zinc-800/50 text-center">
        <p className="text-sm text-zinc-400">
          💡 Add to Home Screen for the best experience
        </p>
        <p className="text-xs text-zinc-500 mt-1">
          Tap Share → Add to Home Screen
        </p>
      </section>
    </div>
  );
}
