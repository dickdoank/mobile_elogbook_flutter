// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diagnosa_delete_response_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DiagnosaDeleteResponseAdapter
    extends TypeAdapter<DiagnosaDeleteResponse> {
  @override
  final int typeId = 1;

  @override
  DiagnosaDeleteResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DiagnosaDeleteResponse(
      data: (fields[1] as List).cast<String>(),
      dataCount: fields[2] as int,
      status: fields[3] as int,
      statusMessage: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, DiagnosaDeleteResponse obj) {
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
      other is DiagnosaDeleteResponseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
