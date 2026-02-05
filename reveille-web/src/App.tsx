import { useState, useEffect } from 'react';
import { useAlarmStore } from './store/alarmStore';
import { AlarmList } from './components/AlarmList';
import { AlarmRinging } from './components/AlarmRinging';
import { Challenge } from './components/Challenge';
import { Stats } from './components/Stats';
import { Settings } from './components/Settings';
import { AddAlarm } from './components/AddAlarm';

type Tab = 'alarms' | 'stats' | 'settings';

function App() {
  const [currentTab, setCurrentTab] = useState<Tab>('alarms');
  const [showAddAlarm, setShowAddAlarm] = useState(false);
  const { isRinging, showChallenge, activeAlarm } = useAlarmStore();

  // Request notification permission on mount
  useEffect(() => {
    if ('Notification' in window && Notification.permission === 'default') {
      Notification.requestPermission();
    }
  }, []);

  // If alarm is ringing, show that view
  if (isRinging && activeAlarm) {
    return <AlarmRinging />;
  }

  // If challenge is active, show challenge view
  if (showChallenge && activeAlarm) {
    return <Challenge challengeType={activeAlarm.challengeType} />;
  }

  return (
    <div className="min-h-screen bg-black text-white flex flex-col">
      {/* Main content */}
      <main className="flex-1 overflow-auto pb-20">
        {currentTab === 'alarms' && (
          <AlarmList onAddAlarm={() => setShowAddAlarm(true)} />
        )}
        {currentTab === 'stats' && <Stats />}
        {currentTab === 'settings' && <Settings />}
      </main>

      {/* Bottom navigation */}
      <nav className="fixed bottom-0 left-0 right-0 bg-zinc-900 border-t border-zinc-800">
        <div className="flex justify-around py-2">
          <NavButton
            icon="⏰"
            label="Alarms"
            isActive={currentTab === 'alarms'}
            onClick={() => setCurrentTab('alarms')}
          />
          <NavButton
            icon="📊"
            label="Stats"
            isActive={currentTab === 'stats'}
            onClick={() => setCurrentTab('stats')}
          />
          <NavButton
            icon="⚙️"
            label="Settings"
            isActive={currentTab === 'settings'}
            onClick={() => setCurrentTab('settings')}
          />
        </div>
      </nav>

      {/* Add alarm modal */}
      {showAddAlarm && (
        <AddAlarm onClose={() => setShowAddAlarm(false)} />
      )}
    </div>
  );
}

function NavButton({ 
  icon, 
  label, 
  isActive, 
  onClick 
}: { 
  icon: string; 
  label: string; 
  isActive: boolean; 
  onClick: () => void;
}) {
  return (
    <button
      type="button"
      onClick={onClick}
      className={`flex flex-col items-center py-3 px-6 rounded-lg transition-colors touch-manipulation select-none
        ${isActive ? 'text-primary' : 'text-zinc-400 active:text-white'}`}
    >
      <span className="text-2xl">{icon}</span>
      <span className="text-xs mt-1">{label}</span>
    </button>
  );
}

export default App;
