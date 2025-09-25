// konsulen_profile_response_model.dart
// To parse this JSON data, do
//
//   final konsulen = konsulenProfileResponseModelFromJson(jsonString);

import 'dart:convert';

KonsulenProfileResponseModel konsulenProfileResponseModelFromJson(String str) {
  final dynamic raw = json.decode(str);
  if (raw is Map<String, dynamic>) {
    return KonsulenProfileResponseModel.fromJson(raw);
  }
  // Antisipasi jika server mengirim array (tidak semestinya untuk endpoint ini)
  if (raw is List && raw.isNotEmpty && raw.first is Map<String, dynamic>) {
    return KonsulenProfileResponseModel.fromJson(
      raw.first as Map<String, dynamic>,
    );
  }
  // Supaya tidak crash, kembalikan object kosong
  return KonsulenProfileResponseModel();
}

String konsulenProfileResponseModelToJson(KonsulenProfileResponseModel data) =>
    json.encode(data.toJson());

/// Helper: aman untuk "Map | List | null"
Map<String, dynamic>? _asMapOrNull(dynamic v) {
  if (v is Map<String, dynamic>) return v;
  if (v is List && v.isNotEmpty && v.first is Map<String, dynamic>) {
    return v.first as Map<String, dynamic>;
  }
  return null; // null atau list kosong
}

/// Helper: aman untuk ambil String
String? _asString(dynamic v) => v == null ? null : v.toString();

/// Helper: aman untuk ambil int (menerima int/string)
int? _asInt(dynamic v) {
  if (v == null) return null;
  if (v is int) return v;
  return int.tryParse(v.toString());
}

class KonsulenProfileResponseModel {
  final Data? data;
  final int? status;
  final String? statusMessage;

  KonsulenProfileResponseModel({this.data, this.status, this.statusMessage});

  KonsulenProfileResponseModel copyWith({
    Data? data,
    int? status,
    String? statusMessage,
  }) => KonsulenProfileResponseModel(
    data: data ?? this.data,
    status: status ?? this.status,
    statusMessage: statusMessage ?? this.statusMessage,
  );

  factory KonsulenProfileResponseModel.fromJson(Map<String, dynamic> json) {
    return KonsulenProfileResponseModel(
      data:
          _asMapOrNull(json['data']) == null
              ? null
              : Data.fromJson(_asMapOrNull(json['data'])!),
      status: _asInt(json['status']),
      statusMessage: _asString(json['statusMessage']),
    );
  }

  Map<String, dynamic> toJson() => {
    'data': data?.toJson(),
    'status': status,
    'statusMessage': statusMessage,
  };
}

class Data {
  final String? createdAt;
  final String? email;
  final int? id;
  final Konsulen? konsulen;
  final String? langId;
  final String? lastLogin;
  final String? loginStatus;
  final dynamic logoutTime;
  final String? name;
  final String? status;
  final String? updatedAt;
  final String? username;
  final dynamic verificationAt;
  final String? verificationCode;

  Data({
    this.createdAt,
    this.email,
    this.id,
    this.konsulen,
    this.langId,
    this.lastLogin,
    this.loginStatus,
    this.logoutTime,
    this.name,
    this.status,
    this.updatedAt,
    this.username,
    this.verificationAt,
    this.verificationCode,
  });

  Data copyWith({
    String? createdAt,
    String? email,
    int? id,
    Konsulen? konsulen,
    String? langId,
    String? lastLogin,
    String? loginStatus,
    dynamic logoutTime,
    String? name,
    String? status,
    String? updatedAt,
    String? username,
    dynamic verificationAt,
    String? verificationCode,
  }) => Data(
    createdAt: createdAt ?? this.createdAt,
    email: email ?? this.email,
    id: id ?? this.id,
    konsulen: konsulen ?? this.konsulen,
    langId: langId ?? this.langId,
    lastLogin: lastLogin ?? this.lastLogin,
    loginStatus: loginStatus ?? this.loginStatus,
    logoutTime: logoutTime ?? this.logoutTime,
    name: name ?? this.name,
    status: status ?? this.status,
    updatedAt: updatedAt ?? this.updatedAt,
    username: username ?? this.username,
    verificationAt: verificationAt ?? this.verificationAt,
    verificationCode: verificationCode ?? this.verificationCode,
  );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    createdAt: _asString(json['created_at']),
    email: _asString(json['email']),
    id: _asInt(json['id']),
    konsulen:
        _asMapOrNull(json['konsulen']) == null
            ? null
            : Konsulen.fromJson(_asMapOrNull(json['konsulen'])!),
    langId: _asString(json['lang_id']),
    lastLogin: _asString(json['last_login']),
    loginStatus: _asString(json['login_status']),
    logoutTime: json['logout_time'],
    name: _asString(json['name']),
    status: _asString(json['status']),
    updatedAt: _asString(json['updated_at']),
    username: _asString(json['username']),
    verificationAt: json['verification_at'],
    verificationCode: _asString(json['verification_code']),
  );

  Map<String, dynamic> toJson() => {
    'created_at': createdAt,
    'email': email,
    'id': id,
    'konsulen': konsulen?.toJson(),
    'lang_id': langId,
    'last_login': lastLogin,
    'login_status': loginStatus,
    'logout_time': logoutTime,
    'name': name,
    'status': status,
    'updated_at': updatedAt,
    'username': username,
    'verification_at': verificationAt,
    'verification_code': verificationCode,
  };
}

class Konsulen {
  final dynamic alamat;
  final String? avatar;
  final dynamic cityId; // string/int/null
  final dynamic districtId; // string/int/null
  final int? id;
  final String? kode;
  final String? kodeBpjs;
  final String? lulusan;
  final String? nama;
  final String? nik;
  final String? nip;
  final dynamic noTelp; // string/int/null
  final dynamic postalCode; // string/int/null
  final dynamic provinceId; // string/int/null
  final String? spesialisasi;
  final Universita? universitas;
  final String? userId;
  final dynamic villageId; // string/int/null

  Konsulen({
    this.alamat,
    this.avatar,
    this.cityId,
    this.districtId,
    this.id,
    this.kode,
    this.kodeBpjs,
    this.lulusan,
    this.nama,
    this.nik,
    this.nip,
    this.noTelp,
    this.postalCode,
    this.provinceId,
    this.spesialisasi,
    this.universitas,
    this.userId,
    this.villageId,
  });

  Konsulen copyWith({
    dynamic alamat,
    String? avatar,
    dynamic cityId,
    dynamic districtId,
    int? id,
    String? kode,
    String? kodeBpjs,
    String? lulusan,
    String? nama,
    String? nik,
    String? nip,
    dynamic noTelp,
    dynamic postalCode,
    dynamic provinceId,
    String? spesialisasi,
    Universita? universitas,
    String? userId,
    dynamic villageId,
  }) => Konsulen(
    alamat: alamat ?? this.alamat,
    avatar: avatar ?? this.avatar,
    cityId: cityId ?? this.cityId,
    districtId: districtId ?? this.districtId,
    id: id ?? this.id,
    kode: kode ?? this.kode,
    kodeBpjs: kodeBpjs ?? this.kodeBpjs,
    lulusan: lulusan ?? this.lulusan,
    nama: nama ?? this.nama,
    nik: nik ?? this.nik,
    nip: nip ?? this.nip,
    noTelp: noTelp ?? this.noTelp,
    postalCode: postalCode ?? this.postalCode,
    provinceId: provinceId ?? this.provinceId,
    spesialisasi: spesialisasi ?? this.spesialisasi,
    universitas: universitas ?? this.universitas,
    userId: userId ?? this.userId,
    villageId: villageId ?? this.villageId,
  );

  factory Konsulen.fromJson(Map<String, dynamic> json) => Konsulen(
    alamat: json['alamat'],
    avatar: _asString(json['avatar']),
    cityId: json['city_id'],
    districtId: json['district_id'],
    id: _asInt(json['id']),
    kode: _asString(json['kode']),
    kodeBpjs: _asString(json['kode_bpjs']),
    lulusan: _asString(json['lulusan']),
    nama: _asString(json['nama']),
    nik: _asString(json['nik']),
    nip: _asString(json['nip']),
    noTelp: json['no_telp'],
    postalCode: json['postal_code'],
    provinceId: json['province_id'],
    spesialisasi: _asString(json['spesialisasi']),
    universitas:
        _asMapOrNull(json['universitas']) == null
            ? null
            : Universita.fromJson(_asMapOrNull(json['universitas'])!),
    userId: _asString(json['user_id']),
    villageId: json['village_id'],
  );

  Map<String, dynamic> toJson() => {
    'alamat': alamat,
    'avatar': avatar,
    'city_id': cityId,
    'district_id': districtId,
    'id': id,
    'kode': kode,
    'kode_bpjs': kodeBpjs,
    'lulusan': lulusan,
    'nama': nama,
    'nik': nik,
    'nip': nip,
    'no_telp': noTelp,
    'postal_code': postalCode,
    'province_id': provinceId,
    'spesialisasi': spesialisasi,
    'universitas': universitas?.toJson(),
    'user_id': userId,
    'village_id': villageId,
  };
}

class Universita {
  final String? alamat;
  final String? cityId;
  final String? deskripsi;
  final Details? details;
  final String? districtId;
  final String? email;
  final int? id;
  final String? logo;
  final String? nama;
  final String? noTelp;
  final String? postalCode;
  final String? provinceId;
  final String? slug;
  final String? userId;
  final String? villageId;
  final String? website;

  Universita({
    this.alamat,
    this.cityId,
    this.deskripsi,
    this.details,
    this.districtId,
    this.email,
    this.id,
    this.logo,
    this.nama,
    this.noTelp,
    this.postalCode,
    this.provinceId,
    this.slug,
    this.userId,
    this.villageId,
    this.website,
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

  factory Universita.fromJson(Map<String, dynamic> json) => Universita(
    alamat: _asString(json['alamat']),
    cityId: _asString(json['city_id']),
    deskripsi: _asString(json['deskripsi']),
    details:
        _asMapOrNull(json['details']) == null
            ? null
            : Details.fromJson(_asMapOrNull(json['details'])!),
    districtId: _asString(json['district_id']),
    email: _asString(json['email']),
    id: _asInt(json['id']),
    logo: _asString(json['logo']),
    nama: _asString(json['nama']),
    noTelp: _asString(json['no_telp']),
    postalCode: _asString(json['postal_code']),
    provinceId: _asString(json['province_id']),
    slug: _asString(json['slug']),
    userId: _asString(json['user_id']),
    villageId: _asString(json['village_id']),
    website: _asString(json['website']),
  );

  Map<String, dynamic> toJson() => {
    'alamat': alamat,
    'city_id': cityId,
    'deskripsi': deskripsi,
    'details': details?.toJson(),
    'district_id': districtId,
    'email': email,
    'id': id,
    'logo': logo,
    'nama': nama,
    'no_telp': noTelp,
    'postal_code': postalCode,
    'province_id': provinceId,
    'slug': slug,
    'user_id': userId,
    'village_id': villageId,
    'website': website,
  };
}

class Details {
  final String? konsulenId;
  final String? universitasId;

  Details({this.konsulenId, this.universitasId});

  Details copyWith({String? konsulenId, String? universitasId}) => Details(
    konsulenId: konsulenId ?? this.konsulenId,
    universitasId: universitasId ?? this.universitasId,
  );

  factory Details.fromJson(Map<String, dynamic> json) => Details(
    konsulenId: _asString(json['konsulen_id']),
    universitasId: _asString(json['universitas_id']),
  );

  Map<String, dynamic> toJson() => {
    'konsulen_id': konsulenId,
    'universitas_id': universitasId,
  };
}
