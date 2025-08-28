import 'dart:convert';

DasboardGrafikKonseulenResponse dasboardGrafikKonseulenResponseFromJson(
    String str,
    ) =>
    DasboardGrafikKonseulenResponse.fromJson(
      json.decode(str) as Map<String, dynamic>,
    );

String dasboardGrafikKonseulenResponseToJson(
    DasboardGrafikKonseulenResponse data,
    ) =>
    json.encode(data.toJson());

class DasboardGrafikKonseulenResponse {
  final DashboardChartKonsulenData? data;
  final int? dataCount;
  final int? status;
  final String? statusMessage;

  DasboardGrafikKonseulenResponse({
    this.data,
    this.dataCount,
    this.status,
    this.statusMessage,
  });

  /// Default kosong aman
  factory DasboardGrafikKonseulenResponse.empty() =>
      DasboardGrafikKonseulenResponse(
        data: DashboardChartKonsulenData.empty(),
        dataCount: 0,
        status: 0,
        statusMessage: '',
      );

  DasboardGrafikKonseulenResponse copyWith({
    DashboardChartKonsulenData? data,
    int? dataCount,
    int? status,
    String? statusMessage,
  }) =>
      DasboardGrafikKonseulenResponse(
        data: data ?? this.data,
        dataCount: dataCount ?? this.dataCount,
        status: status ?? this.status,
        statusMessage: statusMessage ?? this.statusMessage,
      );

  factory DasboardGrafikKonseulenResponse.fromJson(Map<String, dynamic> json) {
    return DasboardGrafikKonseulenResponse(
      data: json["data"] == null
          ? DashboardChartKonsulenData.empty()
          : DashboardChartKonsulenData.fromJson(
        json["data"] as Map<String, dynamic>,
      ),
      dataCount: json["dataCount"] is int
          ? json["dataCount"] as int
          : int.tryParse("${json["dataCount"]}"),
      status: json["status"] is int
          ? json["status"] as int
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

/// ===== Data (berisi dua chart) =====
class DashboardChartKonsulenData {
  final DashboardChartLogResponseKonsulen procedureLogChart;
  final DashboardChartLogResponseKonsulen researchChart;

  DashboardChartKonsulenData({
    required this.procedureLogChart,
    required this.researchChart,
  });

  factory DashboardChartKonsulenData.empty() => DashboardChartKonsulenData(
    procedureLogChart: DashboardChartLogResponseKonsulen.empty(),
    researchChart: DashboardChartLogResponseKonsulen.empty(),
  );

  DashboardChartKonsulenData copyWith({
    DashboardChartLogResponseKonsulen? procedureLogChartKonsulen,
    DashboardChartLogResponseKonsulen? researchChartKonsulen,
  }) =>
      DashboardChartKonsulenData(
        procedureLogChart: procedureLogChartKonsulen ?? this.procedureLogChart,
        researchChart: researchChartKonsulen ?? this.researchChart,
      );

  factory DashboardChartKonsulenData.fromJson(Map<String, dynamic> json) =>
      DashboardChartKonsulenData(
        procedureLogChart: json["procedureLogChartKonsulen"] == null
            ? DashboardChartLogResponseKonsulen.empty()
            : DashboardChartLogResponseKonsulen.fromJson(
          json["procedureLogChartKonsulen"]
          as Map<String, dynamic>,
        ),
        researchChart: json["researchChartKonsulen"] == null
            ? DashboardChartLogResponseKonsulen.empty()
            : DashboardChartLogResponseKonsulen.fromJson(
          json["researchChartKonsulen"]
          as Map<String, dynamic>,
        ),
      );

  Map<String, dynamic> toJson() => {
    "procedureLogChartKonsulen": procedureLogChart.toJson(),
    "researchChartKonsulen": researchChart.toJson(),
  };

  /// Helper untuk ambil chart berdasarkan key API
  /// key valid: 'procedureLogChartKonsulen' | 'researchChartKonsulen'
  DashboardChartLogResponseKonsulen chartByKey(String key) {
    switch (key) {
      case 'procedureLogChartKonsulen':
        return procedureLogChart;
      case 'researchChartKonsulen':
        return researchChart;
      default:
        return DashboardChartLogResponseKonsulen.empty();
    }
  }
}

/// ===== Struktur chart (labels + data) =====
class DashboardChartLogResponseKonsulen {
  List<int> data;
  List<String> labels;

  DashboardChartLogResponseKonsulen({
    required this.data,
    required this.labels,
  });

  factory DashboardChartLogResponseKonsulen.empty() =>
      DashboardChartLogResponseKonsulen(data: const [], labels: const []);

  DashboardChartLogResponseKonsulen copyWith({
    List<int>? data,
    List<String>? labels,
  }) =>
      DashboardChartLogResponseKonsulen(
        data: data ?? this.data,
        labels: labels ?? this.labels,
      );

  factory DashboardChartLogResponseKonsulen.fromJson(
      Map<String, dynamic> json) =>
      DashboardChartLogResponseKonsulen(
        data: (json["data"] as List?)
            ?.map((x) {
          if (x is int) return x;
          if (x is num) return x.toInt();
          return int.tryParse("$x") ?? 0;
        })
            .toList() ??
            const [],
        labels: (json["labels"] as List?)
            ?.map((x) => x?.toString() ?? '')
            .toList() ??
            const [],
      );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x)),
    "labels": List<dynamic>.from(labels.map((x) => x)),
  };
}
