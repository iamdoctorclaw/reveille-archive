import { useState } from 'react';
import { useAlarmStore } from '../store/alarmStore';
import type { ChallengeType } from '../store/alarmStore';

interface AddAlarmProps {
  onClose: () => void;
}

export function AddAlarm({ onClose }: AddAlarmProps) {
  const { addAlarm } = useAlarmStore();
  const [hour, setHour] = useState(7);
  const [minute, setMinute] = useState(0);
  const [label, setLabel] = useState('Alarm');
  const [selectedDays, setSelectedDays] = useState<number[]>([]);
  const [challengeType, setChallengeType] = useState<ChallengeType>('math');
  const [saving, setSaving] = useState(false);

  const days = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

  const toggleDay = (index: number) => {
    setSelectedDays(prev =>
      prev.includes(index)
        ? prev.filter(d => d !== index)
        : [...prev, index]
    );
  };

  const handleSave = () => {
    if (saving) return; // Prevent double-tap
    setSaving(true);
    
    console.log('Save clicked!', { hour, minute, label, challengeType });
    try {
      addAlarm({
        hour,
        minute,
        label,
        isEnabled: true,
        repeatDays: [...selectedDays].sort(),
        challengeType,
        soundName: 'default',
      });
      console.log('Alarm added, closing modal');
      onClose();
    } catch (err) {
      console.error('Error adding alarm:', err);
      setSaving(false);
    }
  };

  const challenges: { type: ChallengeType; name: string; desc: string; icon: string }[] = [
    { type: 'none', name: 'None', desc: 'Just tap to dismiss', icon: '👆' },
    { type: 'math', name: 'Math Problem', desc: 'Solve math to dismiss', icon: '🔢' },
    { type: 'shake', name: 'Shake Phone', desc: 'Shake to dismiss', icon: '📳' },
    { type: 'memory', name: 'Memory Game', desc: 'Pattern matching', icon: '🧠' },
  ];

  return (
    <div className="fixed inset-0 bg-black/90 z-50 flex flex-col">
      {/* Header */}
      <div className="flex justify-between items-center p-4 border-b border-zinc-800">
        <button 
          type="button"
          onClick={onClose}
          onTouchEnd={(e) => { e.preventDefault(); onClose(); }}
          className="text-zinc-400 hover:text-white px-4 py-3 min-w-[80px] touch-manipulation select-none"
        >
          Cancel
        </button>
        <h2 className="font-semibold">New Alarm</h2>
        <button 
          type="button"
          onClick={handleSave}
          onTouchEnd={(e) => { e.preventDefault(); handleSave(); }}
          disabled={saving}
          className={`font-semibold px-6 py-3 min-w-[80px] touch-manipulation select-none rounded-lg transition-all
            ${saving 
              ? 'bg-zinc-700 text-zinc-400' 
              : 'bg-primary text-black active:bg-orange-400'
            }`}
        >
          {saving ? 'Saving...' : 'Save'}
        </button>
      </div>

      <div className="flex-1 overflow-auto p-4 space-y-6">
        {/* Time picker */}
        <div className="flex justify-center items-center gap-4 py-8">
          <select
            value={hour}
            onChange={(e) => setHour(Number(e.target.value))}
            className="bg-zinc-800 text-5xl font-light p-4 rounded-xl appearance-none text-center w-24"
          >
            {Array.from({ length: 24 }, (_, i) => (
              <option key={i} value={i}>
                {i.toString().padStart(2, '0')}
              </option>
            ))}
          </select>
          <span className="text-5xl font-light">:</span>
          <select
            value={minute}
            onChange={(e) => setMinute(Number(e.target.value))}
            className="bg-zinc-800 text-5xl font-light p-4 rounded-xl appearance-none text-center w-24"
          >
            {Array.from({ length: 60 }, (_, i) => (
              <option key={i} value={i}>
                {i.toString().padStart(2, '0')}
              </option>
            ))}
          </select>
        </div>

        {/* Label */}
        <div>
          <label className="block text-xs text-zinc-500 uppercase tracking-wider mb-2">
            Label
          </label>
          <input
            type="text"
            value={label}
            onChange={(e) => setLabel(e.target.value)}
            className="w-full bg-zinc-800 rounded-xl p-4 text-white"
            placeholder="Alarm"
          />
        </div>

        {/* Repeat days */}
        <div>
          <label className="block text-xs text-zinc-500 uppercase tracking-wider mb-2">
            Repeat
          </label>
          <div className="flex justify-between gap-2">
            {days.map((day, index) => (
              <button
                key={index}
                type="button"
                onClick={() => toggleDay(index)}
                className={`w-11 h-11 rounded-full font-semibold transition-colors touch-manipulation
                  ${selectedDays.includes(index)
                    ? 'bg-primary text-black'
                    : 'bg-zinc-800 text-white'
                  }`}
              >
                {day}
              </button>
            ))}
          </div>
        </div>

        {/* Challenge type */}
        <div>
          <label className="block text-xs text-zinc-500 uppercase tracking-wider mb-2">
            Wake-Up Challenge
          </label>
          <div className="bg-zinc-800 rounded-xl overflow-hidden">
            {challenges.map((c) => (
              <button
                key={c.type}
                type="button"
                onClick={() => setChallengeType(c.type)}
                className={`w-full flex items-center gap-4 p-4 transition-colors touch-manipulation
                  ${challengeType === c.type ? 'bg-primary/10' : 'hover:bg-zinc-700'}`}
              >
                <span className="text-2xl">{c.icon}</span>
                <div className="flex-1 text-left">
                  <div className="font-medium">{c.name}</div>
                  <div className="text-sm text-zinc-400">{c.desc}</div>
                </div>
                {challengeType === c.type && (
                  <span className="text-primary text-xl">✓</span>
                )}
              </button>
            ))}
          </div>
        </div>

        {/* Big Save Button at bottom */}
        <button
          type="button"
          onClick={handleSave}
          onTouchEnd={(e) => { e.preventDefault(); handleSave(); }}
          disabled={saving}
          className={`w-full py-4 rounded-xl font-bold text-lg touch-manipulation select-none transition-all
            ${saving 
              ? 'bg-zinc-700 text-zinc-400' 
              : 'bg-primary text-black active:bg-orange-400'
            }`}
        >
          {saving ? 'Saving...' : 'Save Alarm'}
        </button>
      </div>
    </div>
  );
}
