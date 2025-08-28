// To parse this JSON data, do
//
//     final dashboardCardPpdsResponse = dashboardCardPpdsResponseFromJson(jsonString);

import 'dart:convert';

DashboardCardPpdsResponse dashboardCardPpdsResponseFromJson(String str) =>
    DashboardCardPpdsResponse.fromJson(json.decode(str));

String dashboardCardPpdsResponseToJson(DashboardCardPpdsResponse data) =>
    json.encode(data.toJson());

class DashboardCardPpdsResponse {
  int? status;
  String? statusMessage;
  int? dataCount;
  DashboardCardResponseData? data;

  DashboardCardPpdsResponse({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.data,
  });

  factory DashboardCardPpdsResponse.fromJson(Map<String, dynamic> json) =>
      DashboardCardPpdsResponse(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        data:
            json["data"] == null
                ? null
                : DashboardCardResponseData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data": data?.toJson(),
  };
}

class DashboardCardResponseData {
  CardCountGroub? cardCountGroub;

  DashboardCardResponseData({this.cardCountGroub});

  factory DashboardCardResponseData.fromJson(Map<String, dynamic> json) =>
      DashboardCardResponseData(
        cardCountGroub:
            json["cardCountGroub"] == null
                ? null
                : CardCountGroub.fromJson(json["cardCountGroub"]),
      );

  Map<String, dynamic> toJson() => {"cardCountGroub": cardCountGroub?.toJson()};
}

class CardCountGroub {
  CompetencyReached? epaAssessed;
  CompetencyReached? proceduresPerformed;
  CompetencyReached? researchCompleted;
  CompetencyReached? competencyReached;

  CardCountGroub({
    this.epaAssessed,
    this.proceduresPerformed,
    this.researchCompleted,
    this.competencyReached,
  });

  factory CardCountGroub.fromJson(Map<String, dynamic> json) => CardCountGroub(
    epaAssessed:
        json["epaAssessed"] == null
            ? null
            : CompetencyReached.fromJson(json["epaAssessed"]),
    proceduresPerformed:
        json["proceduresPerformed"] == null
            ? null
            : CompetencyReached.fromJson(json["proceduresPerformed"]),
    researchCompleted:
        json["researchCompleted"] == null
            ? null
            : CompetencyReached.fromJson(json["researchCompleted"]),
    competencyReached:
        json["competencyReached"] == null
            ? null
            : CompetencyReached.fromJson(json["competencyReached"]),
  );

  Map<String, dynamic> toJson() => {
    "epaAssessed": epaAssessed?.toJson(),
    "proceduresPerformed": proceduresPerformed?.toJson(),
    "researchCompleted": researchCompleted?.toJson(),
    "competencyReached": competencyReached?.toJson(),
  };
}

class CompetencyReached {
  int? count;
  int? setupId;

  CompetencyReached({this.count, this.setupId});

  factory CompetencyReached.fromJson(Map<String, dynamic> json) =>
      CompetencyReached(count: json["count"], setupId: json["setup_id"]);

  Map<String, dynamic> toJson() => {"count": count, "setup_id": setupId};
}
