// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'research_response_index.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ResearchResponseIndexAdapter extends TypeAdapter<ResearchResponseIndex> {
  @override
  final int typeId = 1;

  @override
  ResearchResponseIndex read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ResearchResponseIndex(
      data: (fields[1] as List).cast<Datum>(),
      dataCount: fields[2] as int,
      status: fields[3] as int,
      statusMessage: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, ResearchResponseIndex obj) {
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
      other is ResearchResponseIndexAdapter &&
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
      desc: fields[1] as dynamic,
      fileLink: fields[2] as dynamic,
      history: (fields[3] as List).cast<History>(),
      id: fields[4] as int,
      inisiateDate: fields[5] as String,
      konsulen: fields[6] as Konsulen,
      konsulenId: fields[7] as String,
      mahasiswa: fields[8] as Mahasiswa,
      mahasiswaId: fields[9] as String,
      nama: fields[10] as String,
      stateStatus: fields[11] as StateStatuses,
    );
  }

  @override
  void write(BinaryWriter writer, Datum obj) {
    writer
      ..writeByte(11)
      ..writeByte(1)
      ..write(obj.desc)
      ..writeByte(2)
      ..write(obj.fileLink)
      ..writeByte(3)
      ..write(obj.history)
      ..writeByte(4)
      ..write(obj.id)
      ..writeByte(5)
      ..write(obj.inisiateDate)
      ..writeByte(6)
      ..write(obj.konsulen)
      ..writeByte(7)
      ..write(obj.konsulenId)
      ..writeByte(8)
      ..write(obj.mahasiswa)
      ..writeByte(9)
      ..write(obj.mahasiswaId)
      ..writeByte(10)
      ..write(obj.nama)
      ..writeByte(11)
      ..write(obj.stateStatus);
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

class HistoryAdapter extends TypeAdapter<History> {
  @override
  final int typeId = 3;

  @override
  History read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return History(
      desc: fields[1] as dynamic,
      id: fields[2] as int,
      researchId: fields[3] as String,
      stateStatus: fields[4] as StateStatus,
      stateStatusId: fields[5] as String,
      status: fields[6] as Status,
      statusId: fields[7] as String,
      tanggalWaktu: fields[8] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, History obj) {
    writer
      ..writeByte(8)
      ..writeByte(1)
      ..write(obj.desc)
      ..writeByte(2)
      ..write(obj.id)
      ..writeByte(3)
      ..write(obj.researchId)
      ..writeByte(4)
      ..write(obj.stateStatus)
      ..writeByte(5)
      ..write(obj.stateStatusId)
      ..writeByte(6)
      ..write(obj.status)
      ..writeByte(7)
      ..write(obj.statusId)
      ..writeByte(8)
      ..write(obj.tanggalWaktu);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HistoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class StateStatusAdapter extends TypeAdapter<StateStatus> {
  @override
  final int typeId = 4;

  @override
  StateStatus read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StateStatus(
      category: fields[1] as String,
      desc: fields[2] as String,
      id: fields[3] as int,
      name: fields[4] as String,
      type: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, StateStatus obj) {
    writer
      ..writeByte(5)
      ..writeByte(1)
      ..write(obj.category)
      ..writeByte(2)
      ..write(obj.desc)
      ..writeByte(3)
      ..write(obj.id)
      ..writeByte(4)
      ..write(obj.name)
      ..writeByte(5)
      ..write(obj.type);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StateStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class StatusAdapter extends TypeAdapter<Status> {
  @override
  final int typeId = 5;

  @override
  Status read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Status(
      category: fields[1] as String,
      desc: fields[2] as String,
      id: fields[3] as int,
      name: fields[4] as String,
      type: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Status obj) {
    writer
      ..writeByte(5)
      ..writeByte(1)
      ..write(obj.category)
      ..writeByte(2)
      ..write(obj.desc)
      ..writeByte(3)
      ..write(obj.id)
      ..writeByte(4)
      ..write(obj.name)
      ..writeByte(5)
      ..write(obj.type);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class KonsulenAdapter extends TypeAdapter<Konsulen> {
  @override
  final int typeId = 6;

  @override
  Konsulen read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Konsulen(
      alamat: fields[1] as String?,
      avatar: fields[2] as String,
      cityId: fields[3] as String?,
      districtId: fields[4] as String?,
      id: fields[5] as int,
      kode: fields[6] as String,
      kodeBpjs: fields[7] as String,
      lulusan: fields[8] as String,
      nama: fields[9] as String,
      nik: fields[10] as String,
      nip: fields[11] as String,
      noTelp: fields[12] as dynamic,
      postalCode: fields[13] as String?,
      provinceId: fields[14] as String?,
      spesialisasi: fields[15] as String,
      userId: fields[16] as String,
      villageId: fields[17] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Konsulen obj) {
    writer
      ..writeByte(17)
      ..writeByte(1)
      ..write(obj.alamat)
      ..writeByte(2)
      ..write(obj.avatar)
      ..writeByte(3)
      ..write(obj.cityId)
      ..writeByte(4)
      ..write(obj.districtId)
      ..writeByte(5)
      ..write(obj.id)
      ..writeByte(6)
      ..write(obj.kode)
      ..writeByte(7)
      ..write(obj.kodeBpjs)
      ..writeByte(8)
      ..write(obj.lulusan)
      ..writeByte(9)
      ..write(obj.nama)
      ..writeByte(10)
      ..write(obj.nik)
      ..writeByte(11)
      ..write(obj.nip)
      ..writeByte(12)
      ..write(obj.noTelp)
      ..writeByte(13)
      ..write(obj.postalCode)
      ..writeByte(14)
      ..write(obj.provinceId)
      ..writeByte(15)
      ..write(obj.spesialisasi)
      ..writeByte(16)
      ..write(obj.userId)
      ..writeByte(17)
      ..write(obj.villageId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is KonsulenAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class MahasiswaAdapter extends TypeAdapter<Mahasiswa> {
  @override
  final int typeId = 7;

  @override
  Mahasiswa read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Mahasiswa(
      alamat: fields[1] as String,
      avatar: fields[2] as dynamic,
      cityId: fields[3] as dynamic,
      districtId: fields[4] as dynamic,
      id: fields[5] as int,
      jenisKelamin: fields[6] as String,
      jurusan: fields[7] as dynamic,
      nama: fields[8] as String,
      nik: fields[9] as String,
      nim: fields[10] as String,
      noTelp: fields[11] as String,
      postalCode: fields[12] as dynamic,
      provinceId: fields[13] as dynamic,
      statusAkademis: fields[14] as dynamic,
      tahunAngkatan: fields[15] as String,
      tanggalLahir: fields[16] as String,
      tempatLahir: fields[17] as String,
      universitasId: fields[18] as String,
      userId: fields[19] as String,
      villageId: fields[20] as dynamic,
    );
  }

  @override
  void write(BinaryWriter writer, Mahasiswa obj) {
    writer
      ..writeByte(20)
      ..writeByte(1)
      ..write(obj.alamat)
      ..writeByte(2)
      ..write(obj.avatar)
      ..writeByte(3)
      ..write(obj.cityId)
      ..writeByte(4)
      ..write(obj.districtId)
      ..writeByte(5)
      ..write(obj.id)
      ..writeByte(6)
      ..write(obj.jenisKelamin)
      ..writeByte(7)
      ..write(obj.jurusan)
      ..writeByte(8)
      ..write(obj.nama)
      ..writeByte(9)
      ..write(obj.nik)
      ..writeByte(10)
      ..write(obj.nim)
      ..writeByte(11)
      ..write(obj.noTelp)
      ..writeByte(12)
      ..write(obj.postalCode)
      ..writeByte(13)
      ..write(obj.provinceId)
      ..writeByte(14)
      ..write(obj.statusAkademis)
      ..writeByte(15)
      ..write(obj.tahunAngkatan)
      ..writeByte(16)
      ..write(obj.tanggalLahir)
      ..writeByte(17)
      ..write(obj.tempatLahir)
      ..writeByte(18)
      ..write(obj.universitasId)
      ..writeByte(19)
      ..write(obj.userId)
      ..writeByte(20)
      ..write(obj.villageId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MahasiswaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class StateStatusesAdapter extends TypeAdapter<StateStatuses> {
  @override
  final int typeId = 8;

  @override
  StateStatuses read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StateStatuses(
      category: fields[1] as String,
      desc: fields[2] as String,
      id: fields[3] as int,
      name: fields[4] as String,
      type: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, StateStatuses obj) {
    writer
      ..writeByte(5)
      ..writeByte(1)
      ..write(obj.category)
      ..writeByte(2)
      ..write(obj.desc)
      ..writeByte(3)
      ..write(obj.id)
      ..writeByte(4)
      ..write(obj.name)
      ..writeByte(5)
      ..write(obj.type);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StateStatusesAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
