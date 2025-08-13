// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diagnosa_response_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DiagnosaAdapter extends TypeAdapter<Diagnosa> {
  @override
  final int typeId = 1;

  @override
  Diagnosa read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Diagnosa(
      data: (fields[1] as List).cast<Datum>(),
      dataCount: fields[2] as int,
      status: fields[3] as int,
      statusMessage: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Diagnosa obj) {
    writer
      ..writeByte(4)
      ..writeByte(1)
      ..write(obj.data)
      ..writeByte(2)
      ..write(obj.dataCount)
      ..writeByte(3)
      ..write(obj.status)
      ..writeByte(4)
      ..write(obj.statusMessage);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DiagnosaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DatumAdapter extends TypeAdapter<Datum> {
  @override
  final int typeId = 2;

  @override
  Datum read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Datum(
      code: fields[1] as String?,
      desc: fields[2] as String?,
      group: fields[3] as String?,
      id: fields[4] as int?,
      name: fields[5] as String?,
      type: fields[6] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Datum obj) {
    writer
      ..writeByte(6)
      ..writeByte(1)
      ..write(obj.code)
      ..writeByte(2)
      ..write(obj.desc)
      ..writeByte(3)
      ..write(obj.group)
      ..writeByte(4)
      ..write(obj.id)
      ..writeByte(5)
      ..write(obj.name)
      ..writeByte(6)
      ..write(obj.type);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DatumAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
