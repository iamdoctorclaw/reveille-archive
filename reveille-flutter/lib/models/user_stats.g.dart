// GENERATED CODE - DO NOT MODIFY BY HAND
// This is a placeholder - run `flutter pub run build_runner build` to generate

part of 'user_stats.dart';

class UserStatsAdapter extends TypeAdapter<UserStats> {
  @override
  final int typeId = 2;

  @override
  UserStats read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserStats(
      totalWakeUps: fields[0] as int,
      firstAlarmSuccesses: fields[1] as int,
      totalSnoozes: fields[2] as int,
      currentStreak: fields[3] as int,
      longestStreak: fields[4] as int,
      challengesCompleted: fields[5] as int,
      disciplineScore: fields[6] as int,
      lastWakeUp: fields[7] as DateTime?,
      joinedAt: fields[8] as DateTime?,
      unlockedAchievements: (fields[9] as List?)?.cast<String>() ?? [],
    );
  }

  @override
  void write(BinaryWriter writer, UserStats obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.totalWakeUps)
      ..writeByte(1)
      ..write(obj.firstAlarmSuccesses)
      ..writeByte(2)
      ..write(obj.totalSnoozes)
      ..writeByte(3)
      ..write(obj.currentStreak)
      ..writeByte(4)
      ..write(obj.longestStreak)
      ..writeByte(5)
      ..write(obj.challengesCompleted)
      ..writeByte(6)
      ..write(obj.disciplineScore)
      ..writeByte(7)
      ..write(obj.lastWakeUp)
      ..writeByte(8)
      ..write(obj.joinedAt)
      ..writeByte(9)
      ..write(obj.unlockedAchievements);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserStatsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
