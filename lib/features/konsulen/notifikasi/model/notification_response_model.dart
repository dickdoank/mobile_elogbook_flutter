// notification_response_model.dart
import 'dart:convert';

NotificationResponseModel notificationResponseModelFromJson(String str) =>
    NotificationResponseModel.fromJson(json.decode(str));

String notificationResponseModelToJson(NotificationResponseModel data) =>
    json.encode(data.toJson());

class NotificationResponseModel {
  final int? status;
  final String? statusMessage;
  final int? dataCount;
  final List<NotificationResponseData> data;

  NotificationResponseModel({
    this.status,
    this.statusMessage,
    this.dataCount,
    required this.data,
  });

  /// ✅ Empty state (aman dipakai di VM/Rx sebagai nilai awal)
  factory NotificationResponseModel.empty() => NotificationResponseModel(
    status: 0,
    statusMessage: "",
    dataCount: 0,
    data: const [],
  );

  factory NotificationResponseModel.fromJson(Map<String, dynamic> json) =>
      NotificationResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        data:
            (json["data"] as List?)
                ?.map((x) => NotificationResponseData.fromJson(x))
                .toList() ??
            const [],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data": data.map((x) => x.toJson()).toList(),
  };
}

class NotificationResponseData {
  final int? id;
  final String? userId;
  final String? typeId;
  final NotificationResponseDataName? name;
  final String? message;
  final String? payload;
  final MobileTarget? mobileTarget;
  final String? webTarget;
  final Pivot? pivot;

  NotificationResponseData({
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

  factory NotificationResponseData.fromJson(Map<String, dynamic> json) =>
      NotificationResponseData(
        id: json["id"],
        userId: json["user_id"],
        typeId: json["type_id"],
        name: _safeEnumDecode(
          NotificationResponseDataNameValues.map,
          json["name"],
        ),
        message: json["message"],
        payload: json["payload"],
        mobileTarget: _safeEnumDecode(
          mobileTargetValues.map,
          json["mobile_target"],
        ),
        webTarget: json["web_target"],
        pivot: json["pivot"] == null ? null : Pivot.fromJson(json["pivot"]),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "type_id": typeId,
    "name": NotificationResponseDataNameValues.reverse[name],
    "message": message,
    "payload": payload,
    "mobile_target": mobileTargetValues.reverse[mobileTarget],
    "web_target": webTarget,
    "pivot": pivot?.toJson(),
  };
}

// ===== Enums & helpers =====

enum MobileTarget { BLA_BLA_BLA }

final mobileTargetValues = EnumValues({
  "bla bla bla": MobileTarget.BLA_BLA_BLA,
});

enum NotificationResponseDataName {
  MINI_CEX_EVALUATED,
  MINI_CEX_REJECTED,
  RESEARCH_UPDATED,
}

final NotificationResponseDataNameValues = EnumValues({
  "Mini-CEX Evaluated": NotificationResponseDataName.MINI_CEX_EVALUATED,
  "Mini-CEX Rejected": NotificationResponseDataName.MINI_CEX_REJECTED,
  "Research Updated": NotificationResponseDataName.RESEARCH_UPDATED,
});

class Pivot {
  final String? userId;
  final String? notificationId;
  final String? statusId;
  final Status? status;

  Pivot({this.userId, this.notificationId, this.statusId, this.status});

  factory Pivot.fromJson(Map<String, dynamic> json) => Pivot(
    userId: json["user_id"],
    notificationId: json["notification_id"],
    statusId: json["status_id"],
    status: json["status"] == null ? null : Status.fromJson(json["status"]),
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "notification_id": notificationId,
    "status_id": statusId,
    "status": status?.toJson(),
  };
}

class Status {
  final int? id;
  final Type? type;
  final Category? category;
  final StatusName? name;
  final Desc? desc;

  Status({this.id, this.type, this.category, this.name, this.desc});

  factory Status.fromJson(Map<String, dynamic> json) => Status(
    id: json["id"],
    type: _safeEnumDecode(typeValues.map, json["type"]),
    category: _safeEnumDecode(categoryValues.map, json["category"]),
    name: _safeEnumDecode(statusNameValues.map, json["name"]),
    desc: _safeEnumDecode(descValues.map, json["desc"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": typeValues.reverse[type],
    "category": categoryValues.reverse[category],
    "name": statusNameValues.reverse[name],
    "desc": descValues.reverse[desc],
  };
}

enum Category { NOTIFICATION }

final categoryValues = EnumValues({
  // Hati-hati kalau BE kirim "Notification " (ada spasi) — tambahkan dua mapping:
  "Notification": Category.NOTIFICATION,
  "Notification ": Category.NOTIFICATION,
});

enum Desc {
  NOTIFIKASI_BELUM_DI_LIHAT_OLEH_RECEIVER,
  NOTIFIKASI_TELAH_DI_BACA_OLEH_RECEIVER,
}

final descValues = EnumValues({
  "Notifikasi Belum Di lihat oleh receiver":
      Desc.NOTIFIKASI_BELUM_DI_LIHAT_OLEH_RECEIVER,
  "Notifikasi Telah DiBaca Oleh Receiver":
      Desc.NOTIFIKASI_TELAH_DI_BACA_OLEH_RECEIVER,
});

enum StatusName { NOT_SEAN, SEAN }

final statusNameValues = EnumValues({
  "Not Sean": StatusName.NOT_SEAN,
  "Sean": StatusName.SEAN,
});

enum Type { NOTIFICATION }

final typeValues = EnumValues({"Notification": Type.NOTIFICATION});

class EnumValues<T> {
  final Map<String, T> map;
  late final Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}

/// ✅ Helper aman untuk decode enum yang mungkin null/unknown
T? _safeEnumDecode<T>(Map<String, T> mapping, dynamic raw) {
  if (raw == null) return null;
  final key = raw is String ? raw : raw.toString();
  // coba persis
  if (mapping.containsKey(key)) return mapping[key];
  // coba trim kalau ada spasi tak sengaja
  final trimmed = key.trim();
  if (mapping.containsKey(trimmed)) return mapping[trimmed];
  // gagal → null (jangan throw)
  return null;
}
