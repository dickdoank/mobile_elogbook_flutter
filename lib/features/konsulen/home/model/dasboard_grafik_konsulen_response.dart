import 'dart:convert';

DasboardGrafikKonsulenResponse welcomeFromJson(String str) =>
    DasboardGrafikKonsulenResponse.fromJson(json.decode(str));

String welcomeToJson(DasboardGrafikKonsulenResponse data) =>
    json.encode(data.toJson());

class DasboardGrafikKonsulenResponse {
  int? status;
  String? statusMessage;
  int? dataCount;
  Data? data;

  DasboardGrafikKonsulenResponse({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.data,
  });

  factory DasboardGrafikKonsulenResponse.fromJson(Map<String, dynamic> json) =>
      DasboardGrafikKonsulenResponse(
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
            ? null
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
