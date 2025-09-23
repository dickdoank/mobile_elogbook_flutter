// To parse this JSON data, do
//
//     final editProfileResponseModel = editProfileResponseModelFromJson(jsonString);

import 'dart:convert';

EditProfileResponseModel editProfileResponseModelFromJson(String str) =>
    EditProfileResponseModel.fromJson(json.decode(str));

String editProfileResponseModelToJson(EditProfileResponseModel data) =>
    json.encode(data.toJson());

class EditProfileResponseModel {
  int? status;
  String? statusMessage;
  EditProfileResponseData? data;

  EditProfileResponseModel({this.status, this.statusMessage, this.data});

  factory EditProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      EditProfileResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        data:
            json["data"] == null
                ? null
                : EditProfileResponseData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "data": data?.toJson(),
  };
}

class EditProfileResponseData {
  int? id;
  String? name;
  String? username;
  String? email;
  String? status;
  String? loginStatus;
  DateTime? lastLogin;
  dynamic verificationAt;
  dynamic verificationCode;
  String? langId;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic logoutTime;
  Mahasiswa? mahasiswa;
  dynamic konsulen;
  dynamic universitas;
  List<Role>? roles;
  List<dynamic>? logs;
  List<dynamic>? customPermisions;
  List<dynamic>? fcmTokens;
  List<Notification>? notificationSended;
  List<Notification>? notifications;
  Language? language;

  EditProfileResponseData({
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
    this.mahasiswa,
    this.konsulen,
    this.universitas,
    this.roles,
    this.logs,
    this.customPermisions,
    this.fcmTokens,
    this.notificationSended,
    this.notifications,
    this.language,
  });

  factory EditProfileResponseData.fromJson(
    Map<String, dynamic> json,
  ) => EditProfileResponseData(
    id: json["id"],
    name: json["name"],
    username: json["username"],
    email: json["email"],
    status: json["status"],
    loginStatus: json["login_status"],
    lastLogin:
        json["last_login"] == null ? null : DateTime.parse(json["last_login"]),
    verificationAt: json["verification_at"],
    verificationCode: json["verification_code"],
    langId: json["lang_id"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt:
        json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    logoutTime: json["logout_time"],
    mahasiswa:
        json["mahasiswa"] == null
            ? null
            : Mahasiswa.fromJson(json["mahasiswa"]),
    konsulen: json["konsulen"],
    universitas: json["universitas"],
    roles:
        json["roles"] == null
            ? []
            : List<Role>.from(json["roles"]!.map((x) => Role.fromJson(x))),
    logs:
        json["logs"] == null
            ? []
            : List<dynamic>.from(json["logs"]!.map((x) => x)),
    customPermisions:
        json["custom_permisions"] == null
            ? []
            : List<dynamic>.from(json["custom_permisions"]!.map((x) => x)),
    fcmTokens:
        json["fcm_tokens"] == null
            ? []
            : List<dynamic>.from(json["fcm_tokens"]!.map((x) => x)),
    notificationSended:
        json["notification_sended"] == null
            ? []
            : List<Notification>.from(
              json["notification_sended"]!.map((x) => Notification.fromJson(x)),
            ),
    notifications:
        json["notifications"] == null
            ? []
            : List<Notification>.from(
              json["notifications"]!.map((x) => Notification.fromJson(x)),
            ),
    language:
        json["language"] == null ? null : Language.fromJson(json["language"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "username": username,
    "email": email,
    "status": status,
    "login_status": loginStatus,
    "last_login": lastLogin?.toIso8601String(),
    "verification_at": verificationAt,
    "verification_code": verificationCode,
    "lang_id": langId,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "logout_time": logoutTime,
    "mahasiswa": mahasiswa?.toJson(),
    "konsulen": konsulen,
    "universitas": universitas,
    "roles":
        roles == null ? [] : List<dynamic>.from(roles!.map((x) => x.toJson())),
    "logs": logs == null ? [] : List<dynamic>.from(logs!.map((x) => x)),
    "custom_permisions":
        customPermisions == null
            ? []
            : List<dynamic>.from(customPermisions!.map((x) => x)),
    "fcm_tokens":
        fcmTokens == null ? [] : List<dynamic>.from(fcmTokens!.map((x) => x)),
    "notification_sended":
        notificationSended == null
            ? []
            : List<dynamic>.from(notificationSended!.map((x) => x.toJson())),
    "notifications":
        notifications == null
            ? []
            : List<dynamic>.from(notifications!.map((x) => x.toJson())),
    "language": language?.toJson(),
  };
}

class Language {
  int? id;
  String? code;
  String? name;
  String? nativeName;
  String? isActive;

  Language({this.id, this.code, this.name, this.nativeName, this.isActive});

  factory Language.fromJson(Map<String, dynamic> json) => Language(
    id: json["id"],
    code: json["code"],
    name: json["name"],
    nativeName: json["native_name"],
    isActive: json["is_active"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "code": code,
    "name": name,
    "native_name": nativeName,
    "is_active": isActive,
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
  String? jenisKelamin;
  DateTime? tanggalLahir;
  String? noTelp;
  String? tahunAngkatan;
  String? avatar;
  dynamic jurusan;
  dynamic provinceId;
  dynamic cityId;
  dynamic districtId;
  dynamic villageId;
  dynamic postalCode;
  String? alamat;
  dynamic statusAkademis;

  Mahasiswa({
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
  });

  factory Mahasiswa.fromJson(Map<String, dynamic> json) => Mahasiswa(
    id: json["id"],
    userId: json["user_id"],
    universitasId: json["universitas_id"],
    nama: json["nama"],
    nik: json["nik"],
    nim: json["nim"],
    tempatLahir: json["tempat_lahir"],
    jenisKelamin: json["jenis_kelamin"],
    tanggalLahir:
        json["tanggal_lahir"] == null
            ? null
            : DateTime.parse(json["tanggal_lahir"]),
    noTelp: json["no_telp"],
    tahunAngkatan: json["tahun_angkatan"],
    avatar: json["avatar"],
    jurusan: json["jurusan"],
    provinceId: json["province_id"],
    cityId: json["city_id"],
    districtId: json["district_id"],
    villageId: json["village_id"],
    postalCode: json["postal_code"],
    alamat: json["alamat"],
    statusAkademis: json["status_akademis"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "universitas_id": universitasId,
    "nama": nama,
    "nik": nik,
    "nim": nim,
    "tempat_lahir": tempatLahir,
    "jenis_kelamin": jenisKelamin,
    "tanggal_lahir":
        "${tanggalLahir!.year.toString().padLeft(4, '0')}-${tanggalLahir!.month.toString().padLeft(2, '0')}-${tanggalLahir!.day.toString().padLeft(2, '0')}",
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
    "status_akademis": statusAkademis,
  };
}

class Notification {
  int? id;
  String? userId;
  String? typeId;
  Name? name;
  String? message;
  String? payload;
  MobileTarget? mobileTarget;
  String? webTarget;
  Pivot? pivot;

  Notification({
    this.id,
    this.userId,
    this.typeId,
    this.name,
    this.message,
    this.payload,
    this.mobileTarget,
    this.webTarget,
    this.pivot,
  });

  factory Notification.fromJson(Map<String, dynamic> json) => Notification(
    id: json["id"],
    userId: json["user_id"],
    typeId: json["type_id"],
    name: nameValues.map[json["name"]]!,
    message: json["message"],
    payload: json["payload"],
    mobileTarget: mobileTargetValues.map[json["mobile_target"]]!,
    webTarget: json["web_target"],
    pivot: json["pivot"] == null ? null : Pivot.fromJson(json["pivot"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "type_id": typeId,
    "name": nameValues.reverse[name],
    "message": message,
    "payload": payload,
    "mobile_target": mobileTargetValues.reverse[mobileTarget],
    "web_target": webTarget,
    "pivot": pivot?.toJson(),
  };
}

enum MobileTarget { BLA_BLA_BLA, MOBILE_PENILAIAN_123 }

final mobileTargetValues = EnumValues({
  "bla bla bla": MobileTarget.BLA_BLA_BLA,
  "/mobile/penilaian/123": MobileTarget.MOBILE_PENILAIAN_123,
});

enum Name {
  EPA_EVALUATED,
  MINI_CEX_EVALUATED,
  MINI_CEX_REJECTED,
  MINI_CEX_REQUIRED,
  RESEARCH_ADDED,
  RESEARCH_EVALUATED,
  RESEARCH_UPDATED,
}

final nameValues = EnumValues({
  "EPA Evaluated": Name.EPA_EVALUATED,
  "Mini-CEX Evaluated": Name.MINI_CEX_EVALUATED,
  "Mini-CEX Rejected": Name.MINI_CEX_REJECTED,
  "Mini-CEX Required": Name.MINI_CEX_REQUIRED,
  "Research Added": Name.RESEARCH_ADDED,
  "Research Evaluated": Name.RESEARCH_EVALUATED,
  "Research Updated": Name.RESEARCH_UPDATED,
});

class Pivot {
  String? userId;
  String? notificationId;
  String? statusId;

  Pivot({this.userId, this.notificationId, this.statusId});

  factory Pivot.fromJson(Map<String, dynamic> json) => Pivot(
    userId: json["user_id"],
    notificationId: json["notification_id"],
    statusId: json["status_id"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "notification_id": notificationId,
    "status_id": statusId,
  };
}

class Role {
  int? id;
  String? roleName;
  String? roleDesc;
  String? roleDefault;
  DateTime? createdAt;
  DateTime? updatedAt;
  Details? details;

  Role({
    this.id,
    this.roleName,
    this.roleDesc,
    this.roleDefault,
    this.createdAt,
    this.updatedAt,
    this.details,
  });

  factory Role.fromJson(Map<String, dynamic> json) => Role(
    id: json["id"],
    roleName: json["role_name"],
    roleDesc: json["role_desc"],
    roleDefault: json["role_default"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt:
        json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    details: json["details"] == null ? null : Details.fromJson(json["details"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "role_name": roleName,
    "role_desc": roleDesc,
    "role_default": roleDefault,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "details": details?.toJson(),
  };
}

class Details {
  String? userId;
  String? roleId;

  Details({this.userId, this.roleId});

  factory Details.fromJson(Map<String, dynamic> json) =>
      Details(userId: json["user_id"], roleId: json["role_id"]);

  Map<String, dynamic> toJson() => {"user_id": userId, "role_id": roleId};
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
