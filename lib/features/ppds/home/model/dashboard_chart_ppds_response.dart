// dashboard_chart_ppds_response_model.dart
//
// Full response model untuk PPDS Dashboard Charts:
// - procedureLogChart
// - researchChart
// - examRequiredChart

import 'dart:convert';

/// Parser helpers
DashboardChartPPPDSResponseModel dashboardChartPPPDSResponseModelFromJson(
  String str,
) => DashboardChartPPPDSResponseModel.fromJson(
  json.decode(str) as Map<String, dynamic>,
);

String dashboardChartPPPDSResponseModelToJson(
  DashboardChartPPPDSResponseModel data,
) => json.encode(data.toJson());

/// ===== Root =====
class DashboardChartPPPDSResponseModel {
  final DashboardChartPPDSData? data;
  final int? dataCount;
  final int? status;
  final String? statusMessage;

  DashboardChartPPPDSResponseModel({
    this.data,
    this.dataCount,
    this.status,
    this.statusMessage,
  });

  /// Default kosong aman
  factory DashboardChartPPPDSResponseModel.empty() =>
      DashboardChartPPPDSResponseModel(
        data: DashboardChartPPDSData.empty(),
        dataCount: 0,
        status: 0,
        statusMessage: '',
      );

  DashboardChartPPPDSResponseModel copyWith({
    DashboardChartPPDSData? data,
    int? dataCount,
    int? status,
    String? statusMessage,
  }) => DashboardChartPPPDSResponseModel(
    data: data ?? this.data,
    dataCount: dataCount ?? this.dataCount,
    status: status ?? this.status,
    statusMessage: statusMessage ?? this.statusMessage,
  );

  factory DashboardChartPPPDSResponseModel.fromJson(Map<String, dynamic> json) {
    return DashboardChartPPPDSResponseModel(
      data:
          json["data"] == null
              ? DashboardChartPPDSData.empty()
              : DashboardChartPPDSData.fromJson(json["data"]),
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

/// ===== Data (berisi tiga chart) =====
class DashboardChartPPDSData {
  final DashboardChartLogResponse procedureLogChart;
  final DashboardChartLogResponse researchChart;
  final DashboardChartLogResponse examRequiredChart;

  DashboardChartPPDSData({
    required this.procedureLogChart,
    required this.researchChart,
    required this.examRequiredChart,
  });

  factory DashboardChartPPDSData.empty() => DashboardChartPPDSData(
    procedureLogChart: DashboardChartLogResponse.empty(),
    researchChart: DashboardChartLogResponse.empty(),
    examRequiredChart: DashboardChartLogResponse.empty(),
  );

  DashboardChartPPDSData copyWith({
    DashboardChartLogResponse? procedureLogChart,
    DashboardChartLogResponse? researchChart,
    DashboardChartLogResponse? examRequiredChart,
  }) => DashboardChartPPDSData(
    procedureLogChart: procedureLogChart ?? this.procedureLogChart,
    researchChart: researchChart ?? this.researchChart,
    examRequiredChart: examRequiredChart ?? this.examRequiredChart,
  );

  factory DashboardChartPPDSData.fromJson(Map<String, dynamic> json) =>
      DashboardChartPPDSData(
        procedureLogChart:
            json["procedureLogChart"] == null
                ? DashboardChartLogResponse.empty()
                : DashboardChartLogResponse.fromJson(json["procedureLogChart"]),
        researchChart:
            json["researchChart"] == null
                ? DashboardChartLogResponse.empty()
                : DashboardChartLogResponse.fromJson(json["researchChart"]),
        examRequiredChart:
            json["examRequiredChart"] == null
                ? DashboardChartLogResponse.empty()
                : DashboardChartLogResponse.fromJson(json["examRequiredChart"]),
      );

  Map<String, dynamic> toJson() => {
    "procedureLogChart": procedureLogChart.toJson(),
    "researchChart": researchChart.toJson(),
    "examRequiredChart": examRequiredChart.toJson(),
  };

  /// Helper untuk ambil chart berdasarkan key API
  /// key valid: 'procedureLogChart' | 'researchChart' | 'examRequiredChart'
  DashboardChartLogResponse chartByKey(String key) {
    switch (key) {
      case 'procedureLogChart':
        return procedureLogChart;
      case 'researchChart':
        return researchChart;
      case 'examRequiredChart':
        return examRequiredChart;
      default:
        return DashboardChartLogResponse.empty();
    }
  }
}

/// ===== Struktur chart (labels + data) =====
class DashboardChartLogResponse {
  final List<int> data;
  final List<String> labels;

  DashboardChartLogResponse({required this.data, required this.labels});

  factory DashboardChartLogResponse.empty() =>
      DashboardChartLogResponse(data: const [], labels: const []);

  DashboardChartLogResponse copyWith({List<int>? data, List<String>? labels}) =>
      DashboardChartLogResponse(
        data: data ?? this.data,
        labels: labels ?? this.labels,
      );

  factory DashboardChartLogResponse.fromJson(Map<String, dynamic> json) =>
      DashboardChartLogResponse(
        data:
            (json["data"] as List?)?.map((x) {
              if (x is int) return x;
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
