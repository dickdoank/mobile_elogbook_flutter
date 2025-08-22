// To parse this JSON data, do
//
// final model = ProcedureLogChartResponseModel.fromJson(jsonMap);

import 'dart:convert';

ProcedureLogChartResponseModel procedureLogChartResponseModelFromJson(
  String str,
) => ProcedureLogChartResponseModel.fromJson(json.decode(str));

String procedureLogChartResponseModelToJson(
  ProcedureLogChartResponseModel data,
) => json.encode(data.toJson());

class ProcedureLogChartResponseModel {
  final Data? data;
  final int? dataCount;
  final int? status;
  final String? statusMessage;

  ProcedureLogChartResponseModel({
    this.data,
    this.dataCount,
    this.status,
    this.statusMessage,
  });

  /// Default kosong aman
  factory ProcedureLogChartResponseModel.empty() =>
      ProcedureLogChartResponseModel(
        data: Data.empty(),
        dataCount: 0,
        status: 0,
        statusMessage: '',
      );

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

  factory ProcedureLogChartResponseModel.fromJson(Map<String, dynamic> json) {
    return ProcedureLogChartResponseModel(
      data: json["data"] == null ? Data.empty() : Data.fromJson(json["data"]),
      dataCount:
          json["dataCount"] is int
              ? json["dataCount"]
              : int.tryParse("${json["dataCount"]}"),
      status:
          json["status"] is int
              ? json["status"]
              : int.tryParse("${json["status"]}"),
      statusMessage: json["statusMessage"]?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    "data": data?.toJson(),
    "dataCount": dataCount,
    "status": status,
    "statusMessage": statusMessage,
  };
}

class Data {
  final ProcedureLogChart procedureLogChart;

  Data({required this.procedureLogChart});

  factory Data.empty() => Data(procedureLogChart: ProcedureLogChart.empty());

  Data copyWith({ProcedureLogChart? procedureLogChart}) =>
      Data(procedureLogChart: procedureLogChart ?? this.procedureLogChart);

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    procedureLogChart:
        json["procedureLogChart"] == null
            ? ProcedureLogChart.empty()
            : ProcedureLogChart.fromJson(json["procedureLogChart"]),
  );

  Map<String, dynamic> toJson() => {
    "procedureLogChart": procedureLogChart.toJson(),
  };
}

class ProcedureLogChart {
  final List<int> data;
  final List<String> labels;

  ProcedureLogChart({required this.data, required this.labels});

  factory ProcedureLogChart.empty() =>
      ProcedureLogChart(data: const [], labels: const []);

  ProcedureLogChart copyWith({List<int>? data, List<String>? labels}) =>
      ProcedureLogChart(data: data ?? this.data, labels: labels ?? this.labels);

  factory ProcedureLogChart.fromJson(Map<String, dynamic> json) =>
      ProcedureLogChart(
        data:
            (json["data"] as List?)?.map((x) {
              if (x is int) return x;
              // kalau datangnya string/num, coba konversi
              if (x is num) return x.toInt();
              return int.tryParse("$x") ?? 0;
            }).toList() ??
            const [],
        labels:
            (json["labels"] as List?)
                ?.map((x) => x?.toString() ?? '')
                .toList() ??
            const [],
      );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x)),
    "labels": List<dynamic>.from(labels.map((x) => x)),
  };
}
