import 'dart:convert';

// Abstract base class for user
abstract class AuthUser {}

// Mahasiswa user
class MahasiswaUser extends AuthUser {
  final Mahasiswa mahasiswa;
  final Universita? universitas;
  final List<Role>? roles;
  final List<FcmToken>? fcmTokens;
  final int? id;
  final String? name;
  final String? username;
  final String? email;

  MahasiswaUser({
    required this.mahasiswa,
    this.universitas,
    this.roles,
    this.fcmTokens,
    this.id,
    this.name,
    this.username,
    this.email,
  });
}

// Konsulen user
class KonsulenUser extends AuthUser {
  final Konsulen konsulen;
  final Universita? universitas;
  final List<Role>? roles;
  final List<FcmToken>? fcmTokens;
  final int? id;
  final String? name;
  final String? username;
  final String? email;

  KonsulenUser({
    required this.konsulen,
    this.universitas,
    this.roles,
    this.fcmTokens,
    this.id,
    this.name,
    this.username,
    this.email,
  });
}

LoginResponseModel loginResponseModelFromJson(String str) =>
    LoginResponseModel.fromJson(json.decode(str));

String loginResponseModelToJson(LoginResponseModel data) =>
    json.encode(data.toJson());

class LoginResponseModel {
  int? status;
  String? statusMessage;
  String? accessToken;
  String? tokenType;
  int? expired;
  AuthUser? user;

  LoginResponseModel({
    this.status,
    this.statusMessage,
    this.accessToken,
    this.tokenType,
    this.expired,
    this.user,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    final userJson = json['user'];
    AuthUser? user;
    if (userJson != null) {
      if (userJson['mahasiswa'] != null &&
          userJson['mahasiswa'] is Map<String, dynamic>) {
        user = MahasiswaUser(
          mahasiswa: Mahasiswa.fromJson(userJson['mahasiswa']),
          universitas:
              userJson['universitas'] != null &&
                      userJson['universitas'] is Map<String, dynamic>
                  ? Universita.fromJson(userJson['universitas'])
                  : null,
          roles:
              userJson['roles'] != null
                  ? List<Role>.from(
                    userJson['roles'].map((x) => Role.fromJson(x)),
                  )
                  : [],
          fcmTokens:
              userJson['fcm_tokens'] != null
                  ? List<FcmToken>.from(
                    userJson['fcm_tokens'].map((x) => FcmToken.fromJson(x)),
                  )
                  : [],
          id: userJson['id'],
          name: userJson['name'],
          username: userJson['username'],
          email: userJson['email'],
        );
      } else if (userJson['konsulen'] != null &&
          userJson['konsulen'] is Map<String, dynamic>) {
        user = KonsulenUser(
          konsulen: Konsulen.fromJson(userJson['konsulen']),
          universitas:
              userJson['universitas'] != null &&
                      userJson['universitas'] is Map<String, dynamic>
                  ? Universita.fromJson(userJson['universitas'])
                  : null,
          roles:
              userJson['roles'] != null
                  ? List<Role>.from(
                    userJson['roles'].map((x) => Role.fromJson(x)),
                  )
                  : [],
          fcmTokens:
              userJson['fcm_tokens'] != null
                  ? List<FcmToken>.from(
                    userJson['fcm_tokens'].map((x) => FcmToken.fromJson(x)),
                  )
                  : [],
          id: userJson['id'],
          name: userJson['name'],
          username: userJson['username'],
          email: userJson['email'],
        );
      }
    }
    return LoginResponseModel(
      status: json["status"],
      statusMessage: json["statusMessage"],
      accessToken: json["access_token"],
      tokenType: json["token_type"],
      expired: json["expired"],
      user: user,
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "access_token": accessToken,
    "token_type": tokenType,
    "expired": expired,
    // user serialization can be implemented as needed
  };
}

class FcmToken {
  int? id;
  String? userId;
  String? fcmToken;

  FcmToken({this.id, this.userId, this.fcmToken});

  FcmToken copyWith({int? id, String? userId, String? fcmToken}) => FcmToken(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    fcmToken: fcmToken ?? this.fcmToken,
  );

  factory FcmToken.fromJson(Map<String, dynamic> json) => FcmToken(
    id: json["id"],
    userId: json["user_id"],
    fcmToken: json["fcm_token"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "fcm_token": fcmToken,
  };
}

class Konsulen {
  int? id;
  String? nama;
  // String? kode;
  // String? kodeBpjs;
  // String? lulusan;
  // String? spesialisasi;
  String? avatar;
  // String? nik;
  // String? nip;
  // String? userId;
  // dynamic alamat;
  // dynamic postalCode;
  // dynamic villageId;
  // dynamic districtId;
  // dynamic cityId;
  // dynamic provinceId;
  // dynamic noTelp;
  // List<RumahSakit>? rumahSakits;
  // List<Universita>? universitas;

  Konsulen({
    this.id,
    this.nama,
    // this.kode,
    // this.kodeBpjs,
    // this.lulusan,
    // this.spesialisasi,
    this.avatar,
    // this.nik,
    // this.nip,
    // this.userId,
    // this.alamat,
    // this.postalCode,
    // this.villageId,
    // this.districtId,
    // this.cityId,
    // this.provinceId,
    // this.noTelp,
    // this.rumahSakits,
    // this.universitas,
  });

  Konsulen copyWith({
    int? id,
    String? nama,
    // String? kode,
    // String? kodeBpjs,
    // String? lulusan,
    // String? spesialisasi,
    String? avatar,
    // String? nik,
    // String? nip,
    // String? userId,
    // dynamic alamat,
    // dynamic postalCode,
    // dynamic villageId,
    // dynamic districtId,
    // dynamic cityId,
    // dynamic provinceId,
    // dynamic noTelp,
    // List<RumahSakit>? rumahSakits,
    // List<Universita>? universitas,
  }) => Konsulen(
    id: id ?? this.id,
    nama: nama ?? this.nama,
    // kode: kode ?? this.kode,
    // kodeBpjs: kodeBpjs ?? this.kodeBpjs,
    // lulusan: lulusan ?? this.lulusan,
    // spesialisasi: spesialisasi ?? this.spesialisasi,
    avatar: avatar ?? this.avatar,
    // nik: nik ?? this.nik,
    // nip: nip ?? this.nip,
    // userId: userId ?? this.userId,
    // alamat: alamat ?? this.alamat,
    // postalCode: postalCode ?? this.postalCode,
    // villageId: villageId ?? this.villageId,
    // districtId: districtId ?? this.districtId,
    // cityId: cityId ?? this.cityId,
    // provinceId: provinceId ?? this.provinceId,
    // noTelp: noTelp ?? this.noTelp,
    // rumahSakits: rumahSakits ?? this.rumahSakits,
    // universitas: universitas ?? this.universitas,
  );

  factory Konsulen.fromJson(Map<String, dynamic> json) => Konsulen(
    id: json["id"],
    nama: json["nama"],
    // kode: json["kode"],
    // kodeBpjs: json["kode_bpjs"],
    // lulusan: json["lulusan"],
    // spesialisasi: json["spesialisasi"],
    avatar: json["avatar"],
    // nik: json["nik"],
    // nip: json["nip"],
    // userId: json["user_id"],
    // alamat: json["alamat"],
    // postalCode: json["postal_code"],
    // villageId: json["village_id"],
    // districtId: json["district_id"],
    // cityId: json["city_id"],
    // provinceId: json["province_id"],
    // noTelp: json["no_telp"],
    // rumahSakits: List<RumahSakit>.from(
    //   json["rumah_sakits"].map((x) => RumahSakit.fromJson(x)),
    // ),
    // universitas: List<Universita>.from(
    //   json["universitas"].map((x) => Universita.fromJson(x)),
    // ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    // "kode": kode,
    // "kode_bpjs": kodeBpjs,
    // "lulusan": lulusan,
    // "spesialisasi": spesialisasi,
    "avatar": avatar,
    // "nik": nik,
    // "nip": nip,
    // "user_id": userId,
    // "alamat": alamat,
    // "postal_code": postalCode,
    // "village_id": villageId,
    // "district_id": districtId,
    // "city_id": cityId,
    // "province_id": provinceId,
    // "no_telp": noTelp,
    // "rumah_sakits": List<dynamic>.from(rumahSakits!.map((x) => x.toJson())),
    // "universitas": List<dynamic>.from(universitas!.map((x) => x.toJson())),
  };
}

class RumahSakit {
  int? id;
  String? nama;
  String? deskripsi;
  String? jenis;
  String? alamat;
  String? postalCode;
  String? villageId;
  String? cityId;
  String? provinceId;
  String? districtId;
  Pivot? pivot;

  RumahSakit({
    this.id,
    this.nama,
    this.deskripsi,
    this.jenis,
    this.alamat,
    this.postalCode,
    this.villageId,
    this.cityId,
    this.provinceId,
    this.districtId,
    this.pivot,
  });

  RumahSakit copyWith({
    int? id,
    String? nama,
    String? deskripsi,
    String? jenis,
    String? alamat,
    String? postalCode,
    String? villageId,
    String? cityId,
    String? provinceId,
    String? districtId,
    Pivot? pivot,
  }) => RumahSakit(
    id: id ?? this.id,
    nama: nama ?? this.nama,
    deskripsi: deskripsi ?? this.deskripsi,
    jenis: jenis ?? this.jenis,
    alamat: alamat ?? this.alamat,
    postalCode: postalCode ?? this.postalCode,
    villageId: villageId ?? this.villageId,
    cityId: cityId ?? this.cityId,
    provinceId: provinceId ?? this.provinceId,
    districtId: districtId ?? this.districtId,
    pivot: pivot ?? this.pivot,
  );

  factory RumahSakit.fromJson(Map<String, dynamic> json) => RumahSakit(
    id: json["id"],
    nama: json["nama"],
    deskripsi: json["deskripsi"],
    jenis: json["jenis"],
    alamat: json["alamat"],
    postalCode: json["postal_code"],
    villageId: json["village_id"],
    cityId: json["city_id"],
    provinceId: json["province_id"],
    districtId: json["district_id"],
    pivot: json["pivot"] != null ? Pivot.fromJson(json["pivot"]) : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "deskripsi": deskripsi,
    "jenis": jenis,
    "alamat": alamat,
    "postal_code": postalCode,
    "village_id": villageId,
    "city_id": cityId,
    "province_id": provinceId,
    "district_id": districtId,
    "pivot": pivot?.toJson(),
  };
}

class Pivot {
  String? konsulenId;
  String? rumahSakitId;

  Pivot({this.konsulenId, this.rumahSakitId});

  Pivot copyWith({String? konsulenId, String? rumahSakitId}) => Pivot(
    konsulenId: konsulenId ?? this.konsulenId,
    rumahSakitId: rumahSakitId ?? this.rumahSakitId,
  );

  factory Pivot.fromJson(Map<String, dynamic> json) => Pivot(
    konsulenId: json["konsulen_id"],
    rumahSakitId: json["rumah_sakit_id"],
  );

  Map<String, dynamic> toJson() => {
    "konsulen_id": konsulenId,
    "rumah_sakit_id": rumahSakitId,
  };
}

class Universita {
  int? id;
  String? nama;
  String? slug;
  String? deskripsi;
  String? alamat;
  String? noTelp;
  String? email;
  String? website;
  String? logo;
  String? postalCode;
  String? villageId;
  String? districtId;
  String? cityId;
  String? provinceId;
  String? userId;
  UniversitasDetails? details;

  Universita({
    this.id,
    this.nama,
    this.slug,
    this.deskripsi,
    this.alamat,
    this.noTelp,
    this.email,
    this.website,
    this.logo,
    this.postalCode,
    this.villageId,
    this.districtId,
    this.cityId,
    this.provinceId,
    this.userId,
    this.details,
  });

  Universita copyWith({
    int? id,
    String? nama,
    String? slug,
    String? deskripsi,
    String? alamat,
    String? noTelp,
    String? email,
    String? website,
    String? logo,
    String? postalCode,
    String? villageId,
    String? districtId,
    String? cityId,
    String? provinceId,
    String? userId,
    UniversitasDetails? details,
  }) => Universita(
    id: id ?? this.id,
    nama: nama ?? this.nama,
    slug: slug ?? this.slug,
    deskripsi: deskripsi ?? this.deskripsi,
    alamat: alamat ?? this.alamat,
    noTelp: noTelp ?? this.noTelp,
    email: email ?? this.email,
    website: website ?? this.website,
    logo: logo ?? this.logo,
    postalCode: postalCode ?? this.postalCode,
    villageId: villageId ?? this.villageId,
    districtId: districtId ?? this.districtId,
    cityId: cityId ?? this.cityId,
    provinceId: provinceId ?? this.provinceId,
    userId: userId ?? this.userId,
    details: details ?? this.details,
  );

  factory Universita.fromJson(Map<String, dynamic> json) => Universita(
    id: json["id"],
    nama: json["nama"],
    slug: json["slug"],
    deskripsi: json["deskripsi"],
    alamat: json["alamat"],
    noTelp: json["no_telp"],
    email: json["email"],
    website: json["website"],
    logo: json["logo"],
    postalCode: json["postal_code"],
    villageId: json["village_id"],
    districtId: json["district_id"],
    cityId: json["city_id"],
    provinceId: json["province_id"],
    userId: json["user_id"],
    details:
        json["details"] != null
            ? UniversitasDetails.fromJson(json["details"])
            : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "slug": slug,
    "deskripsi": deskripsi,
    "alamat": alamat,
    "no_telp": noTelp,
    "email": email,
    "website": website,
    "logo": logo,
    "postal_code": postalCode,
    "village_id": villageId,
    "district_id": districtId,
    "city_id": cityId,
    "province_id": provinceId,
    "user_id": userId,
    "details": details?.toJson(),
  };
}

class UniversitasDetails {
  String? konsulenId;
  String? universitasId;

  UniversitasDetails({this.konsulenId, this.universitasId});

  UniversitasDetails copyWith({String? konsulenId, String? universitasId}) =>
      UniversitasDetails(
        konsulenId: konsulenId ?? this.konsulenId,
        universitasId: universitasId ?? this.universitasId,
      );

  factory UniversitasDetails.fromJson(Map<String, dynamic> json) =>
      UniversitasDetails(
        konsulenId: json["konsulen_id"],
        universitasId: json["universitas_id"],
      );

  Map<String, dynamic> toJson() => {
    "konsulen_id": konsulenId,
    "universitas_id": universitasId,
  };
}

class Mahasiswa {
  int? id;
  String? userId;
  String? universitasId;
  String? nama;
  String? nik;
  String? nim;
  String? tempatLahir;
  DateTime? tanggalLahir;
  String? noTelp;
  String? tahunAngkatan;
  String? avatar;
  String? jurusan;
  String? provinceId;
  String? cityId;
  String? districtId;
  String? villageId;
  String? postalCode;
  String? alamat;
  List<Pelatihan>? pelatihans;
  Universita? universitas;
  List<dynamic>? tingkatSemester;

  Mahasiswa({
    this.id,
    this.userId,
    this.universitasId,
    this.nama,
    this.nik,
    this.nim,
    this.tempatLahir,
    this.tanggalLahir,
    this.noTelp,
    this.tahunAngkatan,
    this.avatar,
    this.jurusan,
    this.provinceId,
    this.cityId,
    this.districtId,
    this.villageId,
    this.postalCode,
    this.alamat,
    this.pelatihans,
    this.universitas,
    this.tingkatSemester,
  });

  Mahasiswa copyWith({
    int? id = 0,
    String? userId,
    String? universitasId,
    String? nama,
    String? nik,
    String? nim,
    String? tempatLahir,
    DateTime? tanggalLahir,
    String? noTelp,
    String? tahunAngkatan,
    String? avatar,
    String? jurusan,
    String? provinceId,
    String? cityId,
    String? districtId,
    String? villageId,
    String? postalCode,
    String? alamat,
    List<Pelatihan>? pelatihans,
    Universita? universitas,
    List<dynamic>? tingkatSemester,
  }) => Mahasiswa(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    universitasId: universitasId ?? this.universitasId,
    nama: nama ?? this.nama,
    nik: nik ?? this.nik,
    nim: nim ?? this.nim,
    tempatLahir: tempatLahir ?? this.tempatLahir,
    tanggalLahir: tanggalLahir ?? this.tanggalLahir,
    noTelp: noTelp ?? this.noTelp,
    tahunAngkatan: tahunAngkatan ?? this.tahunAngkatan,
    avatar: avatar ?? this.avatar,
    jurusan: jurusan ?? this.jurusan,
    provinceId: provinceId ?? this.provinceId,
    cityId: cityId ?? this.cityId,
    districtId: districtId ?? this.districtId,
    villageId: villageId ?? this.villageId,
    postalCode: postalCode ?? this.postalCode,
    alamat: alamat ?? this.alamat,
    pelatihans: pelatihans ?? this.pelatihans,
    universitas: universitas ?? this.universitas,
    tingkatSemester: tingkatSemester ?? this.tingkatSemester,
  );

  factory Mahasiswa.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Mahasiswa();

    return Mahasiswa(
      id:
          json["id"] is int
              ? json["id"]
              : int.tryParse(json["id"]?.toString() ?? ''),

      userId: json["user_id"]?.toString(),
      universitasId: json["universitas_id"]?.toString(),
      nama: json["nama"]?.toString(),
      nik: json["nik"]?.toString(),
      nim: json["nim"]?.toString(),
      tempatLahir: json["tempat_lahir"]?.toString(),
      tanggalLahir:
          json["tanggal_lahir"] != null
              ? DateTime.tryParse(json["tanggal_lahir"])
              : null,
      noTelp: json["no_telp"]?.toString(),
      tahunAngkatan: json["tahun_angkatan"]?.toString(),
      avatar: json["avatar"]?.toString(),
      jurusan: json["jurusan"]?.toString(),
      provinceId: json["province_id"]?.toString(),
      cityId: json["city_id"]?.toString(),
      districtId: json["district_id"]?.toString(),
      villageId: json["village_id"]?.toString(),
      postalCode: json["postal_code"]?.toString(),
      alamat: json["alamat"]?.toString(),
      pelatihans:
          json["pelatihans"] != null
              ? List<Pelatihan>.from(
                (json["pelatihans"] as List).map((x) => Pelatihan.fromJson(x)),
              )
              : [],
      universitas:
          json["universitas"] != null
              ? Universita.fromJson(json["universitas"])
              : null,
      tingkatSemester:
          json["tingkat_semester"] != null
              ? List<dynamic>.from(json["tingkat_semester"])
              : [],
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "universitas_id": universitasId,
    "nama": nama,
    "nik": nik,
    "nim": nim,
    "tempat_lahir": tempatLahir,
    "tanggal_lahir":
        tanggalLahir != null
            ? "${tanggalLahir!.year.toString().padLeft(4, '0')}-${tanggalLahir!.month.toString().padLeft(2, '0')}-${tanggalLahir!.day.toString().padLeft(2, '0')}"
            : null,
    "no_telp": noTelp,
    "tahun_angkatan": tahunAngkatan,
    "avatar": avatar,
    "jurusan": jurusan,
    "province_id": provinceId,
    "city_id": cityId,
    "district_id": districtId,
    "village_id": villageId,
    "postal_code": postalCode,
    "alamat": alamat,
    "pelatihans":
        pelatihans != null
            ? List<dynamic>.from(pelatihans!.map((x) => x.toJson()))
            : [],
    "universitas": universitas?.toJson(),
    "tingkat_semester": tingkatSemester ?? [],
  };
}

class Pelatihan {
  int? id;
  String? nama;
  String? deskripsi;
  DateTime? waktuMulaiPelatihan;
  DateTime? waktuBerakhirPelatihan;
  PelatihanMahasiswa? pelatihanMahasiswa;

  Pelatihan({
    this.id,
    this.nama,
    this.deskripsi,
    this.waktuMulaiPelatihan,
    this.waktuBerakhirPelatihan,
    this.pelatihanMahasiswa,
  });

  Pelatihan copyWith({
    int? id,
    String? nama,
    String? deskripsi,
    DateTime? waktuMulaiPelatihan,
    DateTime? waktuBerakhirPelatihan,
    PelatihanMahasiswa? pelatihanMahasiswa,
  }) => Pelatihan(
    id: id ?? this.id,
    nama: nama ?? this.nama,
    deskripsi: deskripsi ?? this.deskripsi,
    waktuMulaiPelatihan: waktuMulaiPelatihan ?? this.waktuMulaiPelatihan,
    waktuBerakhirPelatihan:
        waktuBerakhirPelatihan ?? this.waktuBerakhirPelatihan,
    pelatihanMahasiswa: pelatihanMahasiswa ?? this.pelatihanMahasiswa,
  );

  factory Pelatihan.fromJson(Map<String, dynamic> json) => Pelatihan(
    id: json["id"],
    nama: json["nama"],
    deskripsi: json["deskripsi"],
    waktuMulaiPelatihan: DateTime.parse(json["waktu_mulai_pelatihan"]),
    waktuBerakhirPelatihan: DateTime.parse(json["waktu_berakhir_pelatihan"]),
    pelatihanMahasiswa: PelatihanMahasiswa.fromJson(
      json["pelatihan_mahasiswa"],
    ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "deskripsi": deskripsi,
    "waktu_mulai_pelatihan": waktuMulaiPelatihan?.toIso8601String(),
    "waktu_berakhir_pelatihan": waktuBerakhirPelatihan?.toIso8601String(),
    "pelatihan_mahasiswa": pelatihanMahasiswa?.toJson(),
  };
}

class PelatihanMahasiswa {
  String? mahasiswaId;
  String? pelatihanId;
  String? id;
  String? statusApplikasiId;
  String? rumahSakitId;
  DateTime? tanggalMulai;
  DateTime? tanggalBerakhir;
  String? konsulenId;

  PelatihanMahasiswa({
    this.mahasiswaId,
    this.pelatihanId,
    this.id,
    this.statusApplikasiId,
    this.rumahSakitId,
    this.tanggalMulai,
    this.tanggalBerakhir,
    this.konsulenId,
  });

  PelatihanMahasiswa copyWith({
    String? mahasiswaId,
    String? pelatihanId,
    String? id,
    String? statusApplikasiId,
    String? rumahSakitId,
    DateTime? tanggalMulai,
    DateTime? tanggalBerakhir,
    String? konsulenId,
  }) => PelatihanMahasiswa(
    mahasiswaId: mahasiswaId ?? this.mahasiswaId,
    pelatihanId: pelatihanId ?? this.pelatihanId,
    id: id ?? this.id,
    statusApplikasiId: statusApplikasiId ?? this.statusApplikasiId,
    rumahSakitId: rumahSakitId ?? this.rumahSakitId,
    tanggalMulai: tanggalMulai ?? this.tanggalMulai,
    tanggalBerakhir: tanggalBerakhir ?? this.tanggalBerakhir,
    konsulenId: konsulenId ?? this.konsulenId,
  );

  factory PelatihanMahasiswa.fromJson(Map<String, dynamic> json) =>
      PelatihanMahasiswa(
        mahasiswaId: json["mahasiswa_id"],
        pelatihanId: json["pelatihan_id"],
        id: json["id"],
        statusApplikasiId: json["status_applikasi_id"],
        rumahSakitId: json["rumah_sakit_id"],
        tanggalMulai: DateTime.parse(json["tanggal_mulai"]),
        tanggalBerakhir: DateTime.parse(json["tanggal_berakhir"]),
        konsulenId: json["konsulen_id"],
      );

  Map<String, dynamic> toJson() => {
    "mahasiswa_id": mahasiswaId,
    "pelatihan_id": pelatihanId,
    "id": id,
    "status_applikasi_id": statusApplikasiId,
    "rumah_sakit_id": rumahSakitId,
    "tanggal_mulai": tanggalMulai?.toIso8601String(),
    "tanggal_berakhir": tanggalBerakhir?.toIso8601String(),
    "konsulen_id": konsulenId,
  };
}

class Role {
  int? id;
  String? roleName;
  String? roleDesc;
  String? roleDefault;
  DateTime? createdAt;
  DateTime? updatedAt;
  RoleDetails? details;

  Role({
    this.id,
    this.roleName,
    // this.roleDesc,
    // this.roleDefault,
    // this.createdAt,
    // this.updatedAt,
    // this.details,
  });

  Role copyWith({
    int? id,
    String? roleName,
    // String? roleDesc,
    // String? roleDefault,
    // DateTime? createdAt,
    // DateTime? updatedAt,
    // RoleDetails? details,
  }) => Role(
    id: id ?? this.id,
    roleName: roleName ?? this.roleName,
    // roleDesc: roleDesc ?? this.roleDesc,
    // roleDefault: roleDefault ?? this.roleDefault,
    // createdAt: createdAt ?? this.createdAt,
    // updatedAt: updatedAt ?? this.updatedAt,
    // details: details ?? this.details,
  );

  factory Role.fromJson(Map<String, dynamic> json) => Role(
    id: json["id"],
    roleName: json["role_name"],
    // roleDesc: json["role_desc"],
    // roleDefault: json["role_default"],
    // createdAt: DateTime.parse(json["created_at"]),
    // updatedAt: DateTime.parse(json["updated_at"]),
    // details: RoleDetails.fromJson(json["details"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "role_name": roleName,
    // "role_desc": roleDesc,
    // "role_default": roleDefault,
    // "created_at": createdAt?.toIso8601String(),
    // "updated_at": updatedAt?.toIso8601String(),
    // "details": details?.toJson(),
  };
}

class RoleDetails {
  String? userId;
  String? roleId;

  RoleDetails({this.userId, this.roleId});

  RoleDetails copyWith({String? userId, String? roleId}) =>
      RoleDetails(userId: userId ?? this.userId, roleId: roleId ?? this.roleId);

  factory RoleDetails.fromJson(Map<String, dynamic> json) =>
      RoleDetails(userId: json["user_id"], roleId: json["role_id"]);

  Map<String, dynamic> toJson() => {"user_id": userId, "role_id": roleId};
}
