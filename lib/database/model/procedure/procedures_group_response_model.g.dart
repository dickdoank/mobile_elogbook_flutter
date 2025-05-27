// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'procedures_group_response_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProcedureGroupResponseAdapter
    extends TypeAdapter<ProcedureGroupResponse> {
  @override
  final int typeId = 1;

  @override
  ProcedureGroupResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ProcedureGroupResponse(
      data: (fields[1] as List).cast<Datum>(),
      dataCount: fields[2] as int,
      status: fields[3] as int,
      statusMessage: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, ProcedureGroupResponse obj) {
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
      other is ProcedureGroupResponseAdapter &&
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
      desc: fields[1] as String,
      id: fields[2] as int,
      image: fields[3] as String,
      nama: fields[4] as String,
      tindakan: (fields[5] as List).cast<Tindakan>(),
    );
  }

  @override
  void write(BinaryWriter writer, Datum obj) {
    writer
      ..writeByte(5)
      ..writeByte(1)
      ..write(obj.desc)
      ..writeByte(2)
      ..write(obj.id)
      ..writeByte(3)
      ..write(obj.image)
      ..writeByte(4)
      ..write(obj.nama)
      ..writeByte(5)
      ..write(obj.tindakan);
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

class TindakanAdapter extends TypeAdapter<Tindakan> {
  @override
  final int typeId = 3;

  @override
  Tindakan read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Tindakan(
      deskripsi: fields[1] as String,
      groupId: fields[2] as String,
      id: fields[3] as int,
      nama: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Tindakan obj) {
    writer
      ..writeByte(4)
      ..writeByte(1)
      ..write(obj.deskripsi)
      ..writeByte(2)
      ..write(obj.groupId)
      ..writeByte(3)
      ..write(obj.id)
      ..writeByte(4)
      ..write(obj.nama);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TindakanAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
