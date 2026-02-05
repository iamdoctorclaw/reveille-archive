// GENERATED CODE - DO NOT MODIFY BY HAND
// This is a placeholder - run `flutter pub run build_runner build` to generate

part of 'alarm.dart';

class AlarmAdapter extends TypeAdapter<Alarm> {
  @override
  final int typeId = 0;

  @override
  Alarm read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Alarm(
      id: fields[0] as String?,
      hour: fields[1] as int,
      minute: fields[2] as int,
      label: fields[3] as String,
      isEnabled: fields[4] as bool,
      repeatDays: (fields[5] as List).cast<int>(),
      challengeType: fields[6] as ChallengeType,
      soundName: fields[7] as String,
      snoozeCount: fields[8] as int,
      createdAt: fields[9] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, Alarm obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.hour)
      ..writeByte(2)
      ..write(obj.minute)
      ..writeByte(3)
      ..write(obj.label)
      ..writeByte(4)
      ..write(obj.isEnabled)
      ..writeByte(5)
      ..write(obj.repeatDays)
      ..writeByte(6)
      ..write(obj.challengeType)
      ..writeByte(7)
      ..write(obj.soundName)
      ..writeByte(8)
      ..write(obj.snoozeCount)
      ..writeByte(9)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AlarmAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ChallengeTypeAdapter extends TypeAdapter<ChallengeType> {
  @override
  final int typeId = 1;

  @override
  ChallengeType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return ChallengeType.none;
      case 1:
        return ChallengeType.math;
      case 2:
        return ChallengeType.shake;
      case 3:
        return ChallengeType.memory;
      case 4:
        return ChallengeType.walk;
      default:
        return ChallengeType.none;
    }
  }

  @override
  void write(BinaryWriter writer, ChallengeType obj) {
    switch (obj) {
      case ChallengeType.none:
        writer.writeByte(0);
        break;
      case ChallengeType.math:
        writer.writeByte(1);
        break;
      case ChallengeType.shake:
        writer.writeByte(2);
        break;
      case ChallengeType.memory:
        writer.writeByte(3);
        break;
      case ChallengeType.walk:
        writer.writeByte(4);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChallengeTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
