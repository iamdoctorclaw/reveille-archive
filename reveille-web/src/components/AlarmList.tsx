import { useAlarmStore } from '../store/alarmStore';
import type { Alarm } from '../store/alarmStore';

interface AlarmListProps {
  onAddAlarm: () => void;
}

export function AlarmList({ onAddAlarm }: AlarmListProps) {
  const { alarms, toggleAlarm, deleteAlarm, triggerAlarm } = useAlarmStore();

  const sortedAlarms = [...alarms].sort((a, b) => {
    const aMin = a.hour * 60 + a.minute;
    const bMin = b.hour * 60 + b.minute;
    return aMin - bMin;
  });

  return (
    <div className="p-4">
      {/* Header */}
      <div className="flex justify-between items-center mb-6">
        <h1 className="text-3xl font-bold tracking-wider">REVEILLE</h1>
        <button
          type="button"
          onClick={onAddAlarm}
          className="w-14 h-14 rounded-full bg-primary text-black text-3xl font-bold
                     active:bg-orange-400 transition-colors touch-manipulation select-none"
        >
          +
        </button>
      </div>

      {/* Alarm list */}
      {sortedAlarms.length === 0 ? (
        <div className="text-center py-20">
          <div className="text-6xl mb-4">⏰</div>
          <h2 className="text-xl font-semibold mb-2">No Alarms Set</h2>
          <p className="text-zinc-400 mb-6">
            What, you planning to sleep forever?<br />
            Tap + to add an alarm.
          </p>
          <button type="button" onClick={onAddAlarm} className="btn-primary touch-manipulation">
            Add Alarm
          </button>
        </div>
      ) : (
        <div className="space-y-3">
          {sortedAlarms.map((alarm) => (
            <AlarmCard
              key={alarm.id}
              alarm={alarm}
              onToggle={() => toggleAlarm(alarm.id)}
              onDelete={() => deleteAlarm(alarm.id)}
              onTest={() => triggerAlarm(alarm)}
            />
          ))}
        </div>
      )}
    </div>
  );
}

function AlarmCard({
  alarm,
  onToggle,
  onDelete,
  onTest,
}: {
  alarm: Alarm;
  onToggle: () => void;
  onDelete: () => void;
  onTest: () => void;
}) {
  const formatTime = (hour: number, minute: number) => {
    const h = hour % 12 || 12;
    const m = minute.toString().padStart(2, '0');
    const period = hour < 12 ? 'AM' : 'PM';
    return { time: `${h}:${m}`, period };
  };

  const getRepeatText = (days: number[]) => {
    if (days.length === 0) return 'One time';
    if (days.length === 7) return 'Every day';
    const dayNames = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    const sorted = [...days].sort((a, b) => a - b);
    if (JSON.stringify(sorted) === JSON.stringify([1, 2, 3, 4, 5])) return 'Weekdays';
    if (JSON.stringify(sorted) === JSON.stringify([0, 6])) return 'Weekends';
    return sorted.map(d => dayNames[d]).join(', ');
  };

  const getChallengeIcon = (type: string) => {
    switch (type) {
      case 'math': return '🔢';
      case 'shake': return '📳';
      case 'memory': return '🧠';
      default: return '';
    }
  };

  const { time, period } = formatTime(alarm.hour, alarm.minute);

  return (
    <div className={`card flex items-center gap-4 ${!alarm.isEnabled ? 'opacity-50' : ''}`}>
      <div className="flex-1">
        <div className="flex items-baseline gap-2">
          <span className="text-5xl font-light">{time}</span>
          <span className="text-xl text-zinc-400">{period}</span>
        </div>
        <div className="flex items-center gap-2 mt-1">
          <span className="text-sm text-zinc-400">{alarm.label}</span>
          {alarm.challengeType !== 'none' && (
            <span className="text-sm">{getChallengeIcon(alarm.challengeType)}</span>
          )}
        </div>
        <div className="text-xs text-zinc-500 mt-1">
          {getRepeatText(alarm.repeatDays)}
        </div>
      </div>

      <div className="flex items-center gap-2">
        {/* Test button (dev) */}
        <button
          type="button"
          onClick={onTest}
          className="text-xs text-zinc-500 active:text-white px-3 py-2 touch-manipulation"
          title="Test alarm"
        >
          Test
        </button>

        {/* Toggle switch */}
        <button
          type="button"
          onClick={onToggle}
          className={`w-14 h-8 rounded-full transition-colors relative touch-manipulation
            ${alarm.isEnabled ? 'bg-primary' : 'bg-zinc-700'}`}
        >
          <div
            className={`absolute top-1 w-6 h-6 rounded-full bg-white transition-transform pointer-events-none
              ${alarm.isEnabled ? 'translate-x-7' : 'translate-x-1'}`}
          />
        </button>

        {/* Delete button */}
        <button
          type="button"
          onClick={onDelete}
          className="text-zinc-500 active:text-red-500 p-3 touch-manipulation"
        >
          🗑️
        </button>
      </div>
    </div>
  );
}

// Standard padStart used instead of custom polyfill
