// To parse this JSON data, do
//
//     final notificationsRefreshResponseModel = notificationsRefreshResponseModelFromJson(jsonString);

import 'dart:convert';

NotificationsRefreshResponseModel notificationsRefreshResponseModelFromJson(
  String str,
) => NotificationsRefreshResponseModel.fromJson(json.decode(str));

String notificationsRefreshResponseModelToJson(
  NotificationsRefreshResponseModel data,
) => json.encode(data.toJson());

class NotificationsRefreshResponseModel {
  int status;
  String statusMessage;
  int dataCount;
  List<Datum> data;

  NotificationsRefreshResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.data,
  });

  factory NotificationsRefreshResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => NotificationsRefreshResponseModel(
    status: json["status"],
    statusMessage: json["statusMessage"],
    dataCount: json["dataCount"],
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  int id;
  String userId;
  String typeId;
  DatumName name;
  String message;
  String payload;
  MobileTarget mobileTarget;
  String webTarget;
  Pivot pivot;

  Datum({
    required this.id,
    required this.userId,
    required this.typeId,
    required this.name,
    required this.message,
    required this.payload,
    required this.mobileTarget,
    required this.webTarget,
    required this.pivot,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    userId: json["user_id"],
    typeId: json["type_id"],
    name: datumNameValues.map[json["name"]]!,
    message: json["message"],
    payload: json["payload"],
    mobileTarget: mobileTargetValues.map[json["mobile_target"]]!,
    webTarget: json["web_target"],
    pivot: Pivot.fromJson(json["pivot"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "type_id": typeId,
    "name": datumNameValues.reverse[name],
    "message": message,
    "payload": payload,
    "mobile_target": mobileTargetValues.reverse[mobileTarget],
    "web_target": webTarget,
    "pivot": pivot.toJson(),
  };
}

enum MobileTarget { BLA_BLA_BLA }

final mobileTargetValues = EnumValues({
  "bla bla bla": MobileTarget.BLA_BLA_BLA,
});

enum DatumName { MINI_CEX_EVALUATED, MINI_CEX_REJECTED, RESEARCH_UPDATED }

final datumNameValues = EnumValues({
  "Mini-CEX Evaluated": DatumName.MINI_CEX_EVALUATED,
  "Mini-CEX Rejected": DatumName.MINI_CEX_REJECTED,
  "Research Updated": DatumName.RESEARCH_UPDATED,
});

class Pivot {
  String userId;
  String notificationId;
  String statusId;
  Status status;

  Pivot({
    required this.userId,
    required this.notificationId,
    required this.statusId,
    required this.status,
  });

  factory Pivot.fromJson(Map<String, dynamic> json) => Pivot(
    userId: json["user_id"],
    notificationId: json["notification_id"],
    statusId: json["status_id"],
    status: Status.fromJson(json["status"]),
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "notification_id": notificationId,
    "status_id": statusId,
    "status": status.toJson(),
  };
}

class Status {
  int id;
  Type type;
  Category category;
  StatusName name;
  Desc desc;

  Status({
    required this.id,
    required this.type,
    required this.category,
    required this.name,
    required this.desc,
  });

  factory Status.fromJson(Map<String, dynamic> json) => Status(
    id: json["id"],
    type: typeValues.map[json["type"]]!,
    category: categoryValues.map[json["category"]]!,
    name: statusNameValues.map[json["name"]]!,
    desc: descValues.map[json["desc"]]!,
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

final categoryValues = EnumValues({"Notification ": Category.NOTIFICATION});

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
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
