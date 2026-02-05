import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/alarm_service.dart';
import 'alarms_list_view.dart';
import 'stats_view.dart';
import 'settings_view.dart';
import 'alarm_ringing_view.dart';
import 'challenges/challenge_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _currentIndex = 0;

  final _pages = const [
    AlarmsListView(),
    StatsView(),
    SettingsView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<AlarmService>(
      builder: (context, alarmService, child) {
        // Show alarm ringing view when alarm is active
        if (alarmService.isRinging) {
          return const AlarmRingingView();
        }

        // Show challenge view
        if (alarmService.showChallenge && alarmService.activeAlarm != null) {
          return ChallengeView(
            challengeType: alarmService.activeAlarm!.challengeType,
          );
        }

        // Normal navigation
        return Scaffold(
          body: IndexedStack(
            index: _currentIndex,
            children: _pages,
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _currentIndex,
            onDestinationSelected: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            backgroundColor: Colors.grey[900],
            indicatorColor: Colors.orange.withOpacity(0.2),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.alarm_outlined),
                selectedIcon: Icon(Icons.alarm, color: Colors.orange),
                label: 'Alarms',
              ),
              NavigationDestination(
                icon: Icon(Icons.bar_chart_outlined),
                selectedIcon: Icon(Icons.bar_chart, color: Colors.orange),
                label: 'Stats',
              ),
              NavigationDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings, color: Colors.orange),
                label: 'Settings',
              ),
            ],
          ),
        );
      },
    );
  }
}
