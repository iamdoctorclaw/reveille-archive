import { useAlarmStore } from '../store/alarmStore';
import { Quips } from '../content/quips';

export function Stats() {
  const { stats } = useAlarmStore();

  const snoozeRate = stats.totalWakeUps > 0
    ? (stats.totalSnoozes / stats.totalWakeUps) * 100
    : 0;

  const firstAlarmRate = stats.totalWakeUps > 0
    ? (stats.firstAlarmSuccesses / stats.totalWakeUps) * 100
    : 0;

  const getRank = (score: number) => {
    if (score < 20) return 'Civilian Sleeper';
    if (score < 40) return 'Drowsy Recruit';
    if (score < 60) return 'Functional Human';
    if (score < 80) return 'Morning Soldier';
    if (score < 95) return 'Rise Commander';
    return 'Legendary Early Bird';
  };

  const getScoreColor = (score: number) => {
    if (score < 30) return '#ef4444'; // red
    if (score < 60) return '#eab308'; // yellow
    if (score < 80) return '#22c55e'; // green
    return '#f97316'; // orange
  };

  const commentary = Quips.statsCommentary({
    snoozeRate,
    currentStreak: stats.currentStreak,
    disciplineScore: stats.disciplineScore,
    totalWakeUps: stats.totalWakeUps,
  });

  return (
    <div className="p-4">
      <h1 className="text-2xl font-bold mb-6">Stats</h1>

      {/* Discipline Score */}
      <div className="card mb-4">
        <p className="text-xs text-zinc-500 uppercase tracking-wider text-center mb-4">
          Discipline Score
        </p>
        
        <div className="relative w-40 h-40 mx-auto mb-4">
          <svg className="w-full h-full -rotate-90">
            <circle
              cx="80" cy="80" r="72"
              fill="none"
              stroke="#27272a"
              strokeWidth="10"
            />
            <circle
              cx="80" cy="80" r="72"
              fill="none"
              stroke={getScoreColor(stats.disciplineScore)}
              strokeWidth="10"
              strokeLinecap="round"
              strokeDasharray={2 * Math.PI * 72}
              strokeDashoffset={2 * Math.PI * 72 * (1 - stats.disciplineScore / 100)}
              className="transition-all duration-500"
            />
          </svg>
          <div className="absolute inset-0 flex flex-col items-center justify-center">
            <span className="text-4xl font-bold">{stats.disciplineScore}</span>
            <span className="text-zinc-500 text-sm">/ 100</span>
          </div>
        </div>

        <p 
          className="text-center font-semibold"
          style={{ color: getScoreColor(stats.disciplineScore) }}
        >
          {getRank(stats.disciplineScore)}
        </p>
      </div>

      {/* Quick stats grid */}
      <div className="grid grid-cols-2 gap-3 mb-4">
        <StatCard
          icon="☀️"
          value={stats.totalWakeUps.toString()}
          label="Wake-Ups"
          color="#f97316"
        />
        <StatCard
          icon="⚡"
          value={`${firstAlarmRate.toFixed(0)}%`}
          label="First Alarm"
          color="#22c55e"
        />
        <StatCard
          icon="😴"
          value={stats.totalSnoozes.toString()}
          label="Snoozes"
          color="#a855f7"
        />
        <StatCard
          icon="🧠"
          value={stats.challengesCompleted.toString()}
          label="Challenges"
          color="#3b82f6"
        />
      </div>

      {/* Streak */}
      <div className="card mb-4 flex justify-between items-center">
        <div>
          <p className="text-xs text-zinc-500 uppercase tracking-wider mb-1">
            Current Streak
          </p>
          <div className="flex items-baseline gap-2">
            <span className="text-4xl font-bold">{stats.currentStreak}</span>
            <span className="text-zinc-500">days</span>
          </div>
        </div>
        <div className="text-right">
          <p className="text-xs text-zinc-500 uppercase tracking-wider mb-1">
            Best
          </p>
          <span className="text-2xl font-bold text-primary">
            {stats.longestStreak}
          </span>
        </div>
      </div>

      {/* Commentary */}
      <div className="card">
        <p className="text-2xl mb-2">💬</p>
        <p className="italic text-zinc-300">{commentary}</p>
        <p className="text-right text-zinc-500 text-sm mt-2">— The Sergeant</p>
      </div>
    </div>
  );
}

function StatCard({
  icon,
  value,
  label,
  color,
}: {
  icon: string;
  value: string;
  label: string;
  color: string;
}) {
  return (
    <div className="card text-center">
      <span className="text-2xl">{icon}</span>
      <p className="text-2xl font-bold mt-2" style={{ color }}>{value}</p>
      <p className="text-xs text-zinc-500">{label}</p>
    </div>
  );
}
