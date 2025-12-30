// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'floating_hive.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FloatingHiveAdapter extends TypeAdapter<FloatingHive> {
  @override
  final int typeId = 0;

  @override
  FloatingHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FloatingHive(
      name: fields[0] as String,
      age: fields[1] as int,
      imagePath: fields[2] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, FloatingHive obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.age)
      ..writeByte(2)
      ..write(obj.imagePath);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FloatingHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
