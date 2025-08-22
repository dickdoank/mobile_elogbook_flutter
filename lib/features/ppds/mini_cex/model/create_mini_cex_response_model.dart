// create_mini_cex_response_model.dart
// Null-safe + empty() factories

import 'dart:convert';

CreateMiniCexResponseModel createMiniCexResponseModelFromJson(String str) =>
    CreateMiniCexResponseModel.fromJson(
      json.decode(str) as Map<String, dynamic>,
    );

String createMiniCexResponseModelToJson(CreateMiniCexResponseModel data) =>
    json.encode(data.toJson());

// ---------- helpers ----------
DateTime _parseDate(String? v) =>
    v == null
        ? DateTime(1970, 1, 1)
        : (DateTime.tryParse(v) ?? DateTime(1970, 1, 1));

// ---------- root ----------
class CreateMiniCexResponseModel {
  final int status;
  final String statusMessage;
  final CreateMiniCexData data;

  CreateMiniCexResponseModel({
    required this.status,
    required this.statusMessage,
    required this.data,
  });

  factory CreateMiniCexResponseModel.empty() => CreateMiniCexResponseModel(
    status: 0,
    statusMessage: '',
    data: CreateMiniCexData.empty(),
  );

  factory CreateMiniCexResponseModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return CreateMiniCexResponseModel.empty();
    return CreateMiniCexResponseModel(
      status: (json['status'] ?? 0) as int,
      statusMessage: (json['statusMessage'] ?? '') as String,
      data: CreateMiniCexData.fromJson(json['data'] as Map<String, dynamic>?),
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'statusMessage': statusMessage,
    'data': data.toJson(),
  };
}

// ---------- data ----------
class CreateMiniCexData {
  final int pelatihanMahasiswaId;
  final int mahasiswaId;
  final int konsulenId;
  final int statusId;
  final int pasienId;
  final int divisiUjianId;
  final int departementId;
  final int focusUjianId;
  final String namaUjian;
  final DateTime tanggalWaktuDiajukan;
  final DateTime estimateTanggalWaktuDilakukan;
  final DateTime tanggalWaktuDisetujui;
  final dynamic tanggalWaktuDilakukan;
  final dynamic tanggalWaktuSelesai;
  final dynamic desc;
  final String slug;
  final int id;
  final String curentUserRole;
  final NotificationResult notificationResult;
  final List<LevelOfComplexity> levelOfComplexity;
  final List<LevelOfComplexity> satisfying;
  final StudentTraining pelatihanMahasiswa;
  final Student mahasiswa;
  final Konsulen konsulen;
  final Status status;
  final Pasien pasien;
  final Departement divisi;
  final Departement departement;
  final Departement focus;
  final List<dynamic> penilaian;

  CreateMiniCexData({
    required this.pelatihanMahasiswaId,
    required this.mahasiswaId,
    required this.konsulenId,
    required this.statusId,
    required this.pasienId,
    required this.divisiUjianId,
    required this.departementId,
    required this.focusUjianId,
    required this.namaUjian,
    required this.tanggalWaktuDiajukan,
    required this.estimateTanggalWaktuDilakukan,
    required this.tanggalWaktuDisetujui,
    required this.tanggalWaktuDilakukan,
    required this.tanggalWaktuSelesai,
    required this.desc,
    required this.slug,
    required this.id,
    required this.curentUserRole,
    required this.notificationResult,
    required this.levelOfComplexity,
    required this.satisfying,
    required this.pelatihanMahasiswa,
    required this.mahasiswa,
    required this.konsulen,
    required this.status,
    required this.pasien,
    required this.divisi,
    required this.departement,
    required this.focus,
    required this.penilaian,
  });

  factory CreateMiniCexData.empty() => CreateMiniCexData(
    pelatihanMahasiswaId: 0,
    mahasiswaId: 0,
    konsulenId: 0,
    statusId: 0,
    pasienId: 0,
    divisiUjianId: 0,
    departementId: 0,
    focusUjianId: 0,
    namaUjian: '',
    tanggalWaktuDiajukan: DateTime(1970, 1, 1),
    estimateTanggalWaktuDilakukan: DateTime(1970, 1, 1),
    tanggalWaktuDisetujui: DateTime(1970, 1, 1),
    tanggalWaktuDilakukan: null,
    tanggalWaktuSelesai: null,
    desc: null,
    slug: '',
    id: 0,
    curentUserRole: '',
    notificationResult: NotificationResult.empty(),
    levelOfComplexity: const [],
    satisfying: const [],
    pelatihanMahasiswa: StudentTraining.empty(),
    mahasiswa: Student.empty(),
    konsulen: Konsulen.empty(),
    status: Status.empty(),
    pasien: Pasien.empty(),
    divisi: Departement.empty(),
    departement: Departement.empty(),
    focus: Departement.empty(),
    penilaian: const [],
  );

  factory CreateMiniCexData.fromJson(Map<String, dynamic>? json) {
    if (json == null) return CreateMiniCexData.empty();

    List<dynamic> _ls(dynamic v) => (v is List) ? v : const [];

    return CreateMiniCexData(
      pelatihanMahasiswaId: (json['pelatihan_mahasiswa_id'] ?? 0) as int,
      mahasiswaId: (json['mahasiswa_id'] ?? 0) as int,
      konsulenId: (json['konsulen_id'] ?? 0) as int,
      statusId: (json['status_id'] ?? 0) as int,
      pasienId: (json['pasien_id'] ?? 0) as int,
      divisiUjianId: (json['divisi_ujian_id'] ?? 0) as int,
      departementId: (json['departement_id'] ?? 0) as int,
      focusUjianId: (json['focus_ujian_id'] ?? 0) as int,
      namaUjian: (json['nama_ujian'] ?? '') as String,
      tanggalWaktuDiajukan: _parseDate(
        json['tanggal_waktu_diajukan'] as String?,
      ),
      estimateTanggalWaktuDilakukan: _parseDate(
        json['estimate_tanggal_waktu_dilakukan'] as String?,
      ),
      tanggalWaktuDisetujui: _parseDate(
        json['tanggal_waktu_disetujui'] as String?,
      ),
      tanggalWaktuDilakukan: json['tanggal_waktu_dilakukan'],
      tanggalWaktuSelesai: json['tanggal_waktu_selesai'],
      desc: json['desc'],
      slug: (json['slug'] ?? '') as String,
      id: (json['id'] ?? 0) as int,
      curentUserRole: (json['curentUserRole'] ?? '') as String,
      notificationResult: NotificationResult.fromJson(
        json['notificationResult'] as Map<String, dynamic>?,
      ),
      levelOfComplexity:
          _ls(json['level_of_complexity'])
              .map(
                (e) => LevelOfComplexity.fromJson(e as Map<String, dynamic>?),
              )
              .toList(),
      satisfying:
          _ls(json['satisfying'])
              .map(
                (e) => LevelOfComplexity.fromJson(e as Map<String, dynamic>?),
              )
              .toList(),
      pelatihanMahasiswa: StudentTraining.fromJson(
        json['pelatihan_mahasiswa'] as Map<String, dynamic>?,
      ),
      mahasiswa: Student.fromJson(json['mahasiswa'] as Map<String, dynamic>?),
      konsulen: Konsulen.fromJson(json['konsulen'] as Map<String, dynamic>?),
      status: Status.fromJson(json['status'] as Map<String, dynamic>?),
      pasien: Pasien.fromJson(json['pasien'] as Map<String, dynamic>?),
      divisi: Departement.fromJson(json['divisi'] as Map<String, dynamic>?),
      departement: Departement.fromJson(
        json['departement'] as Map<String, dynamic>?,
      ),
      focus: Departement.fromJson(json['focus'] as Map<String, dynamic>?),
      penilaian: List<dynamic>.from(_ls(json['penilaian'])),
    );
  }

  Map<String, dynamic> toJson() => {
    'pelatihan_mahasiswa_id': pelatihanMahasiswaId,
    'mahasiswa_id': mahasiswaId,
    'konsulen_id': konsulenId,
    'status_id': statusId,
    'pasien_id': pasienId,
    'divisi_ujian_id': divisiUjianId,
    'departement_id': departementId,
    'focus_ujian_id': focusUjianId,
    'nama_ujian': namaUjian,
    'tanggal_waktu_diajukan': tanggalWaktuDiajukan.toIso8601String(),
    'estimate_tanggal_waktu_dilakukan':
        estimateTanggalWaktuDilakukan.toIso8601String(),
    'tanggal_waktu_disetujui': tanggalWaktuDisetujui.toIso8601String(),
    'tanggal_waktu_dilakukan': tanggalWaktuDilakukan,
    'tanggal_waktu_selesai': tanggalWaktuSelesai,
    'desc': desc,
    'slug': slug,
    'id': id,
    'curentUserRole': curentUserRole,
    'notificationResult': notificationResult.toJson(),
    'level_of_complexity': levelOfComplexity.map((x) => x.toJson()).toList(),
    'satisfying': satisfying.map((x) => x.toJson()).toList(),
    'pelatihan_mahasiswa': pelatihanMahasiswa.toJson(),
    'mahasiswa': mahasiswa.toJson(),
    'konsulen': konsulen.toJson(),
    'status': status.toJson(),
    'pasien': pasien.toJson(),
    'divisi': divisi.toJson(),
    'departement': departement.toJson(),
    'focus': focus.toJson(),
    'penilaian': penilaian,
  };
}

// ---------- simple objects with empty() ----------
class Departement {
  final int id;
  final String name;
  final String desc;
  final String? rumahSakitId;

  Departement({
    required this.id,
    required this.name,
    required this.desc,
    this.rumahSakitId,
  });

  factory Departement.empty() =>
      Departement(id: 0, name: '', desc: '', rumahSakitId: null);

  factory Departement.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? Departement.empty()
          : Departement(
            id: (json['id'] ?? 0) as int,
            name: (json['name'] ?? '') as String,
            desc: (json['desc'] ?? '') as String,
            rumahSakitId: json['rumah_sakit_id']?.toString(),
          );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'desc': desc,
    'rumah_sakit_id': rumahSakitId,
  };
}

class Konsulen {
  final int id;
  final String nama;
  final String kode;
  final String kodeBpjs;
  final String lulusan;
  final String spesialisasi;
  final String avatar;
  final dynamic nik;
  final String nip;
  final String userId;
  final String alamat;
  final dynamic postalCode;
  final dynamic villageId;
  final dynamic districtId;
  final dynamic cityId;
  final dynamic provinceId;
  final dynamic noTelp;

  Konsulen({
    required this.id,
    required this.nama,
    required this.kode,
    required this.kodeBpjs,
    required this.lulusan,
    required this.spesialisasi,
    required this.avatar,
    required this.nik,
    required this.nip,
    required this.userId,
    required this.alamat,
    required this.postalCode,
    required this.villageId,
    required this.districtId,
    required this.cityId,
    required this.provinceId,
    required this.noTelp,
  });

  factory Konsulen.empty() => Konsulen(
    id: 0,
    nama: '',
    kode: '',
    kodeBpjs: '',
    lulusan: '',
    spesialisasi: '',
    avatar: '',
    nik: null,
    nip: '',
    userId: '',
    alamat: '',
    postalCode: null,
    villageId: null,
    districtId: null,
    cityId: null,
    provinceId: null,
    noTelp: null,
  );

  factory Konsulen.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? Konsulen.empty()
          : Konsulen(
            id: (json['id'] ?? 0) as int,
            nama: (json['nama'] ?? '') as String,
            kode: (json['kode'] ?? '') as String,
            kodeBpjs: (json['kode_bpjs'] ?? '') as String,
            lulusan: (json['lulusan'] ?? '') as String,
            spesialisasi: (json['spesialisasi'] ?? '') as String,
            avatar: (json['avatar'] ?? '') as String,
            nik: json['nik'],
            nip: (json['nip'] ?? '') as String,
            userId: (json['user_id'] ?? '') as String,
            alamat: (json['alamat'] ?? '') as String,
            postalCode: json['postal_code'],
            villageId: json['village_id'],
            districtId: json['district_id'],
            cityId: json['city_id'],
            provinceId: json['province_id'],
            noTelp: json['no_telp'],
          );

  Map<String, dynamic> toJson() => {
    'id': id,
    'nama': nama,
    'kode': kode,
    'kode_bpjs': kodeBpjs,
    'lulusan': lulusan,
    'spesialisasi': spesialisasi,
    'avatar': avatar,
    'nik': nik,
    'nip': nip,
    'user_id': userId,
    'alamat': alamat,
    'postal_code': postalCode,
    'village_id': villageId,
    'district_id': districtId,
    'city_id': cityId,
    'province_id': provinceId,
    'no_telp': noTelp,
  };
}

class LevelOfComplexity {
  final int id;
  final String ratingId;
  final String ujianId;
  final String raterRole;
  final String raterType;
  final String raterId;
  final Sender rater;
  final Rate rate;

  LevelOfComplexity({
    required this.id,
    required this.ratingId,
    required this.ujianId,
    required this.raterRole,
    required this.raterType,
    required this.raterId,
    required this.rater,
    required this.rate,
  });

  factory LevelOfComplexity.empty() => LevelOfComplexity(
    id: 0,
    ratingId: '',
    ujianId: '',
    raterRole: '',
    raterType: '',
    raterId: '',
    rater: Sender.empty(),
    rate: Rate.empty(),
  );

  factory LevelOfComplexity.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? LevelOfComplexity.empty()
          : LevelOfComplexity(
            id: (json['id'] ?? 0) as int,
            ratingId: (json['rating_id'] ?? '') as String,
            ujianId: (json['ujian_id'] ?? '') as String,
            raterRole: (json['rater_role'] ?? '') as String,
            raterType: (json['rater_type'] ?? '') as String,
            raterId: (json['rater_id'] ?? '') as String,
            rater: Sender.fromJson(json['rater'] as Map<String, dynamic>?),
            rate: Rate.fromJson(json['rate'] as Map<String, dynamic>?),
          );

  Map<String, dynamic> toJson() => {
    'id': id,
    'rating_id': ratingId,
    'ujian_id': ujianId,
    'rater_role': raterRole,
    'rater_type': raterType,
    'rater_id': raterId,
    'rater': rater.toJson(),
    'rate': rate.toJson(),
  };
}

class Rate {
  final int id;
  final String name;
  final dynamic romawiGrader;
  final String desc;
  final String type;
  final String groub;
  final String order;

  Rate({
    required this.id,
    required this.name,
    required this.romawiGrader,
    required this.desc,
    required this.type,
    required this.groub,
    required this.order,
  });

  factory Rate.empty() => Rate(
    id: 0,
    name: '',
    romawiGrader: null,
    desc: '',
    type: '',
    groub: '',
    order: '',
  );

  factory Rate.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? Rate.empty()
          : Rate(
            id: (json['id'] ?? 0) as int,
            name: (json['name'] ?? '') as String,
            romawiGrader: json['romawi_grader'],
            desc: (json['desc'] ?? '') as String,
            type: (json['type'] ?? '') as String,
            groub: (json['groub'] ?? '') as String,
            order: (json['order'] ?? '') as String,
          );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'romawi_grader': romawiGrader,
    'desc': desc,
    'type': type,
    'groub': groub,
    'order': order,
  };
}

class Sender {
  final int id;
  final String name;
  final String username;
  final String email;
  final String status;
  final String loginStatus;
  final DateTime lastLogin;
  final dynamic verificationAt;
  final String? verificationCode;
  final String langId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final dynamic logoutTime;

  Sender({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.status,
    required this.loginStatus,
    required this.lastLogin,
    required this.verificationAt,
    required this.verificationCode,
    required this.langId,
    required this.createdAt,
    required this.updatedAt,
    required this.logoutTime,
  });

  factory Sender.empty() => Sender(
    id: 0,
    name: '',
    username: '',
    email: '',
    status: '',
    loginStatus: '',
    lastLogin: DateTime(1970, 1, 1),
    verificationAt: null,
    verificationCode: null,
    langId: '',
    createdAt: DateTime(1970, 1, 1),
    updatedAt: DateTime(1970, 1, 1),
    logoutTime: null,
  );

  factory Sender.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? Sender.empty()
          : Sender(
            id: (json['id'] ?? 0) as int,
            name: (json['name'] ?? '') as String,
            username: (json['username'] ?? '') as String,
            email: (json['email'] ?? '') as String,
            status: (json['status'] ?? '') as String,
            loginStatus: (json['login_status'] ?? '') as String,
            lastLogin: _parseDate(json['last_login'] as String?),
            verificationAt: json['verification_at'],
            verificationCode: (json['verification_code'] as String?),
            langId: (json['lang_id'] ?? '') as String,
            createdAt: _parseDate(json['created_at'] as String?),
            updatedAt: _parseDate(json['updated_at'] as String?),
            logoutTime: json['logout_time'],
          );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'username': username,
    'email': email,
    'status': status,
    'login_status': loginStatus,
    'last_login': lastLogin.toIso8601String(),
    'verification_at': verificationAt,
    'verification_code': verificationCode,
    'lang_id': langId,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
    'logout_time': logoutTime,
  };
}

class Student {
  final int id;
  final String userId;
  final String universitasId;
  final String nama;
  final String nik;
  final String nim;
  final String tempatLahir;
  final String jenisKelamin;
  final DateTime tanggalLahir;
  final String noTelp;
  final String tahunAngkatan;
  final String avatar;
  final dynamic jurusan;
  final dynamic provinceId;
  final dynamic cityId;
  final dynamic districtId;
  final dynamic villageId;
  final dynamic postalCode;
  final String alamat;
  final dynamic statusAkademis;

  Student({
    required this.id,
    required this.userId,
    required this.universitasId,
    required this.nama,
    required this.nik,
    required this.nim,
    required this.tempatLahir,
    required this.jenisKelamin,
    required this.tanggalLahir,
    required this.noTelp,
    required this.tahunAngkatan,
    required this.avatar,
    required this.jurusan,
    required this.provinceId,
    required this.cityId,
    required this.districtId,
    required this.villageId,
    required this.postalCode,
    required this.alamat,
    required this.statusAkademis,
  });

  factory Student.empty() => Student(
    id: 0,
    userId: '',
    universitasId: '',
    nama: '',
    nik: '',
    nim: '',
    tempatLahir: '',
    jenisKelamin: '',
    tanggalLahir: DateTime(1970, 1, 1),
    noTelp: '',
    tahunAngkatan: '',
    avatar: '',
    jurusan: null,
    provinceId: null,
    cityId: null,
    districtId: null,
    villageId: null,
    postalCode: null,
    alamat: '',
    statusAkademis: null,
  );

  factory Student.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? Student.empty()
          : Student(
            id: (json['id'] ?? 0) as int,
            userId: (json['user_id'] ?? '') as String,
            universitasId: (json['universitas_id'] ?? '') as String,
            nama: (json['nama'] ?? '') as String,
            nik: (json['nik'] ?? '') as String,
            nim: (json['nim'] ?? '') as String,
            tempatLahir: (json['tempat_lahir'] ?? '') as String,
            jenisKelamin: (json['jenis_kelamin'] ?? '') as String,
            tanggalLahir: _parseDate(json['tanggal_lahir'] as String?),
            noTelp: (json['no_telp'] ?? '') as String,
            tahunAngkatan: (json['tahun_angkatan'] ?? '') as String,
            avatar: (json['avatar'] ?? '') as String,
            jurusan: json['jurusan'],
            provinceId: json['province_id'],
            cityId: json['city_id'],
            districtId: json['district_id'],
            villageId: json['village_id'],
            postalCode: json['postal_code'],
            alamat: (json['alamat'] ?? '') as String,
            statusAkademis: json['status_akademis'],
          );

  Map<String, dynamic> toJson() => {
    'id': id,
    'user_id': userId,
    'universitas_id': universitasId,
    'nama': nama,
    'nik': nik,
    'nim': nim,
    'tempat_lahir': tempatLahir,
    'jenis_kelamin': jenisKelamin,
    'tanggal_lahir':
        '${tanggalLahir.year.toString().padLeft(4, '0')}-${tanggalLahir.month.toString().padLeft(2, '0')}-${tanggalLahir.day.toString().padLeft(2, '0')}',
    'no_telp': noTelp,
    'tahun_angkatan': tahunAngkatan,
    'avatar': avatar,
    'jurusan': jurusan,
    'province_id': provinceId,
    'city_id': cityId,
    'district_id': districtId,
    'village_id': villageId,
    'postal_code': postalCode,
    'alamat': alamat,
    'status_akademis': statusAkademis,
  };
}

// ---------- notification ----------
class NotificationResult {
  final int userId;
  final int typeId;
  final String name;
  final String message;
  final String payload;
  final String mobileTarget;
  final String webTarget;
  final int id;
  final FcmResults fcmResults;
  final MailResults mailResults;
  final Sender sender;
  final List<Sender> receivers;

  NotificationResult({
    required this.userId,
    required this.typeId,
    required this.name,
    required this.message,
    required this.payload,
    required this.mobileTarget,
    required this.webTarget,
    required this.id,
    required this.fcmResults,
    required this.mailResults,
    required this.sender,
    required this.receivers,
  });

  factory NotificationResult.empty() => NotificationResult(
    userId: 0,
    typeId: 0,
    name: '',
    message: '',
    payload: '',
    mobileTarget: '',
    webTarget: '',
    id: 0,
    fcmResults: FcmResults.empty(),
    mailResults: MailResults.empty(),
    sender: Sender.empty(),
    receivers: const [],
  );

  factory NotificationResult.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? NotificationResult.empty()
          : NotificationResult(
            userId: (json['user_id'] ?? 0) as int,
            typeId: (json['type_id'] ?? 0) as int,
            name: (json['name'] ?? '') as String,
            message: (json['message'] ?? '') as String,
            payload: (json['payload'] ?? '') as String,
            mobileTarget: (json['mobile_target'] ?? '') as String,
            webTarget: (json['web_target'] ?? '') as String,
            id: (json['id'] ?? 0) as int,
            fcmResults: FcmResults.fromJson(
              json['fcm_results'] as Map<String, dynamic>?,
            ),
            mailResults: MailResults.fromJson(
              json['mailResults'] as Map<String, dynamic>?,
            ),
            sender: Sender.fromJson(json['sender'] as Map<String, dynamic>?),
            receivers:
                (json['receivers'] is List
                        ? json['receivers'] as List
                        : const <dynamic>[])
                    .map((e) => Sender.fromJson(e as Map<String, dynamic>?))
                    .toList(),
          );

  Map<String, dynamic> toJson() => {
    'user_id': userId,
    'type_id': typeId,
    'name': name,
    'message': message,
    'payload': payload,
    'mobile_target': mobileTarget,
    'web_target': webTarget,
    'id': id,
    'fcm_results': fcmResults.toJson(),
    'mailResults': mailResults.toJson(),
    'sender': sender.toJson(),
    'receivers': receivers.map((e) => e.toJson()).toList(),
  };
}

class FcmResults {
  final The104 the104;

  FcmResults({required this.the104});

  factory FcmResults.empty() => FcmResults(the104: The104.empty());

  factory FcmResults.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? FcmResults.empty()
          : FcmResults(
            the104: The104.fromJson(json['104'] as Map<String, dynamic>?),
          );

  Map<String, dynamic> toJson() => {'104': the104.toJson()};
}

class The104 {
  final int success;
  final int failure;
  final List<Result> results;

  The104({required this.success, required this.failure, required this.results});

  factory The104.empty() => The104(success: 0, failure: 0, results: const []);

  factory The104.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? The104.empty()
          : The104(
            success: (json['success'] ?? 0) as int,
            failure: (json['failure'] ?? 0) as int,
            results:
                (json['results'] is List
                        ? json['results'] as List
                        : const <dynamic>[])
                    .map((e) => Result.fromJson(e as Map<String, dynamic>?))
                    .toList(),
          );

  Map<String, dynamic> toJson() => {
    'success': success,
    'failure': failure,
    'results': results.map((e) => e.toJson()).toList(),
  };
}

class Result {
  final String fcmToken;
  final String status;
  final ResultError? error;
  final int httpStatus;
  final ResponseObj? response;

  Result({
    required this.fcmToken,
    required this.status,
    required this.error,
    required this.httpStatus,
    required this.response,
  });

  factory Result.empty() => Result(
    fcmToken: '',
    status: '',
    error: null,
    httpStatus: 0,
    response: null,
  );

  factory Result.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? Result.empty()
          : Result(
            fcmToken: (json['fcm_token'] ?? '') as String,
            status: (json['status'] ?? '') as String,
            error:
                json['error'] == null
                    ? null
                    : ResultError.fromJson(
                      json['error'] as Map<String, dynamic>?,
                    ),
            httpStatus: (json['http_status'] ?? 0) as int,
            response:
                json['response'] == null
                    ? null
                    : ResponseObj.fromJson(
                      json['response'] as Map<String, dynamic>?,
                    ),
          );

  Map<String, dynamic> toJson() => {
    'fcm_token': fcmToken,
    'status': status,
    'error': error?.toJson(),
    'http_status': httpStatus,
    'response': response?.toJson(),
  };
}

class ResultError {
  final ErrorError error;

  ResultError({required this.error});

  factory ResultError.empty() => ResultError(error: ErrorError.empty());

  factory ResultError.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? ResultError.empty()
          : ResultError(
            error: ErrorError.fromJson(json['error'] as Map<String, dynamic>?),
          );

  Map<String, dynamic> toJson() => {'error': error.toJson()};
}

class ErrorError {
  final int code;
  final String message;
  final String status;
  final List<Detail> details;

  ErrorError({
    required this.code,
    required this.message,
    required this.status,
    required this.details,
  });

  factory ErrorError.empty() =>
      ErrorError(code: 0, message: '', status: '', details: const []);

  factory ErrorError.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? ErrorError.empty()
          : ErrorError(
            code: (json['code'] ?? 0) as int,
            message: (json['message'] ?? '') as String,
            status: (json['status'] ?? '') as String,
            details:
                (json['details'] is List
                        ? json['details'] as List
                        : const <dynamic>[])
                    .map((e) => Detail.fromJson(e as Map<String, dynamic>?))
                    .toList(),
          );

  Map<String, dynamic> toJson() => {
    'code': code,
    'message': message,
    'status': status,
    'details': details.map((e) => e.toJson()).toList(),
  };
}

class Detail {
  final String type;
  final String errorCode;

  Detail({required this.type, required this.errorCode});

  factory Detail.empty() => Detail(type: '', errorCode: '');

  factory Detail.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? Detail.empty()
          : Detail(
            type: (json['@type'] ?? '') as String,
            errorCode: (json['errorCode'] ?? '') as String,
          );

  Map<String, dynamic> toJson() => {'@type': type, 'errorCode': errorCode};
}

class ResponseObj {
  final String name;

  ResponseObj({required this.name});

  factory ResponseObj.empty() => ResponseObj(name: '');

  factory ResponseObj.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? ResponseObj.empty()
          : ResponseObj(name: (json['name'] ?? '') as String);

  Map<String, dynamic> toJson() => {'name': name};
}

class MailResults {
  final String apbatech5GmailCom;

  MailResults({required this.apbatech5GmailCom});

  factory MailResults.empty() => MailResults(apbatech5GmailCom: '');

  factory MailResults.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? MailResults.empty()
          : MailResults(
            apbatech5GmailCom: (json['apbatech5@gmail.com'] ?? '') as String,
          );

  Map<String, dynamic> toJson() => {'apbatech5@gmail.com': apbatech5GmailCom};
}

class Pasien {
  final int id;
  final String rumahSakitId;
  final String typePasienId;
  final String namaPasien;
  final String jenisKelamin;
  final String usia;
  final Departement type;

  Pasien({
    required this.id,
    required this.rumahSakitId,
    required this.typePasienId,
    required this.namaPasien,
    required this.jenisKelamin,
    required this.usia,
    required this.type,
  });

  factory Pasien.empty() => Pasien(
    id: 0,
    rumahSakitId: '',
    typePasienId: '',
    namaPasien: '',
    jenisKelamin: '',
    usia: '',
    type: Departement.empty(),
  );

  factory Pasien.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? Pasien.empty()
          : Pasien(
            id: (json['id'] ?? 0) as int,
            rumahSakitId: (json['rumah_sakit_id'] ?? '') as String,
            typePasienId: (json['type_pasien_id'] ?? '') as String,
            namaPasien: (json['nama_pasien'] ?? '') as String,
            jenisKelamin: (json['jenis_kelamin'] ?? '') as String,
            usia: (json['usia'] ?? '') as String,
            type: Departement.fromJson(json['type'] as Map<String, dynamic>?),
          );

  Map<String, dynamic> toJson() => {
    'id': id,
    'rumah_sakit_id': rumahSakitId,
    'type_pasien_id': typePasienId,
    'nama_pasien': namaPasien,
    'jenis_kelamin': jenisKelamin,
    'usia': usia,
    'type': type.toJson(),
  };
}

class StudentTraining {
  final int id;
  final String mahasiswaId;
  final String pelatihanId;
  final String statusApplikasiId;
  final String rumahSakitId;
  final DateTime tanggalMulai;
  final DateTime tanggalBerakhir;
  final String konsulenId;

  StudentTraining({
    required this.id,
    required this.mahasiswaId,
    required this.pelatihanId,
    required this.statusApplikasiId,
    required this.rumahSakitId,
    required this.tanggalMulai,
    required this.tanggalBerakhir,
    required this.konsulenId,
  });

  factory StudentTraining.empty() => StudentTraining(
    id: 0,
    mahasiswaId: '',
    pelatihanId: '',
    statusApplikasiId: '',
    rumahSakitId: '',
    tanggalMulai: DateTime(1970, 1, 1),
    tanggalBerakhir: DateTime(1970, 1, 1),
    konsulenId: '',
  );

  factory StudentTraining.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? StudentTraining.empty()
          : StudentTraining(
            id: (json['id'] ?? 0) as int,
            mahasiswaId: (json['mahasiswa_id'] ?? '') as String,
            pelatihanId: (json['pelatihan_id'] ?? '') as String,
            statusApplikasiId: (json['status_applikasi_id'] ?? '') as String,
            rumahSakitId: (json['rumah_sakit_id'] ?? '') as String,
            tanggalMulai: _parseDate(json['tanggal_mulai'] as String?),
            tanggalBerakhir: _parseDate(json['tanggal_berakhir'] as String?),
            konsulenId: (json['konsulen_id'] ?? '') as String,
          );

  Map<String, dynamic> toJson() => {
    'id': id,
    'mahasiswa_id': mahasiswaId,
    'pelatihan_id': pelatihanId,
    'status_applikasi_id': statusApplikasiId,
    'rumah_sakit_id': rumahSakitId,
    'tanggal_mulai': tanggalMulai.toIso8601String(),
    'tanggal_berakhir': tanggalBerakhir.toIso8601String(),
    'konsulen_id': konsulenId,
  };
}

class Status {
  final int id;
  final String type;
  final String category;
  final String name;
  final String desc;

  Status({
    required this.id,
    required this.type,
    required this.category,
    required this.name,
    required this.desc,
  });

  factory Status.empty() =>
      Status(id: 0, type: '', category: '', name: '', desc: '');

  factory Status.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? Status.empty()
          : Status(
            id: (json['id'] ?? 0) as int,
            type: (json['type'] ?? '') as String,
            category: (json['category'] ?? '') as String,
            name: (json['name'] ?? '') as String,
            desc: (json['desc'] ?? '') as String,
          );

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'category': category,
    'name': name,
    'desc': desc,
  };
}
