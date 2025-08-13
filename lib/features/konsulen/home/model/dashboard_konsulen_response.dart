import 'dart:convert';

DashboardKonsulenResponse dashboardKonsulenResponseFromJson(String str) =>
    DashboardKonsulenResponse.fromJson(json.decode(str));

String dashboardKonsulenResponseToJson(DashboardKonsulenResponse data) =>
    json.encode(data.toJson());

///Request
class DashboardKonsulenResponse {
  Data data;
  int dataCount;
  int status;
  String statusMessage;

  DashboardKonsulenResponse({
    required this.data,
    required this.dataCount,
    required this.status,
    required this.statusMessage,
  });

  DashboardKonsulenResponse copyWith({
    Data? data,
    int? dataCount,
    int? status,
    String? statusMessage,
  }) => DashboardKonsulenResponse(
    data: data ?? this.data,
    dataCount: dataCount ?? this.dataCount,
    status: status ?? this.status,
    statusMessage: statusMessage ?? this.statusMessage,
  );

  factory DashboardKonsulenResponse.fromJson(Map<String, dynamic> json) =>
      DashboardKonsulenResponse(
        data: Data.fromJson(json["data"]),
        dataCount: json["dataCount"],
        status: json["status"],
        statusMessage: json["statusMessage"],
      );

  Map<String, dynamic> toJson() => {
    "data": data.toJson(),
    "dataCount": dataCount,
    "status": status,
    "statusMessage": statusMessage,
  };
}

class Data {
  CardCountGroub cardCountGroub;
  ExamRequiredChart examRequiredChart;
  ProcedureLogChart procedureLogChart;
  ResearchChart researchChart;

  Data({
    required this.cardCountGroub,
    required this.examRequiredChart,
    required this.procedureLogChart,
    required this.researchChart,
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
    cardCountGroub: CardCountGroub.fromJson(json["cardCountGroub"]),
    examRequiredChart: ExamRequiredChart.fromJson(json["examRequiredChart"]),
    procedureLogChart: ProcedureLogChart.fromJson(json["procedureLogChart"]),
    researchChart: ResearchChart.fromJson(json["researchChart"]),
  );

  Map<String, dynamic> toJson() => {
    "cardCountGroub": cardCountGroub.toJson(),
    "examRequiredChart": examRequiredChart.toJson(),
    "procedureLogChart": procedureLogChart.toJson(),
    "researchChart": researchChart.toJson(),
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
  List<String> details;

  CompetencyReached({required this.count, required this.details});

  CompetencyReached copyWith({int? count, List<String>? details}) =>
      CompetencyReached(
        count: count ?? this.count,
        details: details ?? this.details,
      );

  factory CompetencyReached.fromJson(Map<String, dynamic> json) =>
      CompetencyReached(
        count: json["count"],
        details: List<String>.from(json["details"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
    "count": count,
    "details": List<dynamic>.from(details.map((x) => x)),
  };
}

class EpaAssessed {
  int count;
  List<String> details;

  EpaAssessed({required this.count, required this.details});

  EpaAssessed copyWith({int? count, List<String>? details}) =>
      EpaAssessed(count: count ?? this.count, details: details ?? this.details);

  factory EpaAssessed.fromJson(Map<String, dynamic> json) => EpaAssessed(
    count: json["count"],
    details: List<String>.from(json["details"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "count": count,
    "details": List<dynamic>.from(details.map((x) => x)),
  };
}

class ProceduresPerformed {
  int count;
  List<String> details;

  ProceduresPerformed({required this.count, required this.details});

  ProceduresPerformed copyWith({int? count, List<String>? details}) =>
      ProceduresPerformed(
        count: count ?? this.count,
        details: details ?? this.details,
      );

  factory ProceduresPerformed.fromJson(Map<String, dynamic> json) =>
      ProceduresPerformed(
        count: json["count"],
        details: List<String>.from(json["details"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
    "count": count,
    "details": List<dynamic>.from(details.map((x) => x)),
  };
}

class ResearchCompleted {
  int count;
  List<String> details;

  ResearchCompleted({required this.count, required this.details});

  ResearchCompleted copyWith({int? count, List<String>? details}) =>
      ResearchCompleted(
        count: count ?? this.count,
        details: details ?? this.details,
      );

  factory ResearchCompleted.fromJson(Map<String, dynamic> json) =>
      ResearchCompleted(
        count: json["count"],
        details: List<String>.from(json["details"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
    "count": count,
    "details": List<dynamic>.from(details.map((x) => x)),
  };
}

class ExamRequiredChart {
  List<String> data;
  List<String> labels;

  ExamRequiredChart({required this.data, required this.labels});

  ExamRequiredChart copyWith({List<String>? data, List<String>? labels}) =>
      ExamRequiredChart(data: data ?? this.data, labels: labels ?? this.labels);

  factory ExamRequiredChart.fromJson(Map<String, dynamic> json) =>
      ExamRequiredChart(
        data: List<String>.from(json["data"].map((x) => x)),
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
