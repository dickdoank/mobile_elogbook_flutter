// To parse this JSON data, do
//
//   final model = createProcedureLogFromJson(jsonString);

import 'dart:convert';

CreateProcedureLogResponseModel createProcedureLogFromJson(String str) {
  final dynamic raw = json.decode(str);
  return CreateProcedureLogResponseModel.fromJson(
    raw is Map<String, dynamic> ? raw : <String, dynamic>{},
  );
}

String createProcedureLogToJson(CreateProcedureLogResponseModel data) =>
    json.encode(data.toJson());

DateTime? _parseFlexibleDate(dynamic v) {
  if (v == null) return null;
  final s = v.toString().trim();
  if (s.isEmpty) return null;
  // BE sering kirim "YYYY-MM-DD HH:mm:ss"
  final normalized = s.contains('T') ? s : s.replaceFirst(' ', 'T');
  try {
    return DateTime.parse(normalized);
  } catch (_) {
    return null;
  }
}

T _asMapOr<T>(dynamic v, T fallback) {
  if (v is T) return v;
  return fallback;
}

List<R> _asListOf<R>(dynamic v, R Function(Map<String, dynamic>?) builder) {
  if (v is List) {
    return v.map((e) => builder(e is Map<String, dynamic> ? e : null)).toList();
  }
  return <R>[];
}

class CreateProcedureLogResponseModel {
  final int status;
  final String statusMessage;
  final CreateProcedureLogData data;

  CreateProcedureLogResponseModel({
    required this.status,
    required this.statusMessage,
    required this.data,
  });

  factory CreateProcedureLogResponseModel.fromJson(Map<String, dynamic>? json) {
    json ??= {};
    return CreateProcedureLogResponseModel(
      status:
          (json['status'] ?? 0) is int
              ? json['status']
              : int.tryParse('${json['status'] ?? 0}') ?? 0,
      statusMessage: (json['statusMessage'] ?? '').toString(),
      data: CreateProcedureLogData.fromJson(
        _asMapOr<Map<String, dynamic>>(json['data'], const {}),
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'statusMessage': statusMessage,
    'data': data.toJson(),
  };

  factory CreateProcedureLogResponseModel.empty() =>
      CreateProcedureLogResponseModel(
        status: 0,
        statusMessage: 'Empty',
        data: CreateProcedureLogData.empty(),
      );
}

class CreateProcedureLogData {
  final int mahasiswaPraktikId;
  final String statusId;
  final int tindakanId;
  final int konsulenId;
  final String deskripsi;
  final DateTime? tanggalWaktuLog;
  final String namaKegiatan;
  final String medicalRecordNumber;
  final String patientName;
  final String selfReflection;
  final int id;
  final NotificationsResults notificationsResults;
  final PracticumStudentModel mahasiswaPraktik;
  final Status status;
  final Tindakan tindakan;
  final Konsulen konsulen;
  final List<Rating> rating;

  CreateProcedureLogData({
    required this.mahasiswaPraktikId,
    required this.statusId,
    required this.tindakanId,
    required this.konsulenId,
    required this.deskripsi,
    required this.tanggalWaktuLog,
    required this.namaKegiatan,
    required this.medicalRecordNumber,
    required this.patientName,
    required this.selfReflection,
    required this.id,
    required this.notificationsResults,
    required this.mahasiswaPraktik,
    required this.status,
    required this.tindakan,
    required this.konsulen,
    required this.rating,
  });

  factory CreateProcedureLogData.fromJson(Map<String, dynamic>? json) {
    json ??= {};
    int _toInt(dynamic v) =>
        v is int ? v : int.tryParse(v?.toString() ?? '') ?? 0;

    return CreateProcedureLogData(
      mahasiswaPraktikId: _toInt(json['mahasiswa_praktik_id']),
      statusId: (json['status_id'] ?? '').toString(),
      tindakanId: _toInt(json['tindakan_id']),
      konsulenId: _toInt(json['konsulen_id']),
      deskripsi: (json['deskripsi'] ?? '').toString(),
      tanggalWaktuLog: _parseFlexibleDate(json['tanggal_waktu_log']),
      namaKegiatan: (json['nama_kegiatan'] ?? '').toString(),
      medicalRecordNumber: (json['medical_record_number'] ?? '').toString(),
      patientName: (json['patient_name'] ?? '').toString(),
      selfReflection: (json['self_reflection'] ?? '').toString(),
      id: _toInt(json['id']),
      notificationsResults: NotificationsResults.fromJson(
        _asMapOr<Map<String, dynamic>>(json['notificationsResults'], const {}),
      ),
      mahasiswaPraktik: PracticumStudentModel.fromJson(
        _asMapOr<Map<String, dynamic>>(json['mahasiswa_praktik'], const {}),
      ),
      status: Status.fromJson(
        _asMapOr<Map<String, dynamic>>(json['status'], const {}),
      ),
      tindakan: Tindakan.fromJson(
        _asMapOr<Map<String, dynamic>>(json['tindakan'], const {}),
      ),
      konsulen: Konsulen.fromJson(
        _asMapOr<Map<String, dynamic>>(json['konsulen'], const {}),
      ),
      rating: _asListOf<Rating>(json['rating'], (m) => Rating.fromJson(m)),
    );
  }

  Map<String, dynamic> toJson() => {
    'mahasiswa_praktik_id': mahasiswaPraktikId,
    'status_id': statusId,
    'tindakan_id': tindakanId,
    'konsulen_id': konsulenId,
    'deskripsi': deskripsi,
    'tanggal_waktu_log': tanggalWaktuLog?.toIso8601String(),
    'nama_kegiatan': namaKegiatan,
    'medical_record_number': medicalRecordNumber,
    'patient_name': patientName,
    'self_reflection': selfReflection,
    'id': id,
    'notificationsResults': notificationsResults.toJson(),
    'mahasiswa_praktik': mahasiswaPraktik.toJson(),
    'status': status.toJson(),
    'tindakan': tindakan.toJson(),
    'konsulen': konsulen.toJson(),
    'rating': rating.map((x) => x.toJson()).toList(),
  };

  factory CreateProcedureLogData.empty() => CreateProcedureLogData(
    mahasiswaPraktikId: 0,
    statusId: '',
    tindakanId: 0,
    konsulenId: 0,
    deskripsi: '',
    tanggalWaktuLog: null,
    namaKegiatan: '',
    medicalRecordNumber: '',
    patientName: '',
    selfReflection: '',
    id: 0,
    notificationsResults: NotificationsResults.empty(),
    mahasiswaPraktik: PracticumStudentModel.empty(),
    status: Status.empty(),
    tindakan: Tindakan.empty(),
    konsulen: Konsulen.empty(),
    rating: const [],
  );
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

  factory Konsulen.fromJson(Map<String, dynamic>? json) {
    json ??= {};
    int _toInt(dynamic v) =>
        v is int ? v : int.tryParse(v?.toString() ?? '') ?? 0;
    return Konsulen(
      id: _toInt(json['id']),
      nama: (json['nama'] ?? '').toString(),
      kode: (json['kode'] ?? '').toString(),
      kodeBpjs: (json['kode_bpjs'] ?? '').toString(),
      lulusan: (json['lulusan'] ?? '').toString(),
      spesialisasi: (json['spesialisasi'] ?? '').toString(),
      avatar: (json['avatar'] ?? '').toString(),
      nik: json['nik'],
      nip: (json['nip'] ?? '').toString(),
      userId: (json['user_id'] ?? '').toString(),
      alamat: (json['alamat'] ?? '').toString(),
      postalCode: json['postal_code'],
      villageId: json['village_id'],
      districtId: json['district_id'],
      cityId: json['city_id'],
      provinceId: json['province_id'],
      noTelp: json['no_telp'],
    );
  }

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
}

class PracticumStudentModel {
  final int id;
  final String mahasiswaId;
  final String praktikId;
  final String rumahSakitId;
  final String statusApplikasiId;
  final String pelatihanMahasiswaId;
  final DateTime? tanggalWaktuMulai;
  final DateTime? tanggalWaktuSelesai;
  final String konsulenId;

  PracticumStudentModel({
    required this.id,
    required this.mahasiswaId,
    required this.praktikId,
    required this.rumahSakitId,
    required this.statusApplikasiId,
    required this.pelatihanMahasiswaId,
    required this.tanggalWaktuMulai,
    required this.tanggalWaktuSelesai,
    required this.konsulenId,
  });

  factory PracticumStudentModel.fromJson(Map<String, dynamic>? json) {
    json ??= {};
    int _toInt(dynamic v) =>
        v is int ? v : int.tryParse(v?.toString() ?? '') ?? 0;

    return PracticumStudentModel(
      id: _toInt(json['id']),
      mahasiswaId: (json['mahasiswa_id'] ?? '').toString(),
      praktikId: (json['praktik_id'] ?? '').toString(),
      rumahSakitId: (json['rumah_sakit_id'] ?? '').toString(),
      statusApplikasiId: (json['status_applikasi_id'] ?? '').toString(),
      pelatihanMahasiswaId: (json['pelatihan_mahasiswa_id'] ?? '').toString(),
      tanggalWaktuMulai: _parseFlexibleDate(json['tanggal_waktu_mulai']),
      tanggalWaktuSelesai: _parseFlexibleDate(json['tanggal_waktu_selesai']),
      konsulenId: (json['konsulen_id'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'mahasiswa_id': mahasiswaId,
    'praktik_id': praktikId,
    'rumah_sakit_id': rumahSakitId,
    'status_applikasi_id': statusApplikasiId,
    'pelatihan_mahasiswa_id': pelatihanMahasiswaId,
    'tanggal_waktu_mulai': tanggalWaktuMulai?.toIso8601String(),
    'tanggal_waktu_selesai': tanggalWaktuSelesai?.toIso8601String(),
    'konsulen_id': konsulenId,
  };

  factory PracticumStudentModel.empty() => PracticumStudentModel(
    id: 0,
    mahasiswaId: '',
    praktikId: '',
    rumahSakitId: '',
    statusApplikasiId: '',
    pelatihanMahasiswaId: '',
    tanggalWaktuMulai: null,
    tanggalWaktuSelesai: null,
    konsulenId: '',
  );
}

/// FCM results = Map<userIdString, FcmBucket>
class NotificationsResults {
  final int userId;
  final int typeId;
  final String name;
  final String message;
  final String payload;
  final String mobileTarget;
  final String webTarget;
  final int id;
  final Map<String, FcmBucket> fcmResults;
  final Map<String, String> mailResults;
  final Sender sender;
  final List<Sender> receivers;

  NotificationsResults({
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

  factory NotificationsResults.fromJson(Map<String, dynamic>? json) {
    json ??= {};

    // fcm_results bisa: { "104": {...}, "205": {...} }
    final Map<String, FcmBucket> fcmMap = {};
    final fr = json['fcm_results'];
    if (fr is Map) {
      fr.forEach((k, v) {
        if (v is Map<String, dynamic>) {
          fcmMap['$k'] = FcmBucket.fromJson(v);
        }
      });
    }

    // mailResults bisa: { "email@x.com": "queued", ... }
    final Map<String, String> mailMap = {};
    final mr = json['mailResults'];
    if (mr is Map) {
      mr.forEach((k, v) {
        mailMap['$k'] = v?.toString() ?? '';
      });
    }

    int _toInt(dynamic v) =>
        v is int ? v : int.tryParse(v?.toString() ?? '') ?? 0;

    return NotificationsResults(
      userId: _toInt(json['user_id']),
      typeId: _toInt(json['type_id']),
      name: (json['name'] ?? '').toString(),
      message: (json['message'] ?? '').toString(),
      payload: (json['payload'] ?? '').toString(),
      mobileTarget: (json['mobile_target'] ?? '').toString(),
      webTarget: (json['web_target'] ?? '').toString(),
      id: _toInt(json['id']),
      fcmResults: fcmMap,
      mailResults: mailMap,
      sender: Sender.fromJson(
        _asMapOr<Map<String, dynamic>>(json['sender'], const {}),
      ),
      receivers: _asListOf<Sender>(
        json['receivers'],
        (m) => Sender.fromJson(m),
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'user_id': userId,
    'type_id': typeId,
    'name': name,
    'message': message,
    'payload': payload,
    'mobile_target': mobileTarget,
    'web_target': webTarget,
    'id': id,
    'fcm_results': fcmResults.map((k, v) => MapEntry(k, v.toJson())),
    'mailResults': mailResults,
    'sender': sender.toJson(),
    'receivers': receivers.map((e) => e.toJson()).toList(),
  };

  factory NotificationsResults.empty() => NotificationsResults(
    userId: 0,
    typeId: 0,
    name: '',
    message: '',
    payload: '',
    mobileTarget: '',
    webTarget: '',
    id: 0,
    fcmResults: const {},
    mailResults: const {},
    sender: Sender.empty(),
    receivers: const [],
  );
}

class FcmBucket {
  final int success;
  final int failure;
  final List<FcmResult> results;

  FcmBucket({
    required this.success,
    required this.failure,
    required this.results,
  });

  factory FcmBucket.fromJson(Map<String, dynamic>? json) {
    json ??= {};
    int _toInt(dynamic v) =>
        v is int ? v : int.tryParse(v?.toString() ?? '') ?? 0;

    return FcmBucket(
      success: _toInt(json['success']),
      failure: _toInt(json['failure']),
      results: _asListOf<FcmResult>(
        json['results'],
        (m) => FcmResult.fromJson(m),
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'failure': failure,
    'results': results.map((e) => e.toJson()).toList(),
  };
}

class FcmResult {
  final String fcmToken;
  final String status;
  final FcmResultError? error;
  final int httpStatus;
  final FcmResponse? response;

  FcmResult({
    required this.fcmToken,
    required this.status,
    required this.error,
    required this.httpStatus,
    required this.response,
  });

  factory FcmResult.fromJson(Map<String, dynamic>? json) {
    json ??= {};
    int _toInt(dynamic v) =>
        v is int ? v : int.tryParse(v?.toString() ?? '') ?? 0;

    return FcmResult(
      fcmToken: (json['fcm_token'] ?? '').toString(),
      status: (json['status'] ?? '').toString(),
      error:
          json['error'] is Map<String, dynamic>
              ? FcmResultError.fromJson(json['error'])
              : null,
      httpStatus: _toInt(json['http_status']),
      response:
          json['response'] is Map<String, dynamic>
              ? FcmResponse.fromJson(json['response'])
              : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'fcm_token': fcmToken,
    'status': status,
    'error': error?.toJson(),
    'http_status': httpStatus,
    'response': response?.toJson(),
  };
}

class FcmResultError {
  final FcmError error;

  FcmResultError({required this.error});

  factory FcmResultError.fromJson(Map<String, dynamic>? json) {
    json ??= {};
    return FcmResultError(
      error: FcmError.fromJson(
        _asMapOr<Map<String, dynamic>>(json['error'], const {}),
      ),
    );
  }

  Map<String, dynamic> toJson() => {'error': error.toJson()};
}

class FcmError {
  final int code;
  final String message;
  final String status;
  final List<FcmErrorDetail> details;

  FcmError({
    required this.code,
    required this.message,
    required this.status,
    required this.details,
  });

  factory FcmError.fromJson(Map<String, dynamic>? json) {
    json ??= {};
    int _toInt(dynamic v) =>
        v is int ? v : int.tryParse(v?.toString() ?? '') ?? 0;

    return FcmError(
      code: _toInt(json['code']),
      message: (json['message'] ?? '').toString(),
      status: (json['status'] ?? '').toString(),
      details: _asListOf<FcmErrorDetail>(
        json['details'],
        (m) => FcmErrorDetail.fromJson(m),
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'code': code,
    'message': message,
    'status': status,
    'details': details.map((e) => e.toJson()).toList(),
  };
}

class FcmErrorDetail {
  final String type;
  final String errorCode;

  FcmErrorDetail({required this.type, required this.errorCode});

  factory FcmErrorDetail.fromJson(Map<String, dynamic>? json) {
    json ??= {};
    return FcmErrorDetail(
      type: (json['@type'] ?? '').toString(),
      errorCode: (json['errorCode'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() => {'@type': type, 'errorCode': errorCode};
}

class FcmResponse {
  final String name;

  FcmResponse({required this.name});

  factory FcmResponse.fromJson(Map<String, dynamic>? json) {
    json ??= {};
    return FcmResponse(name: (json['name'] ?? '').toString());
  }

  Map<String, dynamic> toJson() => {'name': name};
}

class MailResults {
  /// Disimpan sebagai map dinamis: { "email": "queued" }
  final Map<String, String> entries;

  MailResults({required this.entries});

  factory MailResults.fromJson(Map<String, dynamic>? json) {
    json ??= {};
    final map = <String, String>{};
    json.forEach((k, v) {
      map[k] = v?.toString() ?? '';
    });
    return MailResults(entries: map);
  }

  Map<String, dynamic> toJson() => entries;
}

class Sender {
  final int id;
  final String name;
  final String username;
  final String email;
  final String status;
  final String loginStatus;
  final DateTime? lastLogin;
  final dynamic verificationAt;
  final String? verificationCode;
  final String langId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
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

  factory Sender.fromJson(Map<String, dynamic>? json) {
    json ??= {};
    int _toInt(dynamic v) =>
        v is int ? v : int.tryParse(v?.toString() ?? '') ?? 0;

    return Sender(
      id: _toInt(json['id']),
      name: (json['name'] ?? '').toString(),
      username: (json['username'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      status: (json['status'] ?? '').toString(),
      loginStatus: (json['login_status'] ?? '').toString(),
      lastLogin: _parseFlexibleDate(json['last_login']),
      verificationAt: json['verification_at'],
      verificationCode:
          json['verification_code'] == null
              ? null
              : json['verification_code'].toString(),
      langId: (json['lang_id'] ?? '').toString(),
      createdAt: _parseFlexibleDate(json['created_at']),
      updatedAt: _parseFlexibleDate(json['updated_at']),
      logoutTime: json['logout_time'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'username': username,
    'email': email,
    'status': status,
    'login_status': loginStatus,
    'last_login': lastLogin?.toIso8601String(),
    'verification_at': verificationAt,
    'verification_code': verificationCode,
    'lang_id': langId,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
    'logout_time': logoutTime,
  };

  factory Sender.empty() => Sender(
    id: 0,
    name: '',
    username: '',
    email: '',
    status: '',
    loginStatus: '',
    lastLogin: null,
    verificationAt: null,
    verificationCode: null,
    langId: '',
    createdAt: null,
    updatedAt: null,
    logoutTime: null,
  );
}

class Rating {
  final int id;
  final String logKegiatanPraktikId;
  final String ratingId;
  final String raterType;
  final String raterId;
  final String raterRoleName;

  Rating({
    required this.id,
    required this.logKegiatanPraktikId,
    required this.ratingId,
    required this.raterType,
    required this.raterId,
    required this.raterRoleName,
  });

  factory Rating.fromJson(Map<String, dynamic>? json) {
    json ??= {};
    int _toInt(dynamic v) =>
        v is int ? v : int.tryParse(v?.toString() ?? '') ?? 0;

    return Rating(
      id: _toInt(json['id']),
      logKegiatanPraktikId: (json['log_kegiatan_praktik_id'] ?? '').toString(),
      ratingId: (json['rating_id'] ?? '').toString(),
      raterType: (json['rater_type'] ?? '').toString(),
      raterId: (json['rater_id'] ?? '').toString(),
      raterRoleName: (json['rater_role_name'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'log_kegiatan_praktik_id': logKegiatanPraktikId,
    'rating_id': ratingId,
    'rater_type': raterType,
    'rater_id': raterId,
    'rater_role_name': raterRoleName,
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

  factory Status.fromJson(Map<String, dynamic>? json) {
    json ??= {};
    int _toInt(dynamic v) =>
        v is int ? v : int.tryParse(v?.toString() ?? '') ?? 0;

    return Status(
      id: _toInt(json['id']),
      type: (json['type'] ?? '').toString(),
      category: (json['category'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      desc: (json['desc'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'category': category,
    'name': name,
    'desc': desc,
  };

  factory Status.empty() =>
      Status(id: 0, type: '', category: '', name: '', desc: '');
}

class Tindakan {
  final int id;
  final String nama;
  final String deskripsi;
  final String groupId;

  Tindakan({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.groupId,
  });

  factory Tindakan.fromJson(Map<String, dynamic>? json) {
    json ??= {};
    int _toInt(dynamic v) =>
        v is int ? v : int.tryParse(v?.toString() ?? '') ?? 0;

    return Tindakan(
      id: _toInt(json['id']),
      nama: (json['nama'] ?? '').toString(),
      deskripsi: (json['deskripsi'] ?? '').toString(),
      groupId: (json['group_id'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'nama': nama,
    'deskripsi': deskripsi,
    'group_id': groupId,
  };

  factory Tindakan.empty() =>
      Tindakan(id: 0, nama: '', deskripsi: '', groupId: '');
}
