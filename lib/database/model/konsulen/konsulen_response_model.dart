import 'package:hive/hive.dart';

part 'konsulen_response_model.g.dart';

///Request
@HiveType(typeId: 1)
class KonsulenResponse {
  @HiveField(1)
  final List<Datum> data;
  @HiveField(2)
  final int dataCount;
  @HiveField(3)
  final int status;
  @HiveField(4)
  final String statusMessage;

  KonsulenResponse({
    required this.data,
    required this.dataCount,
    required this.status,
    required this.statusMessage,
  });

  KonsulenResponse copyWith({
    List<Datum>? data,
    int? dataCount,
    int? status,
    String? statusMessage,
  }) => KonsulenResponse(
    data: data ?? this.data,
    dataCount: dataCount ?? this.dataCount,
    status: status ?? this.status,
    statusMessage: statusMessage ?? this.statusMessage,
  );
}

@HiveType(typeId: 2)
class Datum {
  @HiveField(1)
  final String? alamat;
  @HiveField(2)
  final String avatar;
  @HiveField(3)
  final City city;
  @HiveField(4)
  final String? cityId;
  @HiveField(5)
  final District district;
  @HiveField(6)
  final String? districtId;
  @HiveField(7)
  final int id;
  @HiveField(8)
  final String kode;
  @HiveField(9)
  final String kodeBpjs;
  @HiveField(10)
  final List<String> levelOfComplexityUjian;
  @HiveField(11)
  final String lulusan;
  @HiveField(12)
  final String nama;
  @HiveField(13)
  final String nik;
  @HiveField(14)
  final String nip;
  @HiveField(15)
  final dynamic noTelp;
  @HiveField(16)
  final List<PelatihanMahasiswa> pelatihanMahasiswa;
  @HiveField(17)
  final List<PenilaianEtikaMahasiswa> penilaianEtikaMahasiswa;
  @HiveField(18)
  final String? postalCode;
  @HiveField(19)
  final List<String> praktikRatings;
  @HiveField(20)
  final Province province;
  @HiveField(21)
  final String? provinceId;
  @HiveField(22)
  final List<RumahSakit> rumahSakits;
  @HiveField(23)
  final String spesialisasi;
  @HiveField(24)
  final List<Universita> universitas;
  @HiveField(25)
  final User user;
  @HiveField(26)
  final String userId;
  @HiveField(27)
  final Village village;
  @HiveField(28)
  final String? villageId;

  Datum({
    required this.alamat,
    required this.avatar,
    required this.city,
    required this.cityId,
    required this.district,
    required this.districtId,
    required this.id,
    required this.kode,
    required this.kodeBpjs,
    required this.levelOfComplexityUjian,
    required this.lulusan,
    required this.nama,
    required this.nik,
    required this.nip,
    required this.noTelp,
    required this.pelatihanMahasiswa,
    required this.penilaianEtikaMahasiswa,
    required this.postalCode,
    required this.praktikRatings,
    required this.province,
    required this.provinceId,
    required this.rumahSakits,
    required this.spesialisasi,
    required this.universitas,
    required this.user,
    required this.userId,
    required this.village,
    required this.villageId,
  });

  Datum copyWith({
    String? alamat,
    String? avatar,
    City? city,
    String? cityId,
    District? district,
    String? districtId,
    int? id,
    String? kode,
    String? kodeBpjs,
    List<String>? levelOfComplexityUjian,
    String? lulusan,
    String? nama,
    String? nik,
    String? nip,
    dynamic noTelp,
    List<PelatihanMahasiswa>? pelatihanMahasiswa,
    List<PenilaianEtikaMahasiswa>? penilaianEtikaMahasiswa,
    String? postalCode,
    List<String>? praktikRatings,
    Province? province,
    String? provinceId,
    List<RumahSakit>? rumahSakits,
    String? spesialisasi,
    List<Universita>? universitas,
    User? user,
    String? userId,
    Village? village,
    String? villageId,
  }) => Datum(
    alamat: alamat ?? this.alamat,
    avatar: avatar ?? this.avatar,
    city: city ?? this.city,
    cityId: cityId ?? this.cityId,
    district: district ?? this.district,
    districtId: districtId ?? this.districtId,
    id: id ?? this.id,
    kode: kode ?? this.kode,
    kodeBpjs: kodeBpjs ?? this.kodeBpjs,
    levelOfComplexityUjian:
        levelOfComplexityUjian ?? this.levelOfComplexityUjian,
    lulusan: lulusan ?? this.lulusan,
    nama: nama ?? this.nama,
    nik: nik ?? this.nik,
    nip: nip ?? this.nip,
    noTelp: noTelp ?? this.noTelp,
    pelatihanMahasiswa: pelatihanMahasiswa ?? this.pelatihanMahasiswa,
    penilaianEtikaMahasiswa:
        penilaianEtikaMahasiswa ?? this.penilaianEtikaMahasiswa,
    postalCode: postalCode ?? this.postalCode,
    praktikRatings: praktikRatings ?? this.praktikRatings,
    province: province ?? this.province,
    provinceId: provinceId ?? this.provinceId,
    rumahSakits: rumahSakits ?? this.rumahSakits,
    spesialisasi: spesialisasi ?? this.spesialisasi,
    universitas: universitas ?? this.universitas,
    user: user ?? this.user,
    userId: userId ?? this.userId,
    village: village ?? this.village,
    villageId: villageId ?? this.villageId,
  );
}

@HiveType(typeId: 3)
class City {
  @HiveField(1)
  final String code;
  @HiveField(2)
  final String createdAt;
  @HiveField(3)
  final int id;
  @HiveField(4)
  final String meta;
  @HiveField(5)
  final String name;
  @HiveField(6)
  final String provinceCode;
  @HiveField(7)
  final String updatedAt;

  City({
    required this.code,
    required this.createdAt,
    required this.id,
    required this.meta,
    required this.name,
    required this.provinceCode,
    required this.updatedAt,
  });

  City copyWith({
    String? code,
    String? createdAt,
    int? id,
    String? meta,
    String? name,
    String? provinceCode,
    String? updatedAt,
  }) => City(
    code: code ?? this.code,
    createdAt: createdAt ?? this.createdAt,
    id: id ?? this.id,
    meta: meta ?? this.meta,
    name: name ?? this.name,
    provinceCode: provinceCode ?? this.provinceCode,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}

@HiveType(typeId: 4)
class District {
  @HiveField(1)
  final String cityCode;
  @HiveField(2)
  final String code;
  @HiveField(3)
  final String createdAt;
  @HiveField(4)
  final int id;
  @HiveField(5)
  final String meta;
  @HiveField(6)
  final String name;
  @HiveField(7)
  final String updatedAt;

  District({
    required this.cityCode,
    required this.code,
    required this.createdAt,
    required this.id,
    required this.meta,
    required this.name,
    required this.updatedAt,
  });

  District copyWith({
    String? cityCode,
    String? code,
    String? createdAt,
    int? id,
    String? meta,
    String? name,
    String? updatedAt,
  }) => District(
    cityCode: cityCode ?? this.cityCode,
    code: code ?? this.code,
    createdAt: createdAt ?? this.createdAt,
    id: id ?? this.id,
    meta: meta ?? this.meta,
    name: name ?? this.name,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}

@HiveType(typeId: 5)
class PelatihanMahasiswa {
  @HiveField(1)
  final int? id;
  @HiveField(2)
  final String? konsulenId;
  @HiveField(3)
  final String? mahasiswaId;
  @HiveField(4)
  final String? pelatihanId;
  @HiveField(5)
  final String? rumahSakitId;
  @HiveField(6)
  final String? statusApplikasiId;
  @HiveField(7)
  final String? tanggalBerakhir;
  @HiveField(8)
  final String? tanggalMulai;

  PelatihanMahasiswa({
    this.id,
    this.konsulenId,
    this.mahasiswaId,
    this.pelatihanId,
    this.rumahSakitId,
    this.statusApplikasiId,
    this.tanggalBerakhir,
    this.tanggalMulai,
  });

  PelatihanMahasiswa copyWith({
    int? id,
    String? konsulenId,
    String? mahasiswaId,
    String? pelatihanId,
    String? rumahSakitId,
    String? statusApplikasiId,
    String? tanggalBerakhir,
    String? tanggalMulai,
  }) => PelatihanMahasiswa(
    id: id ?? this.id,
    konsulenId: konsulenId ?? this.konsulenId,
    mahasiswaId: mahasiswaId ?? this.mahasiswaId,
    pelatihanId: pelatihanId ?? this.pelatihanId,
    rumahSakitId: rumahSakitId ?? this.rumahSakitId,
    statusApplikasiId: statusApplikasiId ?? this.statusApplikasiId,
    tanggalBerakhir: tanggalBerakhir ?? this.tanggalBerakhir,
    tanggalMulai: tanggalMulai ?? this.tanggalMulai,
  );
}

@HiveType(typeId: 6)
class PenilaianEtikaMahasiswa {
  @HiveField(1)
  final String? feedback;
  @HiveField(2)
  final int? id;
  @HiveField(3)
  final String? konsulenId;
  @HiveField(4)
  final String? mahasiswaId;
  @HiveField(5)
  final String? notes;
  @HiveField(6)
  final String? pelatihanMahasiswaId;
  @HiveField(7)
  final String? recordDate;

  PenilaianEtikaMahasiswa({
    this.feedback,
    this.id,
    this.konsulenId,
    this.mahasiswaId,
    this.notes,
    this.pelatihanMahasiswaId,
    this.recordDate,
  });

  PenilaianEtikaMahasiswa copyWith({
    String? feedback,
    int? id,
    String? konsulenId,
    String? mahasiswaId,
    String? notes,
    String? pelatihanMahasiswaId,
    String? recordDate,
  }) => PenilaianEtikaMahasiswa(
    feedback: feedback ?? this.feedback,
    id: id ?? this.id,
    konsulenId: konsulenId ?? this.konsulenId,
    mahasiswaId: mahasiswaId ?? this.mahasiswaId,
    notes: notes ?? this.notes,
    pelatihanMahasiswaId: pelatihanMahasiswaId ?? this.pelatihanMahasiswaId,
    recordDate: recordDate ?? this.recordDate,
  );
}

@HiveType(typeId: 7)
class Province {
  @HiveField(1)
  final String code;
  @HiveField(2)
  final String createdAt;
  @HiveField(3)
  final int id;
  @HiveField(4)
  final String meta;
  @HiveField(5)
  final String name;
  @HiveField(6)
  final String updatedAt;

  Province({
    required this.code,
    required this.createdAt,
    required this.id,
    required this.meta,
    required this.name,
    required this.updatedAt,
  });

  Province copyWith({
    String? code,
    String? createdAt,
    int? id,
    String? meta,
    String? name,
    String? updatedAt,
  }) => Province(
    code: code ?? this.code,
    createdAt: createdAt ?? this.createdAt,
    id: id ?? this.id,
    meta: meta ?? this.meta,
    name: name ?? this.name,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}

@HiveType(typeId: 8)
class RumahSakit {
  @HiveField(1)
  final String alamat;
  @HiveField(2)
  final String cityId;
  @HiveField(3)
  final String deskripsi;
  @HiveField(4)
  final String districtId;
  @HiveField(5)
  final int id;
  @HiveField(6)
  final String jenis;
  @HiveField(7)
  final String nama;
  @HiveField(8)
  final Pivot pivot;
  @HiveField(9)
  final String postalCode;
  @HiveField(10)
  final String provinceId;
  @HiveField(11)
  final String villageId;

  RumahSakit({
    required this.alamat,
    required this.cityId,
    required this.deskripsi,
    required this.districtId,
    required this.id,
    required this.jenis,
    required this.nama,
    required this.pivot,
    required this.postalCode,
    required this.provinceId,
    required this.villageId,
  });

  RumahSakit copyWith({
    String? alamat,
    String? cityId,
    String? deskripsi,
    String? districtId,
    int? id,
    String? jenis,
    String? nama,
    Pivot? pivot,
    String? postalCode,
    String? provinceId,
    String? villageId,
  }) => RumahSakit(
    alamat: alamat ?? this.alamat,
    cityId: cityId ?? this.cityId,
    deskripsi: deskripsi ?? this.deskripsi,
    districtId: districtId ?? this.districtId,
    id: id ?? this.id,
    jenis: jenis ?? this.jenis,
    nama: nama ?? this.nama,
    pivot: pivot ?? this.pivot,
    postalCode: postalCode ?? this.postalCode,
    provinceId: provinceId ?? this.provinceId,
    villageId: villageId ?? this.villageId,
  );
}

@HiveType(typeId: 9)
class Pivot {
  @HiveField(1)
  final String konsulenId;
  @HiveField(2)
  final String rumahSakitId;

  Pivot({required this.konsulenId, required this.rumahSakitId});

  Pivot copyWith({String? konsulenId, String? rumahSakitId}) => Pivot(
    konsulenId: konsulenId ?? this.konsulenId,
    rumahSakitId: rumahSakitId ?? this.rumahSakitId,
  );
}

@HiveType(typeId: 10)
class Universita {
  @HiveField(1)
  final String alamat;
  @HiveField(2)
  final String cityId;
  @HiveField(3)
  final String deskripsi;
  @HiveField(4)
  final Details details;
  @HiveField(5)
  final String districtId;
  @HiveField(6)
  final String email;
  @HiveField(7)
  final int id;
  @HiveField(8)
  final String logo;
  @HiveField(9)
  final String nama;
  @HiveField(10)
  final String noTelp;
  @HiveField(11)
  final String postalCode;
  @HiveField(12)
  final String provinceId;
  @HiveField(13)
  final String slug;
  @HiveField(14)
  final String userId;
  @HiveField(15)
  final String villageId;
  @HiveField(16)
  final String website;

  Universita({
    required this.alamat,
    required this.cityId,
    required this.deskripsi,
    required this.details,
    required this.districtId,
    required this.email,
    required this.id,
    required this.logo,
    required this.nama,
    required this.noTelp,
    required this.postalCode,
    required this.provinceId,
    required this.slug,
    required this.userId,
    required this.villageId,
    required this.website,
  });

  Universita copyWith({
    String? alamat,
    String? cityId,
    String? deskripsi,
    Details? details,
    String? districtId,
    String? email,
    int? id,
    String? logo,
    String? nama,
    String? noTelp,
    String? postalCode,
    String? provinceId,
    String? slug,
    String? userId,
    String? villageId,
    String? website,
  }) => Universita(
    alamat: alamat ?? this.alamat,
    cityId: cityId ?? this.cityId,
    deskripsi: deskripsi ?? this.deskripsi,
    details: details ?? this.details,
    districtId: districtId ?? this.districtId,
    email: email ?? this.email,
    id: id ?? this.id,
    logo: logo ?? this.logo,
    nama: nama ?? this.nama,
    noTelp: noTelp ?? this.noTelp,
    postalCode: postalCode ?? this.postalCode,
    provinceId: provinceId ?? this.provinceId,
    slug: slug ?? this.slug,
    userId: userId ?? this.userId,
    villageId: villageId ?? this.villageId,
    website: website ?? this.website,
  );
}

@HiveType(typeId: 11)
class Details {
  @HiveField(1)
  final String konsulenId;
  @HiveField(2)
  final String universitasId;

  Details({required this.konsulenId, required this.universitasId});

  Details copyWith({String? konsulenId, String? universitasId}) => Details(
    konsulenId: konsulenId ?? this.konsulenId,
    universitasId: universitasId ?? this.universitasId,
  );
}

@HiveType(typeId: 12)
class User {
  @HiveField(1)
  final String createdAt;
  @HiveField(2)
  final String email;
  @HiveField(3)
  final int id;
  @HiveField(4)
  final String langId;
  @HiveField(5)
  final String? lastLogin;
  @HiveField(6)
  final String loginStatus;
  @HiveField(7)
  final String name;
  @HiveField(8)
  final String status;
  @HiveField(9)
  final String updatedAt;
  @HiveField(10)
  final String username;
  @HiveField(11)
  final dynamic verificationAt;
  @HiveField(12)
  final String? verificationCode;

  User({
    required this.createdAt,
    required this.email,
    required this.id,
    required this.langId,
    required this.lastLogin,
    required this.loginStatus,
    required this.name,
    required this.status,
    required this.updatedAt,
    required this.username,
    required this.verificationAt,
    required this.verificationCode,
  });

  User copyWith({
    String? createdAt,
    String? email,
    int? id,
    String? langId,
    String? lastLogin,
    String? loginStatus,
    String? name,
    String? status,
    String? updatedAt,
    String? username,
    dynamic verificationAt,
    String? verificationCode,
  }) => User(
    createdAt: createdAt ?? this.createdAt,
    email: email ?? this.email,
    id: id ?? this.id,
    langId: langId ?? this.langId,
    lastLogin: lastLogin ?? this.lastLogin,
    loginStatus: loginStatus ?? this.loginStatus,
    name: name ?? this.name,
    status: status ?? this.status,
    updatedAt: updatedAt ?? this.updatedAt,
    username: username ?? this.username,
    verificationAt: verificationAt ?? this.verificationAt,
    verificationCode: verificationCode ?? this.verificationCode,
  );
}

@HiveType(typeId: 13)
class Village {
  @HiveField(1)
  final String code;
  @HiveField(2)
  final String createdAt;
  @HiveField(3)
  final String districtCode;
  @HiveField(4)
  final int id;
  @HiveField(5)
  final String meta;
  @HiveField(6)
  final String name;
  @HiveField(7)
  final String updatedAt;

  Village({
    required this.code,
    required this.createdAt,
    required this.districtCode,
    required this.id,
    required this.meta,
    required this.name,
    required this.updatedAt,
  });

  Village copyWith({
    String? code,
    String? createdAt,
    String? districtCode,
    int? id,
    String? meta,
    String? name,
    String? updatedAt,
  }) => Village(
    code: code ?? this.code,
    createdAt: createdAt ?? this.createdAt,
    districtCode: districtCode ?? this.districtCode,
    id: id ?? this.id,
    meta: meta ?? this.meta,
    name: name ?? this.name,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
