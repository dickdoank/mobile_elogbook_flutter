// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rating_all_response_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RatingsResponseAdapter extends TypeAdapter<RatingsResponse> {
  @override
  final int typeId = 1;

  @override
  RatingsResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RatingsResponse(
      data: (fields[1] as List).cast<Datum>(),
      dataCount: fields[2] as int,
      status: fields[3] as int,
      statusMessage: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, RatingsResponse obj) {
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
      other is RatingsResponseAdapter &&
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
      groub: fields[2] as String,
      id: fields[3] as int,
      logKegiatanPraktik: fields[4] as dynamic,
      name: fields[5] as String,
      order: fields[6] as String,
      romawiGrader: fields[7] as dynamic,
      type: fields[8] as String,
      updatedAt: fields[9] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Datum obj) {
    writer
      ..writeByte(9)
      ..writeByte(1)
      ..write(obj.desc)
      ..writeByte(2)
      ..write(obj.groub)
      ..writeByte(3)
      ..write(obj.id)
      ..writeByte(4)
      ..write(obj.logKegiatanPraktik)
      ..writeByte(5)
      ..write(obj.name)
      ..writeByte(6)
      ..write(obj.order)
      ..writeByte(7)
      ..write(obj.romawiGrader)
      ..writeByte(8)
      ..write(obj.type)
      ..writeByte(9)
      ..write(obj.updatedAt);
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
