// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supervisor_request_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SupervisorRequestModelAdapter
    extends TypeAdapter<SupervisorRequestModel> {
  @override
  final int typeId = 1;

  @override
  SupervisorRequestModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SupervisorRequestModel(
      filterData: fields[1] as bool,
      getDataLengthPagitor: fields[2] as int,
      keyName: fields[3] as String,
      keyOperator: fields[4] as String,
      keyValue: fields[5] as String,
      makeVisibleTimeStamp: fields[6] as String,
      orderBy: fields[7] as String,
      orderType: fields[8] as String,
      showRelatedData: fields[9] as bool,
      showTimeStamp: fields[10] as bool,
      usePaginator: fields[11] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, SupervisorRequestModel obj) {
    writer
      ..writeByte(11)
      ..writeByte(1)
      ..write(obj.filterData)
      ..writeByte(2)
      ..write(obj.getDataLengthPagitor)
      ..writeByte(3)
      ..write(obj.keyName)
      ..writeByte(4)
      ..write(obj.keyOperator)
      ..writeByte(5)
      ..write(obj.keyValue)
      ..writeByte(6)
      ..write(obj.makeVisibleTimeStamp)
      ..writeByte(7)
      ..write(obj.orderBy)
      ..writeByte(8)
      ..write(obj.orderType)
      ..writeByte(9)
      ..write(obj.showRelatedData)
      ..writeByte(10)
      ..write(obj.showTimeStamp)
      ..writeByte(11)
      ..write(obj.usePaginator);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SupervisorRequestModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
