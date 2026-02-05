import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'alarm.g.dart';

@HiveType(typeId: 0)
class Alarm extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  int hour;

  @HiveField(2)
  int minute;

  @HiveField(3)
  String label;

  @HiveField(4)
  bool isEnabled;

  @HiveField(5)
  List<int> repeatDays; // 0 = Sunday, 6 = Saturday

  @HiveField(6)
  ChallengeType challengeType;

  @HiveField(7)
  String soundName;

  @HiveField(8)
  int snoozeCount;

  @HiveField(9)
  DateTime createdAt;

  Alarm({
    String? id,
    required this.hour,
    required this.minute,
    this.label = 'Alarm',
    this.isEnabled = true,
    this.repeatDays = const [],
    this.challengeType = ChallengeType.none,
    this.soundName = 'sergeant_default',
    this.snoozeCount = 0,
    DateTime? createdAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();

  String get timeString {
    final hourStr = hour.toString().padLeft(2, '0');
    final minStr = minute.toString().padLeft(2, '0');
    return '$hourStr:$minStr';
  }

  String get time12Hour {
    final h = hour % 12 == 0 ? 12 : hour % 12;
    final minStr = minute.toString().padLeft(2, '0');
    final period = hour < 12 ? 'AM' : 'PM';
    return '$h:$minStr $period';
  }

  String get repeatDescription {
    if (repeatDays.isEmpty) return 'One time';
    if (repeatDays.length == 7) return 'Every day';
    if (listEquals(repeatDays, [1, 2, 3, 4, 5])) return 'Weekdays';
    if (listEquals(repeatDays, [0, 6])) return 'Weekends';

    const dayNames = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    return repeatDays.map((d) => dayNames[d]).join(', ');
  }

  DateTime get nextAlarmTime {
    final now = DateTime.now();
    var alarmTime = DateTime(now.year, now.month, now.day, hour, minute);

    if (repeatDays.isEmpty) {
      // One-time alarm
      if (alarmTime.isBefore(now)) {
        alarmTime = alarmTime.add(const Duration(days: 1));
      }
      return alarmTime;
    }

    // Repeating alarm - find next occurrence
    for (int i = 0; i < 7; i++) {
      final checkTime = alarmTime.add(Duration(days: i));
      final weekday = checkTime.weekday % 7; // Convert to 0 = Sunday
      if (repeatDays.contains(weekday) && checkTime.isAfter(now)) {
        return checkTime;
      }
    }
    return alarmTime.add(const Duration(days: 7));
  }

  Alarm copyWith({
    int? hour,
    int? minute,
    String? label,
    bool? isEnabled,
    List<int>? repeatDays,
    ChallengeType? challengeType,
    String? soundName,
  }) {
    return Alarm(
      id: id,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      label: label ?? this.label,
      isEnabled: isEnabled ?? this.isEnabled,
      repeatDays: repeatDays ?? this.repeatDays,
      challengeType: challengeType ?? this.challengeType,
      soundName: soundName ?? this.soundName,
      snoozeCount: snoozeCount,
      createdAt: createdAt,
    );
  }
}

@HiveType(typeId: 1)
enum ChallengeType {
  @HiveField(0)
  none,
  @HiveField(1)
  math,
  @HiveField(2)
  shake,
  @HiveField(3)
  memory,
  @HiveField(4)
  walk,
}

extension ChallengeTypeExtension on ChallengeType {
  String get displayName {
    switch (this) {
      case ChallengeType.none:
        return 'None';
      case ChallengeType.math:
        return 'Math Problem';
      case ChallengeType.shake:
        return 'Shake Phone';
      case ChallengeType.memory:
        return 'Memory Game';
      case ChallengeType.walk:
        return 'Walk Steps';
    }
  }

  String get description {
    switch (this) {
      case ChallengeType.none:
        return 'Just tap to dismiss';
      case ChallengeType.math:
        return 'Solve math to dismiss';
      case ChallengeType.shake:
        return 'Shake phone to dismiss';
      case ChallengeType.memory:
        return 'Memory game to dismiss';
      case ChallengeType.walk:
        return 'Walk 20 steps to dismiss';
    }
  }

  String get iconName {
    switch (this) {
      case ChallengeType.none:
        return 'touch_app';
      case ChallengeType.math:
        return 'functions';
      case ChallengeType.shake:
        return 'vibration';
      case ChallengeType.memory:
        return 'psychology';
      case ChallengeType.walk:
        return 'directions_walk';
    }
  }
}

bool listEquals<T>(List<T>? a, List<T>? b) {
  if (a == null) return b == null;
  if (b == null || a.length != b.length) return false;
  for (int i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
