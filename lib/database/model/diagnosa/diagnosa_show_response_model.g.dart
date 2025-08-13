// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diagnosa_show_response_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DiagnosaShowAdapter extends TypeAdapter<DiagnosaShow> {
  @override
  final int typeId = 1;

  @override
  DiagnosaShow read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DiagnosaShow(
      data: fields[1] as Data,
      status: fields[2] as int,
      statusMessage: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, DiagnosaShow obj) {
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
      other is DiagnosaShowAdapter &&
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
      desc: fields[2] as String,
      group: fields[3] as String,
      id: fields[4] as int,
      isDeletable: fields[5] as bool,
      name: fields[6] as String,
      type: fields[7] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Data obj) {
    writer
      ..writeByte(7)
      ..writeByte(1)
      ..write(obj.code)
      ..writeByte(2)
      ..write(obj.desc)
      ..writeByte(3)
      ..write(obj.group)
      ..writeByte(4)
      ..write(obj.id)
      ..writeByte(5)
      ..write(obj.isDeletable)
      ..writeByte(6)
      ..write(obj.name)
      ..writeByte(7)
      ..write(obj.type);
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
