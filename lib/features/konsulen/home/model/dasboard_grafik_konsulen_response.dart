// To parse this JSON data, do
//
//     final dasboardGrafikKonseulenResponse = dasboardGrafikKonseulenResponseFromJson(jsonString);

import 'dart:convert';

DasboardGrafikKonseulenResponse dasboardGrafikKonseulenResponseFromJson(
  String str,
) => DasboardGrafikKonseulenResponse.fromJson(json.decode(str));

String dasboardGrafikKonseulenResponseToJson(
  DasboardGrafikKonseulenResponse data,
) => json.encode(data.toJson());

class DasboardGrafikKonseulenResponse {
  int? status;
  String? statusMessage;
  int? dataCount;
  Data? data;

  DasboardGrafikKonseulenResponse({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.data,
  });

  factory DasboardGrafikKonseulenResponse.fromJson(Map<String, dynamic> json) =>
      DasboardGrafikKonseulenResponse(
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
  ProcedureLogChart? procedureLogChart;

  Data({this.procedureLogChart});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    procedureLogChart:
        json["procedureLogChart"] == null
            ? ProcedureLogChart.empty()
            : ProcedureLogChart.fromJson(json["procedureLogChart"]),
  );

  Map<String, dynamic> toJson() => {
    "procedureLogChart": procedureLogChart?.toJson(),
  };
}

class ProcedureLogChart {
  List<String>? labels;
  List<int>? data;

  ProcedureLogChart({this.labels, this.data});
  factory ProcedureLogChart.empty() =>
      ProcedureLogChart(data: const [], labels: const []);

  factory ProcedureLogChart.fromJson(Map<String, dynamic> json) =>
      ProcedureLogChart(
        labels:
            json["labels"] == null
                ? []
                : List<String>.from(json["labels"]!.map((x) => x)),
        data:
            json["data"] == null
                ? []
                : List<int>.from(json["data"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
    "labels": labels == null ? [] : List<dynamic>.from(labels!.map((x) => x)),
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x)),
  };
}
