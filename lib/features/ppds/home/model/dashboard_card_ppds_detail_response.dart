import 'dart:convert';

DashboardCardPpdsDetailResponse dashboarCardDetailFromJson(String str) =>
    DashboardCardPpdsDetailResponse.fromJson(json.decode(str));

String dashboarCardDetailToJson(DashboardCardPpdsDetailResponse data) =>
    json.encode(data.toJson());

class DashboardCardPpdsDetailResponse {
  int? status;
  String? statusMessage;
  int? dataCount;
  DashboardCardPpdsDetailData? data;

  DashboardCardPpdsDetailResponse({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.data,
  });

  factory DashboardCardPpdsDetailResponse.fromJson(Map<String, dynamic> json) =>
      DashboardCardPpdsDetailResponse(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        data:
            json["data"] == null
                ? DashboardCardPpdsDetailData.empty()
                : DashboardCardPpdsDetailData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data": data?.toJson(),
  };

  /// fallback ketika API kosong/error
  factory DashboardCardPpdsDetailResponse.empty([String? msg]) =>
      DashboardCardPpdsDetailResponse(
        status: 0,
        statusMessage: msg ?? "Empty",
        dataCount: 0,
        data: DashboardCardPpdsDetailData.empty(),
      );
}

class DashboardCardPpdsDetailData {
  List<String>? labels;
  List<Dataset>? datasets;

  DashboardCardPpdsDetailData({this.labels, this.datasets});

  factory DashboardCardPpdsDetailData.fromJson(Map<String, dynamic> json) =>
      DashboardCardPpdsDetailData(
        labels:
            json["labels"] == null
                ? []
                : List<String>.from(json["labels"]!.map((x) => x)),
        datasets:
            json["datasets"] == null
                ? []
                : List<Dataset>.from(
                  json["datasets"]!.map((x) => Dataset.fromJson(x)),
                ),
      );

  Map<String, dynamic> toJson() => {
    "labels": labels == null ? [] : List<dynamic>.from(labels!.map((x) => x)),
    "datasets":
        datasets == null
            ? []
            : List<dynamic>.from(datasets!.map((x) => x.toJson())),
  };

  factory DashboardCardPpdsDetailData.empty() =>
      DashboardCardPpdsDetailData(labels: [], datasets: []);
}

class Dataset {
  String? label;
  List<int>? yAxis;

  Dataset({this.label, this.yAxis});

  factory Dataset.fromJson(Map<String, dynamic> json) => Dataset(
    label: json["label"],
    yAxis:
        json["yAxis"] == null
            ? []
            : List<int>.from(json["yAxis"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "label": label,
    "yAxis": yAxis == null ? [] : List<dynamic>.from(yAxis!.map((x) => x)),
  };

  factory Dataset.empty() => Dataset(label: "-", yAxis: []);
}
