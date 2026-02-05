import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/alarm.dart';
import 'notification_service.dart';

class AlarmService extends ChangeNotifier {
  late Box<Alarm> _alarmsBox;
  Alarm? _activeAlarm;
  bool _isRinging = false;
  int _currentSnoozeCount = 0;
  bool _showChallenge = false;

  AlarmService() {
    _alarmsBox = Hive.box<Alarm>('alarms');
  }

  // Getters
  List<Alarm> get alarms => _alarmsBox.values.toList()
    ..sort((a, b) {
      final aMinutes = a.hour * 60 + a.minute;
      final bMinutes = b.hour * 60 + b.minute;
      return aMinutes.compareTo(bMinutes);
    });

  Alarm? get activeAlarm => _activeAlarm;
  bool get isRinging => _isRinging;
  int get currentSnoozeCount => _currentSnoozeCount;
  bool get showChallenge => _showChallenge;

  // MARK: - Alarm CRUD

  Future<Alarm> createAlarm({
    required int hour,
    required int minute,
    String label = 'Alarm',
    List<int> repeatDays = const [],
    ChallengeType challengeType = ChallengeType.none,
  }) async {
    final alarm = Alarm(
      hour: hour,
      minute: minute,
      label: label,
      repeatDays: repeatDays,
      challengeType: challengeType,
    );

    await _alarmsBox.put(alarm.id, alarm);
    await NotificationService().scheduleAlarm(alarm);
    notifyListeners();
    return alarm;
  }

  Future<void> updateAlarm(Alarm alarm) async {
    await alarm.save();
    await NotificationService().scheduleAlarm(alarm);
    notifyListeners();
  }

  Future<void> deleteAlarm(Alarm alarm) async {
    await NotificationService().cancelAlarm(alarm);
    await _alarmsBox.delete(alarm.id);
    notifyListeners();
  }

  Future<void> toggleAlarm(Alarm alarm) async {
    alarm.isEnabled = !alarm.isEnabled;
    await alarm.save();

    if (alarm.isEnabled) {
      await NotificationService().scheduleAlarm(alarm);
    } else {
      await NotificationService().cancelAlarm(alarm);
    }
    notifyListeners();
  }

  // MARK: - Alarm Lifecycle

  void triggerAlarm(Alarm alarm) {
    _activeAlarm = alarm;
    _isRinging = true;
    _currentSnoozeCount = 0;
    notifyListeners();
  }

  Future<void> snooze({int minutes = 9}) async {
    if (_activeAlarm == null) return;

    _currentSnoozeCount++;
    _activeAlarm!.snoozeCount++;
    await _activeAlarm!.save();

    await NotificationService().scheduleSnooze(
      _activeAlarm!,
      minutes: minutes,
    );

    _isRinging = false;
    notifyListeners();
  }

  void startChallenge() {
    _showChallenge = true;
    notifyListeners();
  }

  void completeChallenge() {
    _showChallenge = false;
    dismissAlarm(snoozed: false);
  }

  void dismissAlarm({required bool snoozed}) {
    if (_activeAlarm != null) {
      _activeAlarm!.snoozeCount = 0;
      _activeAlarm!.save();
    }

    _isRinging = false;
    _activeAlarm = null;
    _showChallenge = false;

    if (!snoozed) {
      _currentSnoozeCount = 0;
    }

    notifyListeners();
  }

  // Get alarm by ID
  Alarm? getAlarmById(String id) {
    return _alarmsBox.get(id);
  }
}
