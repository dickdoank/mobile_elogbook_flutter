// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'konsulen_response_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class KonsulenResponseAdapter extends TypeAdapter<KonsulenResponse> {
  @override
  final int typeId = 1;

  @override
  KonsulenResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return KonsulenResponse(
      data: (fields[1] as List).cast<Datum>(),
      dataCount: fields[2] as int,
      status: fields[3] as int,
      statusMessage: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, KonsulenResponse obj) {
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
      other is KonsulenResponseAdapter &&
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
      alamat: fields[1] as String?,
      avatar: fields[2] as String,
      city: fields[3] as City,
      cityId: fields[4] as String?,
      district: fields[5] as District,
      districtId: fields[6] as String?,
      id: fields[7] as int,
      kode: fields[8] as String,
      kodeBpjs: fields[9] as String,
      levelOfComplexityUjian: (fields[10] as List).cast<String>(),
      lulusan: fields[11] as String,
      nama: fields[12] as String,
      nik: fields[13] as String,
      nip: fields[14] as String,
      noTelp: fields[15] as dynamic,
      pelatihanMahasiswa: (fields[16] as List).cast<PelatihanMahasiswa>(),
      penilaianEtikaMahasiswa:
          (fields[17] as List).cast<PenilaianEtikaMahasiswa>(),
      postalCode: fields[18] as String?,
      praktikRatings: (fields[19] as List).cast<String>(),
      province: fields[20] as Province,
      provinceId: fields[21] as String?,
      rumahSakits: (fields[22] as List).cast<RumahSakit>(),
      spesialisasi: fields[23] as String,
      universitas: (fields[24] as List).cast<Universita>(),
      user: fields[25] as User,
      userId: fields[26] as String,
      village: fields[27] as Village,
      villageId: fields[28] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Datum obj) {
    writer
      ..writeByte(28)
      ..writeByte(1)
      ..write(obj.alamat)
      ..writeByte(2)
      ..write(obj.avatar)
      ..writeByte(3)
      ..write(obj.city)
      ..writeByte(4)
      ..write(obj.cityId)
      ..writeByte(5)
      ..write(obj.district)
      ..writeByte(6)
      ..write(obj.districtId)
      ..writeByte(7)
      ..write(obj.id)
      ..writeByte(8)
      ..write(obj.kode)
      ..writeByte(9)
      ..write(obj.kodeBpjs)
      ..writeByte(10)
      ..write(obj.levelOfComplexityUjian)
      ..writeByte(11)
      ..write(obj.lulusan)
      ..writeByte(12)
      ..write(obj.nama)
      ..writeByte(13)
      ..write(obj.nik)
      ..writeByte(14)
      ..write(obj.nip)
      ..writeByte(15)
      ..write(obj.noTelp)
      ..writeByte(16)
      ..write(obj.pelatihanMahasiswa)
      ..writeByte(17)
      ..write(obj.penilaianEtikaMahasiswa)
      ..writeByte(18)
      ..write(obj.postalCode)
      ..writeByte(19)
      ..write(obj.praktikRatings)
      ..writeByte(20)
      ..write(obj.province)
      ..writeByte(21)
      ..write(obj.provinceId)
      ..writeByte(22)
      ..write(obj.rumahSakits)
      ..writeByte(23)
      ..write(obj.spesialisasi)
      ..writeByte(24)
      ..write(obj.universitas)
      ..writeByte(25)
      ..write(obj.user)
      ..writeByte(26)
      ..write(obj.userId)
      ..writeByte(27)
      ..write(obj.village)
      ..writeByte(28)
      ..write(obj.villageId);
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

class CityAdapter extends TypeAdapter<City> {
  @override
  final int typeId = 3;

  @override
  City read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return City(
      code: fields[1] as String,
      createdAt: fields[2] as String,
      id: fields[3] as int,
      meta: fields[4] as String,
      name: fields[5] as String,
      provinceCode: fields[6] as String,
      updatedAt: fields[7] as String,
    );
  }

  @override
  void write(BinaryWriter writer, City obj) {
    writer
      ..writeByte(7)
      ..writeByte(1)
      ..write(obj.code)
      ..writeByte(2)
      ..write(obj.createdAt)
      ..writeByte(3)
      ..write(obj.id)
      ..writeByte(4)
      ..write(obj.meta)
      ..writeByte(5)
      ..write(obj.name)
      ..writeByte(6)
      ..write(obj.provinceCode)
      ..writeByte(7)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DistrictAdapter extends TypeAdapter<District> {
  @override
  final int typeId = 4;

  @override
  District read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return District(
      cityCode: fields[1] as String,
      code: fields[2] as String,
      createdAt: fields[3] as String,
      id: fields[4] as int,
      meta: fields[5] as String,
      name: fields[6] as String,
      updatedAt: fields[7] as String,
    );
  }

  @override
  void write(BinaryWriter writer, District obj) {
    writer
      ..writeByte(7)
      ..writeByte(1)
      ..write(obj.cityCode)
      ..writeByte(2)
      ..write(obj.code)
      ..writeByte(3)
      ..write(obj.createdAt)
      ..writeByte(4)
      ..write(obj.id)
      ..writeByte(5)
      ..write(obj.meta)
      ..writeByte(6)
      ..write(obj.name)
      ..writeByte(7)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DistrictAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PelatihanMahasiswaAdapter extends TypeAdapter<PelatihanMahasiswa> {
  @override
  final int typeId = 5;

  @override
  PelatihanMahasiswa read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PelatihanMahasiswa(
      id: fields[1] as int?,
      konsulenId: fields[2] as String?,
      mahasiswaId: fields[3] as String?,
      pelatihanId: fields[4] as String?,
      rumahSakitId: fields[5] as String?,
      statusApplikasiId: fields[6] as String?,
      tanggalBerakhir: fields[7] as String?,
      tanggalMulai: fields[8] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, PelatihanMahasiswa obj) {
    writer
      ..writeByte(8)
      ..writeByte(1)
      ..write(obj.id)
      ..writeByte(2)
      ..write(obj.konsulenId)
      ..writeByte(3)
      ..write(obj.mahasiswaId)
      ..writeByte(4)
      ..write(obj.pelatihanId)
      ..writeByte(5)
      ..write(obj.rumahSakitId)
      ..writeByte(6)
      ..write(obj.statusApplikasiId)
      ..writeByte(7)
      ..write(obj.tanggalBerakhir)
      ..writeByte(8)
      ..write(obj.tanggalMulai);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PelatihanMahasiswaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PenilaianEtikaMahasiswaAdapter
    extends TypeAdapter<PenilaianEtikaMahasiswa> {
  @override
  final int typeId = 6;

  @override
  PenilaianEtikaMahasiswa read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PenilaianEtikaMahasiswa(
      feedback: fields[1] as String?,
      id: fields[2] as int?,
      konsulenId: fields[3] as String?,
      mahasiswaId: fields[4] as String?,
      notes: fields[5] as String?,
      pelatihanMahasiswaId: fields[6] as String?,
      recordDate: fields[7] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, PenilaianEtikaMahasiswa obj) {
    writer
      ..writeByte(7)
      ..writeByte(1)
      ..write(obj.feedback)
      ..writeByte(2)
      ..write(obj.id)
      ..writeByte(3)
      ..write(obj.konsulenId)
      ..writeByte(4)
      ..write(obj.mahasiswaId)
      ..writeByte(5)
      ..write(obj.notes)
      ..writeByte(6)
      ..write(obj.pelatihanMahasiswaId)
      ..writeByte(7)
      ..write(obj.recordDate);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PenilaianEtikaMahasiswaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ProvinceAdapter extends TypeAdapter<Province> {
  @override
  final int typeId = 7;

  @override
  Province read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Province(
      code: fields[1] as String,
      createdAt: fields[2] as String,
      id: fields[3] as int,
      meta: fields[4] as String,
      name: fields[5] as String,
      updatedAt: fields[6] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Province obj) {
    writer
      ..writeByte(6)
      ..writeByte(1)
      ..write(obj.code)
      ..writeByte(2)
      ..write(obj.createdAt)
      ..writeByte(3)
      ..write(obj.id)
      ..writeByte(4)
      ..write(obj.meta)
      ..writeByte(5)
      ..write(obj.name)
      ..writeByte(6)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProvinceAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class RumahSakitAdapter extends TypeAdapter<RumahSakit> {
  @override
  final int typeId = 8;

  @override
  RumahSakit read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RumahSakit(
      alamat: fields[1] as String,
      cityId: fields[2] as String,
      deskripsi: fields[3] as String,
      districtId: fields[4] as String,
      id: fields[5] as int,
      jenis: fields[6] as String,
      nama: fields[7] as String,
      pivot: fields[8] as Pivot,
      postalCode: fields[9] as String,
      provinceId: fields[10] as String,
      villageId: fields[11] as String,
    );
  }

  @override
  void write(BinaryWriter writer, RumahSakit obj) {
    writer
      ..writeByte(11)
      ..writeByte(1)
      ..write(obj.alamat)
      ..writeByte(2)
      ..write(obj.cityId)
      ..writeByte(3)
      ..write(obj.deskripsi)
      ..writeByte(4)
      ..write(obj.districtId)
      ..writeByte(5)
      ..write(obj.id)
      ..writeByte(6)
      ..write(obj.jenis)
      ..writeByte(7)
      ..write(obj.nama)
      ..writeByte(8)
      ..write(obj.pivot)
      ..writeByte(9)
      ..write(obj.postalCode)
      ..writeByte(10)
      ..write(obj.provinceId)
      ..writeByte(11)
      ..write(obj.villageId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RumahSakitAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PivotAdapter extends TypeAdapter<Pivot> {
  @override
  final int typeId = 9;

  @override
  Pivot read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Pivot(
      konsulenId: fields[1] as String,
      rumahSakitId: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Pivot obj) {
    writer
      ..writeByte(2)
      ..writeByte(1)
      ..write(obj.konsulenId)
      ..writeByte(2)
      ..write(obj.rumahSakitId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PivotAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class UniversitaAdapter extends TypeAdapter<Universita> {
  @override
  final int typeId = 10;

  @override
  Universita read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Universita(
      alamat: fields[1] as String,
      cityId: fields[2] as String,
      deskripsi: fields[3] as String,
      details: fields[4] as Details,
      districtId: fields[5] as String,
      email: fields[6] as String,
      id: fields[7] as int,
      logo: fields[8] as String,
      nama: fields[9] as String,
      noTelp: fields[10] as String,
      postalCode: fields[11] as String,
      provinceId: fields[12] as String,
      slug: fields[13] as String,
      userId: fields[14] as String,
      villageId: fields[15] as String,
      website: fields[16] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Universita obj) {
    writer
      ..writeByte(16)
      ..writeByte(1)
      ..write(obj.alamat)
      ..writeByte(2)
      ..write(obj.cityId)
      ..writeByte(3)
      ..write(obj.deskripsi)
      ..writeByte(4)
      ..write(obj.details)
      ..writeByte(5)
      ..write(obj.districtId)
      ..writeByte(6)
      ..write(obj.email)
      ..writeByte(7)
      ..write(obj.id)
      ..writeByte(8)
      ..write(obj.logo)
      ..writeByte(9)
      ..write(obj.nama)
      ..writeByte(10)
      ..write(obj.noTelp)
      ..writeByte(11)
      ..write(obj.postalCode)
      ..writeByte(12)
      ..write(obj.provinceId)
      ..writeByte(13)
      ..write(obj.slug)
      ..writeByte(14)
      ..write(obj.userId)
      ..writeByte(15)
      ..write(obj.villageId)
      ..writeByte(16)
      ..write(obj.website);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UniversitaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DetailsAdapter extends TypeAdapter<Details> {
  @override
  final int typeId = 11;

  @override
  Details read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Details(
      konsulenId: fields[1] as String,
      universitasId: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Details obj) {
    writer
      ..writeByte(2)
      ..writeByte(1)
      ..write(obj.konsulenId)
      ..writeByte(2)
      ..write(obj.universitasId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DetailsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class UserAdapter extends TypeAdapter<User> {
  @override
  final int typeId = 12;

  @override
  User read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return User(
      createdAt: fields[1] as String,
      email: fields[2] as String,
      id: fields[3] as int,
      langId: fields[4] as String,
      lastLogin: fields[5] as String?,
      loginStatus: fields[6] as String,
      name: fields[7] as String,
      status: fields[8] as String,
      updatedAt: fields[9] as String,
      username: fields[10] as String,
      verificationAt: fields[11] as dynamic,
      verificationCode: fields[12] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, User obj) {
    writer
      ..writeByte(12)
      ..writeByte(1)
      ..write(obj.createdAt)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.id)
      ..writeByte(4)
      ..write(obj.langId)
      ..writeByte(5)
      ..write(obj.lastLogin)
      ..writeByte(6)
      ..write(obj.loginStatus)
      ..writeByte(7)
      ..write(obj.name)
      ..writeByte(8)
      ..write(obj.status)
      ..writeByte(9)
      ..write(obj.updatedAt)
      ..writeByte(10)
      ..write(obj.username)
      ..writeByte(11)
      ..write(obj.verificationAt)
      ..writeByte(12)
      ..write(obj.verificationCode);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class VillageAdapter extends TypeAdapter<Village> {
  @override
  final int typeId = 13;

  @override
  Village read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Village(
      code: fields[1] as String,
      createdAt: fields[2] as String,
      districtCode: fields[3] as String,
      id: fields[4] as int,
      meta: fields[5] as String,
      name: fields[6] as String,
      updatedAt: fields[7] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Village obj) {
    writer
      ..writeByte(7)
      ..writeByte(1)
      ..write(obj.code)
      ..writeByte(2)
      ..write(obj.createdAt)
      ..writeByte(3)
      ..write(obj.districtCode)
      ..writeByte(4)
      ..write(obj.id)
      ..writeByte(5)
      ..write(obj.meta)
      ..writeByte(6)
      ..write(obj.name)
      ..writeByte(7)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VillageAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
