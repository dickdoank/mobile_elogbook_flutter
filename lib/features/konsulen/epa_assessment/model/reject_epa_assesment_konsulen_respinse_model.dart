// To parse this JSON data, do
//
// final model = rejectEpaAssesmentKonsulenResponseModelFromJson(jsonString);

import 'dart:convert';

RejectEpaAssesmentKonsulenResponseModel
rejectEpaAssesmentKonsulenResponseModelFromJson(String str) =>
    RejectEpaAssesmentKonsulenResponseModel.fromJson(json.decode(str));

String rejectEpaAssesmentKonsulenResponseModelToJson(
  RejectEpaAssesmentKonsulenResponseModel data,
) => json.encode(data.toJson());

class RejectEpaAssesmentKonsulenResponseModel {
  final int? status;
  final String? statusMessage;
  final RejectEpaAssesmentKonsulenResponseData? data;

  const RejectEpaAssesmentKonsulenResponseModel({
    this.status,
    this.statusMessage,
    this.data,
  });

  /// Empty-safe factory
  factory RejectEpaAssesmentKonsulenResponseModel.empty() =>
      const RejectEpaAssesmentKonsulenResponseModel(
        status: 0,
        statusMessage: 'Empty',
        data: null,
      );

  factory RejectEpaAssesmentKonsulenResponseModel.fromJson(
    Map<String, dynamic>? json,
  ) =>
      json == null
          ? RejectEpaAssesmentKonsulenResponseModel.empty()
          : RejectEpaAssesmentKonsulenResponseModel(
            status: json['status'] as int?,
            statusMessage: json['statusMessage'] as String?,
            data:
                json['data'] == null
                    ? null
                    : RejectEpaAssesmentKonsulenResponseData.fromJson(
                      json['data'] as Map<String, dynamic>,
                    ),
          );

  Map<String, dynamic> toJson() => {
    'status': status,
    'statusMessage': statusMessage,
    'data': data?.toJson(),
  };
}

class RejectEpaAssesmentKonsulenResponseData {
  final int? id;
  final String? mahasiswaPraktikId;
  final String? statusId;
  final String? tindakanId;
  final String? konsulenId;
  final String? namaKegiatan;
  final String? deskripsi;
  final DateTime? tanggalWaktuLog;
  final dynamic nilai;
  final dynamic deskripsiNilai;
  final String? medicalRecordNumber;
  final String? patientName;
  final String? selfReflection;
  final dynamic nificationResult;
  final MahasiswaPraktik? mahasiswaPraktik;
  final Status? status;
  final Tindakan? tindakan;
  final Konsulen? konsulen;
  final List<Rating> rating;

  const RejectEpaAssesmentKonsulenResponseData({
    this.id,
    this.mahasiswaPraktikId,
    this.statusId,
    this.tindakanId,
    this.konsulenId,
    this.namaKegiatan,
    this.deskripsi,
    this.tanggalWaktuLog,
    this.nilai,
    this.deskripsiNilai,
    this.medicalRecordNumber,
    this.patientName,
    this.selfReflection,
    this.nificationResult,
    this.mahasiswaPraktik,
    this.status,
    this.tindakan,
    this.konsulen,
    this.rating = const [],
  });

  factory RejectEpaAssesmentKonsulenResponseData.empty() =>
      const RejectEpaAssesmentKonsulenResponseData(rating: []);

  factory RejectEpaAssesmentKonsulenResponseData.fromJson(
    Map<String, dynamic>? json,
  ) =>
      json == null
          ? RejectEpaAssesmentKonsulenResponseData.empty()
          : RejectEpaAssesmentKonsulenResponseData(
            id: json['id'] as int?,
            mahasiswaPraktikId: json['mahasiswa_praktik_id']?.toString(),
            statusId: json['status_id']?.toString(),
            tindakanId: json['tindakan_id']?.toString(),
            konsulenId: json['konsulen_id']?.toString(),
            namaKegiatan: json['nama_kegiatan'] as String?,
            deskripsi: json['deskripsi'] as String?,
            tanggalWaktuLog: _parseDate(json['tanggal_waktu_log']),
            nilai: json['nilai'],
            deskripsiNilai: json['deskripsi_nilai'],
            medicalRecordNumber: json['medical_record_number'] as String?,
            patientName: json['patient_name'] as String?,
            selfReflection: json['self_reflection'] as String?,
            nificationResult: json['nification_result'],
            mahasiswaPraktik: MahasiswaPraktik.fromJson(
              json['mahasiswa_praktik'] as Map<String, dynamic>?,
            ),
            status: Status.fromJson(json['status'] as Map<String, dynamic>?),
            tindakan: Tindakan.fromJson(
              json['tindakan'] as Map<String, dynamic>?,
            ),
            konsulen: Konsulen.fromJson(
              json['konsulen'] as Map<String, dynamic>?,
            ),
            rating:
                (json['rating'] as List<dynamic>?)
                    ?.map((x) => Rating.fromJson(x as Map<String, dynamic>?))
                    .toList() ??
                const [],
          );

  Map<String, dynamic> toJson() => {
    'id': id,
    'mahasiswa_praktik_id': mahasiswaPraktikId,
    'status_id': statusId,
    'tindakan_id': tindakanId,
    'konsulen_id': konsulenId,
    'nama_kegiatan': namaKegiatan,
    'deskripsi': deskripsi,
    'tanggal_waktu_log': tanggalWaktuLog?.toIso8601String(),
    'nilai': nilai,
    'deskripsi_nilai': deskripsiNilai,
    'medical_record_number': medicalRecordNumber,
    'patient_name': patientName,
    'self_reflection': selfReflection,
    'nification_result': nificationResult,
    'mahasiswa_praktik': mahasiswaPraktik?.toJson(),
    'status': status?.toJson(),
    'tindakan': tindakan?.toJson(),
    'konsulen': konsulen?.toJson(),
    'rating': rating.map((x) => x.toJson()).toList(),
  };
}

class Konsulen {
  final int? id;
  final String? nama;
  final String? kode;
  final String? kodeBpjs;
  final String? lulusan;
  final String? spesialisasi;
  final String? avatar;
  final dynamic nik;
  final String? nip;
  final String? userId;
  final String? alamat;
  final dynamic postalCode;
  final dynamic villageId;
  final dynamic districtId;
  final dynamic cityId;
  final dynamic provinceId;
  final dynamic noTelp;
  final User? user;

  const Konsulen({
    this.id,
    this.nama,
    this.kode,
    this.kodeBpjs,
    this.lulusan,
    this.spesialisasi,
    this.avatar,
    this.nik,
    this.nip,
    this.userId,
    this.alamat,
    this.postalCode,
    this.villageId,
    this.districtId,
    this.cityId,
    this.provinceId,
    this.noTelp,
    this.user,
  });

  factory Konsulen.empty() => const Konsulen();

  factory Konsulen.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? Konsulen.empty()
          : Konsulen(
            id: json['id'] as int?,
            nama: json['nama'] as String?,
            kode: json['kode'] as String?,
            kodeBpjs: json['kode_bpjs'] as String?,
            lulusan: json['lulusan'] as String?,
            spesialisasi: json['spesialisasi'] as String?,
            avatar: json['avatar'] as String?,
            nik: json['nik'],
            nip: json['nip'] as String?,
            userId: json['user_id']?.toString(),
            alamat: json['alamat'] as String?,
            postalCode: json['postal_code'],
            villageId: json['village_id'],
            districtId: json['district_id'],
            cityId: json['city_id'],
            provinceId: json['province_id'],
            noTelp: json['no_telp'],
            user: User.fromJson(json['user'] as Map<String, dynamic>?),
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
    'user': user?.toJson(),
  };
}

class User {
  final int? id;
  final String? name;
  final String? username;
  final String? email;
  final String? status;
  final String? loginStatus;
  final DateTime? lastLogin;
  final dynamic verificationAt;
  final String? verificationCode;
  final String? langId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final dynamic logoutTime;

  const User({
    this.id,
    this.name,
    this.username,
    this.email,
    this.status,
    this.loginStatus,
    this.lastLogin,
    this.verificationAt,
    this.verificationCode,
    this.langId,
    this.createdAt,
    this.updatedAt,
    this.logoutTime,
  });

  factory User.empty() => const User();

  factory User.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? User.empty()
          : User(
            id: json['id'] as int?,
            name: json['name'] as String?,
            username: json['username'] as String?,
            email: json['email'] as String?,
            status: json['status'] as String?,
            loginStatus: json['login_status'] as String?,
            lastLogin: _parseDate(json['last_login']),
            verificationAt: json['verification_at'],
            verificationCode: json['verification_code'] as String?,
            langId: json['lang_id']?.toString(),
            createdAt: _parseDate(json['created_at']),
            updatedAt: _parseDate(json['updated_at']),
            logoutTime: json['logout_time'],
          );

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
}

class MahasiswaPraktik {
  final int? id;
  final String? mahasiswaId;
  final String? praktikId;
  final dynamic rumahSakitId;
  final String? statusApplikasiId;
  final String? pelatihanMahasiswaId;
  final DateTime? tanggalWaktuMulai;
  final DateTime? tanggalWaktuSelesai;
  final String? konsulenId;
  final Mahasiswa? mahasiswa;

  const MahasiswaPraktik({
    this.id,
    this.mahasiswaId,
    this.praktikId,
    this.rumahSakitId,
    this.statusApplikasiId,
    this.pelatihanMahasiswaId,
    this.tanggalWaktuMulai,
    this.tanggalWaktuSelesai,
    this.konsulenId,
    this.mahasiswa,
  });

  factory MahasiswaPraktik.empty() => const MahasiswaPraktik();

  factory MahasiswaPraktik.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? MahasiswaPraktik.empty()
          : MahasiswaPraktik(
            id: json['id'] as int?,
            mahasiswaId: json['mahasiswa_id']?.toString(),
            praktikId: json['praktik_id']?.toString(),
            rumahSakitId: json['rumah_sakit_id'],
            statusApplikasiId: json['status_applikasi_id']?.toString(),
            pelatihanMahasiswaId: json['pelatihan_mahasiswa_id']?.toString(),
            tanggalWaktuMulai: _parseDate(json['tanggal_waktu_mulai']),
            tanggalWaktuSelesai: _parseDate(json['tanggal_waktu_selesai']),
            konsulenId: json['konsulen_id']?.toString(),
            mahasiswa: Mahasiswa.fromJson(
              json['mahasiswa'] as Map<String, dynamic>?,
            ),
          );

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
    'mahasiswa': mahasiswa?.toJson(),
  };
}

class Mahasiswa {
  final int? id;
  final String? userId;
  final String? universitasId;
  final String? nama;
  final String? nik;
  final String? nim;
  final String? tempatLahir;
  final String? jenisKelamin;
  final DateTime? tanggalLahir;
  final String? noTelp;
  final String? tahunAngkatan;
  final String? avatar;
  final String? jurusan;
  final dynamic provinceId;
  final dynamic cityId;
  final dynamic districtId;
  final dynamic villageId;
  final dynamic postalCode;
  final dynamic alamat;
  final dynamic statusAkademis;
  final dynamic universitas;
  final User? user;

  const Mahasiswa({
    this.id,
    this.userId,
    this.universitasId,
    this.nama,
    this.nik,
    this.nim,
    this.tempatLahir,
    this.jenisKelamin,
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
    this.statusAkademis,
    this.universitas,
    this.user,
  });

  factory Mahasiswa.empty() => const Mahasiswa();

  factory Mahasiswa.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? Mahasiswa.empty()
          : Mahasiswa(
            id: json['id'] as int?,
            userId: json['user_id']?.toString(),
            universitasId: json['universitas_id']?.toString(),
            nama: json['nama'] as String?,
            nik: json['nik'] as String?,
            nim: json['nim'] as String?,
            tempatLahir: json['tempat_lahir'] as String?,
            jenisKelamin: json['jenis_kelamin'] as String?,
            tanggalLahir: _parseDate(json['tanggal_lahir']),
            noTelp: json['no_telp'] as String?,
            tahunAngkatan: json['tahun_angkatan']?.toString(),
            avatar: json['avatar'] as String?,
            jurusan: json['jurusan'] as String?,
            provinceId: json['province_id'],
            cityId: json['city_id'],
            districtId: json['district_id'],
            villageId: json['village_id'],
            postalCode: json['postal_code'],
            alamat: json['alamat'],
            statusAkademis: json['status_akademis'],
            universitas: json['universitas'],
            user: User.fromJson(json['user'] as Map<String, dynamic>?),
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
    'tanggal_lahir': tanggalLahir?.toIso8601String(),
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
    'universitas': universitas,
    'user': user?.toJson(),
  };
}

class Rating {
  final int? id;
  final String? logKegiatanPraktikId;
  final String? ratingId;
  final String? raterType;
  final String? raterId;
  final String? raterRoleName;
  final User? rater;
  final Rate? rate;

  const Rating({
    this.id,
    this.logKegiatanPraktikId,
    this.ratingId,
    this.raterType,
    this.raterId,
    this.raterRoleName,
    this.rater,
    this.rate,
  });

  factory Rating.empty() => const Rating();

  factory Rating.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? Rating.empty()
          : Rating(
            id: json['id'] as int?,
            logKegiatanPraktikId: json['log_kegiatan_praktik_id']?.toString(),
            ratingId: json['rating_id']?.toString(),
            raterType: json['rater_type'] as String?,
            raterId: json['rater_id']?.toString(),
            raterRoleName: json['rater_role_name'] as String?,
            rater: User.fromJson(json['rater'] as Map<String, dynamic>?),
            rate: Rate.fromJson(json['rate'] as Map<String, dynamic>?),
          );

  Map<String, dynamic> toJson() => {
    'id': id,
    'log_kegiatan_praktik_id': logKegiatanPraktikId,
    'rating_id': ratingId,
    'rater_type': raterType,
    'rater_id': raterId,
    'rater_role_name': raterRoleName,
    'rater': rater?.toJson(),
    'rate': rate?.toJson(),
  };
}

class Rate {
  final int? id;
  final String? name;
  final dynamic romawiGrader;
  final String? desc;
  final String? type;
  final String? groub;
  final String? order;

  const Rate({
    this.id,
    this.name,
    this.romawiGrader,
    this.desc,
    this.type,
    this.groub,
    this.order,
  });

  factory Rate.empty() => const Rate();

  factory Rate.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? Rate.empty()
          : Rate(
            id: json['id'] as int?,
            name: json['name'] as String?,
            romawiGrader: json['romawi_grader'],
            desc: json['desc'] as String?,
            type: json['type'] as String?,
            groub: json['groub'] as String?,
            order: json['order']?.toString(),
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

class Status {
  final int? id;
  final String? type;
  final String? category;
  final String? name;
  final String? desc;

  const Status({this.id, this.type, this.category, this.name, this.desc});

  factory Status.empty() => const Status();

  factory Status.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? Status.empty()
          : Status(
            id: json['id'] as int?,
            type: json['type'] as String?,
            category: json['category'] as String?,
            name: json['name'] as String?,
            desc: json['desc'] as String?,
          );

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'category': category,
    'name': name,
    'desc': desc,
  };
}

class Tindakan {
  final int? id;
  final String? nama;
  final String? deskripsi;
  final String? groupId;

  const Tindakan({this.id, this.nama, this.deskripsi, this.groupId});

  factory Tindakan.empty() => const Tindakan();

  factory Tindakan.fromJson(Map<String, dynamic>? json) =>
      json == null
          ? Tindakan.empty()
          : Tindakan(
            id: json['id'] as int?,
            nama: json['nama'] as String?,
            deskripsi: json['deskripsi'] as String?,
            groupId: json['group_id']?.toString(),
          );

  Map<String, dynamic> toJson() => {
    'id': id,
    'nama': nama,
    'deskripsi': deskripsi,
    'group_id': groupId,
  };
}

/// Helper untuk parsing tanggal yang mungkin null/kosong
DateTime? _parseDate(dynamic value) {
  if (value == null) return null;
  final s = value.toString().trim();
  if (s.isEmpty) return null;
  try {
    return DateTime.parse(s);
  } catch (_) {
    return null;
  }
}
