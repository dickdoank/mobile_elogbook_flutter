// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diagnosa_create_response_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DiagnosaCreateResponseAdapter
    extends TypeAdapter<DiagnosaCreateResponse> {
  @override
  final int typeId = 1;

  @override
  DiagnosaCreateResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DiagnosaCreateResponse(
      data: fields[1] as Data,
      status: fields[2] as int,
      statusMessage: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, DiagnosaCreateResponse obj) {
    writer
      ..writeByte(3)
      ..writeByte(1)
      ..write(obj.data)
      ..writeByte(2)
      ..write(obj.status)
      ..writeByte(3)
      ..write(obj.statusMessage);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DiagnosaCreateResponseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DataAdapter extends TypeAdapter<Data> {
  @override
  final int typeId = 2;

  @override
  Data read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Data(
      code: fields[1] as String,
      createdAt: fields[2] as String,
      desc: fields[3] as String,
      group: fields[4] as String,
      id: fields[5] as int,
      name: fields[6] as String,
      type: fields[7] as String,
      updatedAt: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Data obj) {
    writer
      ..writeByte(8)
      ..writeByte(1)
      ..write(obj.code)
      ..writeByte(2)
      ..write(obj.createdAt)
      ..writeByte(3)
      ..write(obj.desc)
      ..writeByte(4)
      ..write(obj.group)
      ..writeByte(5)
      ..write(obj.id)
      ..writeByte(6)
      ..write(obj.name)
      ..writeByte(7)
      ..write(obj.type)
      ..writeByte(8)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
