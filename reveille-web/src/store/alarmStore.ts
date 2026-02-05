import { create } from 'zustand';
import { persist } from 'zustand/middleware';

export type ChallengeType = 'none' | 'math' | 'shake' | 'memory';

export interface Alarm {
  id: string;
  hour: number;
  minute: number;
  label: string;
  isEnabled: boolean;
  repeatDays: number[]; // 0 = Sunday, 6 = Saturday
  challengeType: ChallengeType;
  soundName: string;
}

export interface UserStats {
  totalWakeUps: number;
  firstAlarmSuccesses: number;
  totalSnoozes: number;
  currentStreak: number;
  longestStreak: number;
  challengesCompleted: number;
  disciplineScore: number;
  lastWakeUp: string | null;
}

interface AlarmState {
  alarms: Alarm[];
  activeAlarm: Alarm | null;
  isRinging: boolean;
  currentSnoozeCount: number;
  showChallenge: boolean;
  stats: UserStats;
  
  // Actions
  addAlarm: (alarm: Omit<Alarm, 'id'>) => void;
  updateAlarm: (id: string, updates: Partial<Alarm>) => void;
  deleteAlarm: (id: string) => void;
  toggleAlarm: (id: string) => void;
  
  triggerAlarm: (alarm: Alarm) => void;
  snooze: () => void;
  startChallenge: () => void;
  completeChallenge: () => void;
  dismissAlarm: (snoozed: boolean) => void;
  
  recordWakeUp: (snoozed: boolean, firstAlarm: boolean) => void;
  recordChallengeCompleted: () => void;
}

const defaultStats: UserStats = {
  totalWakeUps: 0,
  firstAlarmSuccesses: 0,
  totalSnoozes: 0,
  currentStreak: 0,
  longestStreak: 0,
  challengesCompleted: 0,
  disciplineScore: 50,
  lastWakeUp: null,
};

export const useAlarmStore = create<AlarmState>()(
  persist(
    (set, get) => ({
      alarms: [],
      activeAlarm: null,
      isRinging: false,
      currentSnoozeCount: 0,
      showChallenge: false,
      stats: defaultStats,

      addAlarm: (alarmData) => {
        const alarm: Alarm = {
          ...alarmData,
          id: crypto.randomUUID(),
        };
        set((state) => ({ alarms: [...state.alarms, alarm] }));
      },

      updateAlarm: (id, updates) => {
        set((state) => ({
          alarms: state.alarms.map((a) =>
            a.id === id ? { ...a, ...updates } : a
          ),
        }));
      },

      deleteAlarm: (id) => {
        set((state) => ({
          alarms: state.alarms.filter((a) => a.id !== id),
        }));
      },

      toggleAlarm: (id) => {
        set((state) => ({
          alarms: state.alarms.map((a) =>
            a.id === id ? { ...a, isEnabled: !a.isEnabled } : a
          ),
        }));
      },

      triggerAlarm: (alarm) => {
        set({
          activeAlarm: alarm,
          isRinging: true,
          currentSnoozeCount: 0,
        });
      },

      snooze: () => {
        set((state) => ({
          currentSnoozeCount: state.currentSnoozeCount + 1,
          isRinging: false,
        }));
        // Schedule snooze notification (9 minutes)
        setTimeout(() => {
          const { activeAlarm } = get();
          if (activeAlarm) {
            set({ isRinging: true });
          }
        }, 9 * 60 * 1000);
      },

      startChallenge: () => {
        set({ showChallenge: true });
      },

      completeChallenge: () => {
        set({ showChallenge: false });
        get().dismissAlarm(false);
        get().recordChallengeCompleted();
      },

      dismissAlarm: (snoozed) => {
        const { currentSnoozeCount, recordWakeUp } = get();
        set({
          isRinging: false,
          activeAlarm: null,
          showChallenge: false,
          currentSnoozeCount: snoozed ? currentSnoozeCount : 0,
        });
        if (!snoozed) {
          recordWakeUp(false, currentSnoozeCount === 0);
        }
      },

      recordWakeUp: (snoozed, firstAlarm) => {
        set((state) => {
          const stats = { ...state.stats };
          stats.totalWakeUps++;
          
          if (snoozed) {
            stats.totalSnoozes++;
            stats.disciplineScore = Math.max(0, stats.disciplineScore - 5);
            stats.currentStreak = 0;
          } else {
            stats.disciplineScore = Math.min(100, stats.disciplineScore + 3);
            stats.currentStreak++;
            stats.longestStreak = Math.max(stats.longestStreak, stats.currentStreak);
          }
          
          if (firstAlarm) {
            stats.firstAlarmSuccesses++;
            stats.disciplineScore = Math.min(100, stats.disciplineScore + 2);
          }
          
          stats.lastWakeUp = new Date().toISOString();
          
          return { stats };
        });
      },

      recordChallengeCompleted: () => {
        set((state) => ({
          stats: {
            ...state.stats,
            challengesCompleted: state.stats.challengesCompleted + 1,
            disciplineScore: Math.min(100, state.stats.disciplineScore + 1),
          },
        }));
      },
    }),
    {
      name: 'reveille-storage',
    }
  )
);
