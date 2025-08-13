import 'dart:convert';

DashboardPpdsResponse dashboardPpdsResponseFromJson(String str) =>
    DashboardPpdsResponse.fromJson(json.decode(str));

String dashboardPpdsResponseToJson(DashboardPpdsResponse data) =>
    json.encode(data.toJson());

///Request
class DashboardPpdsResponse {
  Data? data;
  int? dataCount;
  int? status;
  String? statusMessage;

  DashboardPpdsResponse({
    this.data,
    this.dataCount,
    this.status,
    this.statusMessage,
  });

  DashboardPpdsResponse copyWith({
    Data? data,
    int? dataCount,
    int? status,
    String? statusMessage,
  }) => DashboardPpdsResponse(
    data: data ?? this.data,
    dataCount: dataCount ?? this.dataCount,
    status: status ?? this.status,
    statusMessage: statusMessage ?? this.statusMessage,
  );

  factory DashboardPpdsResponse.fromJson(Map<String, dynamic> json) =>
      DashboardPpdsResponse(
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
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
  CardCountGroub? cardCountGroub;
  ExamRequiredChart? examRequiredChart;
  ProcedureLogChart? procedureLogChart;
  ResearchChart? researchChart;

  Data({
    this.cardCountGroub,
    this.examRequiredChart,
    this.procedureLogChart,
    this.researchChart,
  });

  Data copyWith({
    CardCountGroub? cardCountGroub,
    ExamRequiredChart? examRequiredChart,
    ProcedureLogChart? procedureLogChart,
    ResearchChart? researchChart,
  }) => Data(
    cardCountGroub: cardCountGroub ?? this.cardCountGroub,
    examRequiredChart: examRequiredChart ?? this.examRequiredChart,
    procedureLogChart: procedureLogChart ?? this.procedureLogChart,
    researchChart: researchChart ?? this.researchChart,
  );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    cardCountGroub:
        json["cardCountGroub"] == null
            ? null
            : CardCountGroub.fromJson(json["cardCountGroub"]),
    examRequiredChart:
        json["examRequiredChart"] == null
            ? null
            : ExamRequiredChart.fromJson(json["examRequiredChart"]),
    procedureLogChart:
        json["procedureLogChart"] == null
            ? null
            : ProcedureLogChart.fromJson(json["procedureLogChart"]),
    researchChart:
        json["researchChart"] == null
            ? null
            : ResearchChart.fromJson(json["researchChart"]),
  );

  Map<String, dynamic> toJson() => {
    "cardCountGroub": cardCountGroub?.toJson(),
    "examRequiredChart": examRequiredChart?.toJson(),
    "procedureLogChart": procedureLogChart?.toJson(),
    "researchChart": researchChart?.toJson(),
  };
}

class CardCountGroub {
  CompetencyReached competencyReached;
  EpaAssessed epaAssessed;
  ProceduresPerformed proceduresPerformed;
  ResearchCompleted researchCompleted;

  CardCountGroub({
    required this.competencyReached,
    required this.epaAssessed,
    required this.proceduresPerformed,
    required this.researchCompleted,
  });

  CardCountGroub copyWith({
    CompetencyReached? competencyReached,
    EpaAssessed? epaAssessed,
    ProceduresPerformed? proceduresPerformed,
    ResearchCompleted? researchCompleted,
  }) => CardCountGroub(
    competencyReached: competencyReached ?? this.competencyReached,
    epaAssessed: epaAssessed ?? this.epaAssessed,
    proceduresPerformed: proceduresPerformed ?? this.proceduresPerformed,
    researchCompleted: researchCompleted ?? this.researchCompleted,
  );

  factory CardCountGroub.fromJson(Map<String, dynamic> json) => CardCountGroub(
    competencyReached: CompetencyReached.fromJson(json["competencyReached"]),
    epaAssessed: EpaAssessed.fromJson(json["epaAssessed"]),
    proceduresPerformed: ProceduresPerformed.fromJson(
      json["proceduresPerformed"],
    ),
    researchCompleted: ResearchCompleted.fromJson(json["researchCompleted"]),
  );

  Map<String, dynamic> toJson() => {
    "competencyReached": competencyReached.toJson(),
    "epaAssessed": epaAssessed.toJson(),
    "proceduresPerformed": proceduresPerformed.toJson(),
    "researchCompleted": researchCompleted.toJson(),
  };
}

class CompetencyReached {
  int count;
  List<DetailsCompetencyReached> details;

  CompetencyReached({required this.count, required this.details});

  CompetencyReached copyWith({
    int? count,
    List<DetailsCompetencyReached>? details,
  }) => CompetencyReached(
    count: count ?? this.count,
    details: details ?? this.details,
  );

  factory CompetencyReached.fromJson(Map<String, dynamic> json) =>
      CompetencyReached(
        count: json["count"],
        details: List<DetailsCompetencyReached>.from(
          json["details"].map((x) => DetailsCompetencyReached.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "count": count,
    "details": List<dynamic>.from(details.map((x) => x.toJson())),
  };
}

class DetailsCompetencyReached {
  final int id;
  final String tanggalWaktuLog;
  final String tindakan;

  DetailsCompetencyReached({
    required this.id,
    required this.tanggalWaktuLog,
    required this.tindakan,
  });

  factory DetailsCompetencyReached.fromJson(Map<String, dynamic> json) =>
      DetailsCompetencyReached(
        id: json["id"],
        tanggalWaktuLog: json["tanggal_waktu_log"],
        tindakan: json["tindakan"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "tanggal_waktu_log": tanggalWaktuLog,
    "tindakan": tindakan,
  };
}

class EpaAssessed {
  int count;
  List<DetailsEpaAssessed> details;

  EpaAssessed({required this.count, required this.details});

  EpaAssessed copyWith({int? count, List<DetailsEpaAssessed>? details}) =>
      EpaAssessed(count: count ?? this.count, details: details ?? this.details);

  factory EpaAssessed.fromJson(Map<String, dynamic> json) => EpaAssessed(
    count: json["count"],
    details: List<DetailsEpaAssessed>.from(
      json["details"].map((x) => DetailsEpaAssessed.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "count": count,
    "details": List<dynamic>.from(details.map((x) => x)),
  };
}

class DetailsEpaAssessed {
  final int id;
  final String tanggalWaktuLog;
  final String tindakan;

  DetailsEpaAssessed({
    required this.id,
    required this.tanggalWaktuLog,
    required this.tindakan,
  });

  factory DetailsEpaAssessed.fromJson(Map<String, dynamic> json) =>
      DetailsEpaAssessed(
        id: json["id"],
        tanggalWaktuLog: json["tanggal_waktu_log"],
        tindakan: json["tindakan"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "tanggal_waktu_log": tanggalWaktuLog,
    "tindakan": tindakan,
  };
}

class ProceduresPerformed {
  int count;
  Map<String, int> details;

  ProceduresPerformed({required this.count, required this.details});

  ProceduresPerformed copyWith({int? count, Map<String, int>? details}) =>
      ProceduresPerformed(
        count: count ?? this.count,
        details: details ?? this.details,
      );

  factory ProceduresPerformed.fromJson(Map<String, dynamic> json) =>
      ProceduresPerformed(
        count: json["count"],
        details: Map<String, int>.from(json["details"]),
      );

  Map<String, dynamic> toJson() => {"count": count, "details": details};
}

class ResearchCompleted {
  int count;
  Map<String, int> details;

  ResearchCompleted({required this.count, required this.details});

  ResearchCompleted copyWith({int? count, Map<String, int>? details}) =>
      ResearchCompleted(
        count: count ?? this.count,
        details: details ?? this.details,
      );

  factory ResearchCompleted.fromJson(Map<String, dynamic> json) {
    var detailsData = json["details"];
    Map<String, int> parsedDetails = {};

    if (detailsData is Map) {
      parsedDetails = Map<String, int>.from(detailsData);
    } else if (detailsData is List) {
      // Handle empty list or convert list if needed
      parsedDetails = {};
    }

    return ResearchCompleted(count: json["count"] ?? 0, details: parsedDetails);
  }

  Map<String, dynamic> toJson() => {"count": count, "details": details};
}

class DetailsResearchCompleted {
  final int id;
  final String tanggalWaktuLog;
  final String tindakan;

  DetailsResearchCompleted({
    required this.id,
    required this.tanggalWaktuLog,
    required this.tindakan,
  });

  factory DetailsResearchCompleted.fromJson(Map<String, dynamic> json) =>
      DetailsResearchCompleted(
        id: json["id"],
        tanggalWaktuLog: json["tanggal_waktu_log"],
        tindakan: json["tindakan"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "tanggal_waktu_log": tanggalWaktuLog,
    "tindakan": tindakan,
  };
}

class ExamRequiredChart {
  List<int> data;
  List<String> labels;

  ExamRequiredChart({required this.data, required this.labels});

  ExamRequiredChart copyWith({List<int>? data, List<String>? labels}) =>
      ExamRequiredChart(data: data ?? this.data, labels: labels ?? this.labels);

  factory ExamRequiredChart.fromJson(Map<String, dynamic> json) =>
      ExamRequiredChart(
        data: List<int>.from(json["data"].map((x) => x)),
        labels: List<String>.from(json["labels"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x)),
    "labels": List<dynamic>.from(labels.map((x) => x)),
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
        labels: List<String>.from(json["labels"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x)),
    "labels": List<dynamic>.from(labels.map((x) => x)),
  };
}

class ResearchChart {
  List<int> data;
  List<String> labels;

  ResearchChart({required this.data, required this.labels});

  ResearchChart copyWith({List<int>? data, List<String>? labels}) =>
      ResearchChart(data: data ?? this.data, labels: labels ?? this.labels);

  factory ResearchChart.fromJson(Map<String, dynamic> json) => ResearchChart(
    data: List<int>.from(json["data"].map((x) => x)),
    labels: List<String>.from(json["labels"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x)),
    "labels": List<dynamic>.from(labels.map((x) => x)),
  };
}
