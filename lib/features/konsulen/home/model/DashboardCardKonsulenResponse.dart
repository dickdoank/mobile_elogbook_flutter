// To parse this JSON data, do
//
//     final dashboardCardKonsulenResponse = dashboardCardKonsulenResponseFromJson(jsonString);

import 'dart:convert';

DashboardCardKonsulenResponse dashboardCardKonsulenResponseFromJson(String str) => DashboardCardKonsulenResponse.fromJson(json.decode(str));

String dashboardCardKonsulenResponseToJson(DashboardCardKonsulenResponse data) => json.encode(data.toJson());

class DashboardCardKonsulenResponse {
  int? status;
  String? statusMessage;
  int? dataCount;
  Data? data;

  DashboardCardKonsulenResponse({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.data,
  });

  factory DashboardCardKonsulenResponse.fromJson(Map<String, dynamic> json) => DashboardCardKonsulenResponse(
    status: json["status"],
    statusMessage: json["statusMessage"],
    dataCount: json["dataCount"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data": data?.toJson(),
  };
}

class Data {
  CardCountGroub? cardCountGroub;

  Data({
    this.cardCountGroub,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    cardCountGroub: json["cardCountGroub"] == null ? null : CardCountGroub.fromJson(json["cardCountGroub"]),
  );

  Map<String, dynamic> toJson() => {
    "cardCountGroub": cardCountGroub?.toJson(),
  };
}

class CardCountGroub {
  EpaAssessed? epaAssessed;
  EpaAssessed? researchCompleted;

  CardCountGroub({
    this.epaAssessed,
    this.researchCompleted,
  });

  factory CardCountGroub.fromJson(Map<String, dynamic> json) => CardCountGroub(
    epaAssessed: json["epaAssessed"] == null ? null : EpaAssessed.fromJson(json["epaAssessed"]),
    researchCompleted: json["researchCompleted"] == null ? null : EpaAssessed.fromJson(json["researchCompleted"]),
  );

  Map<String, dynamic> toJson() => {
    "epaAssessed": epaAssessed?.toJson(),
    "researchCompleted": researchCompleted?.toJson(),
  };
}

class EpaAssessed {
  int? count;
  int? setupId;

  EpaAssessed({
    this.count,
    this.setupId,
  });

  factory EpaAssessed.fromJson(Map<String, dynamic> json) => EpaAssessed(
    count: json["count"],
    setupId: json["setup_id"],
  );

  Map<String, dynamic> toJson() => {
    "count": count,
    "setup_id": setupId,
  };
}
