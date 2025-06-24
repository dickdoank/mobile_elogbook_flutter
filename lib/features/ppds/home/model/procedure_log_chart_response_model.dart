// To parse this JSON data, do
//
//     final procedureLogChartResponseModel = procedureLogChartResponseModelFromJson(jsonString);

import 'dart:convert';

ProcedureLogChartResponseModel procedureLogChartResponseModelFromJson(
  String str,
) => ProcedureLogChartResponseModel.fromJson(json.decode(str));

String procedureLogChartResponseModelToJson(
  ProcedureLogChartResponseModel data,
) => json.encode(data.toJson());

///Request
class ProcedureLogChartResponseModel {
  Data? data;
  int? dataCount;
  int? status;
  String? statusMessage;

  ProcedureLogChartResponseModel({
    this.data,
    this.dataCount,
    this.status,
    this.statusMessage,
  });

  ProcedureLogChartResponseModel copyWith({
    Data? data,
    int? dataCount,
    int? status,
    String? statusMessage,
  }) => ProcedureLogChartResponseModel(
    data: data ?? this.data,
    dataCount: dataCount ?? this.dataCount,
    status: status ?? this.status,
    statusMessage: statusMessage ?? this.statusMessage,
  );

  factory ProcedureLogChartResponseModel.fromJson(Map<String, dynamic> json) =>
      ProcedureLogChartResponseModel(
        data: Data.fromJson(json["data"]),
        dataCount: json["dataCount"],
        status: json["status"],
        statusMessage: json["statusMessage"],
      );

  Map<String, dynamic> toJson() => {
    "data": data?.toJson(),
    "dataCount": dataCount,
    "status": status,
    "statusMessage": statusMessage,
  };
}

class Data {
  ProcedureLogChart procedureLogChart;

  Data({required this.procedureLogChart});

  Data copyWith({ProcedureLogChart? procedureLogChart}) =>
      Data(procedureLogChart: procedureLogChart ?? this.procedureLogChart);

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    procedureLogChart: ProcedureLogChart.fromJson(json["procedureLogChart"]),
  );

  Map<String, dynamic> toJson() => {
    "procedureLogChart": procedureLogChart.toJson(),
  };
}

class ProcedureLogChart {
  List<int> data;
  List<String> labels;

  ProcedureLogChart({required this.data, required this.labels});

  ProcedureLogChart copyWith({List<int>? data, List<String>? labels}) =>
      ProcedureLogChart(data: data ?? this.data, labels: labels ?? this.labels);

  factory ProcedureLogChart.fromJson(Map<String, dynamic> json) =>
      ProcedureLogChart(
        data: List<int>.from(json["data"].map((x) => x)),
        labels: List<String>.from(json["labels"].map((x) => x.toString())),
      );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x)),
    "labels": List<dynamic>.from(labels.map((x) => x)),
  };
}
