import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/alarm_service.dart';
import '../models/alarm.dart';
import 'add_alarm_view.dart';

class AlarmsListView extends StatelessWidget {
  const AlarmsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'REVEILLE',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle, color: Colors.orange, size: 32),
            onPressed: () => _showAddAlarm(context),
          ),
        ],
      ),
      body: Consumer<AlarmService>(
        builder: (context, alarmService, child) {
          final alarms = alarmService.alarms;

          if (alarms.isEmpty) {
            return _buildEmptyState(context);
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: alarms.length,
            itemBuilder: (context, index) {
              return _AlarmCard(alarm: alarms[index]);
            },
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.alarm_off,
              size: 80,
              color: Colors.grey[600],
            ),
            const SizedBox(height: 24),
            const Text(
              'No Alarms Set',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "What, you planning to sleep forever?\nTap + to add an alarm.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[400],
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => _showAddAlarm(context),
              icon: const Icon(Icons.add),
              label: const Text('Add Alarm'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddAlarm(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const AddAlarmView(),
        fullscreenDialog: true,
      ),
    );
  }
}

class _AlarmCard extends StatelessWidget {
  final Alarm alarm;

  const _AlarmCard({required this.alarm});

  @override
  Widget build(BuildContext context) {
    final alarmService = context.read<AlarmService>();

    return Dismissible(
      key: Key(alarm.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        color: Colors.red,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) => alarmService.deleteAlarm(alarm),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _editAlarm(context),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        alarm.time12Hour,
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.w300,
                          color: alarm.isEnabled ? Colors.white : Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            alarm.label,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[400],
                            ),
                          ),
                          if (alarm.challengeType != ChallengeType.none) ...[
                            const SizedBox(width: 8),
                            Icon(
                              _getChallengeIcon(alarm.challengeType),
                              size: 16,
                              color: Colors.orange,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        alarm.repeatDescription,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: alarm.isEnabled,
                  onChanged: (_) => alarmService.toggleAlarm(alarm),
                  activeColor: Colors.orange,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _editAlarm(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => AddAlarmView(alarm: alarm),
        fullscreenDialog: true,
      ),
    );
  }

  IconData _getChallengeIcon(ChallengeType type) {
    switch (type) {
      case ChallengeType.none:
        return Icons.touch_app;
      case ChallengeType.math:
        return Icons.functions;
      case ChallengeType.shake:
        return Icons.vibration;
      case ChallengeType.memory:
        return Icons.psychology;
      case ChallengeType.walk:
        return Icons.directions_walk;
    }
  }
}
