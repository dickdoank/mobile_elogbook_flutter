// To parse this JSON data, do
//
//     final dashboardCardKonsulenDetailResponse = dashboardCardKonsulenDetailResponseFromJson(jsonString);

import 'dart:convert';

DashboardCardKonsulenDetailResponse dashboardCardKonsulenDetailResponseFromJson(String str) => DashboardCardKonsulenDetailResponse.fromJson(json.decode(str));

String dashboardCardKonsulenDetailResponseToJson(DashboardCardKonsulenDetailResponse data) => json.encode(data.toJson());

class DashboardCardKonsulenDetailResponse {
  int? status;
  String? statusMessage;
  int? dataCount;
  DashboardCardKonsulenDetailData? data;

  DashboardCardKonsulenDetailResponse({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.data,
  });

  factory DashboardCardKonsulenDetailResponse.fromJson(Map<String, dynamic> json) => DashboardCardKonsulenDetailResponse(
    status: json["status"],
    statusMessage: json["statusMessage"],
    dataCount: json["dataCount"],
    data:
    json["data"] == null
        ? DashboardCardKonsulenDetailData.empty()
        : DashboardCardKonsulenDetailData.fromJson(json["data"]),
  );
  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data": data?.toJson(),
  };

  /// fallback ketika API kosong/error
  factory DashboardCardKonsulenDetailResponse.empty([String? msg]) =>
      DashboardCardKonsulenDetailResponse(
        status: 0,
        statusMessage: msg ?? "Empty",
        dataCount: 0,
        data: DashboardCardKonsulenDetailData.empty(),
      );
}

class DashboardCardKonsulenDetailData {
  List<String>? labels;
  List<Dataset>? datasets;
  List<History>? history;

  DashboardCardKonsulenDetailData({
    this.labels,
    this.datasets,
    this.history,
  });

  factory DashboardCardKonsulenDetailData.fromJson(Map<String, dynamic> json) => DashboardCardKonsulenDetailData(
    labels: json["labels"] == null ? [] : List<String>.from(json["labels"]!.map((x) => x)),
    datasets: json["datasets"] == null ? [] : List<Dataset>.from(json["datasets"]!.map((x) => Dataset.fromJson(x))),
    history: json["history"] == null ? [] : List<History>.from(json["history"]!.map((x) => History.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "labels": labels == null ? [] : List<dynamic>.from(labels!.map((x) => x)),
    "datasets": datasets == null ? [] : List<dynamic>.from(datasets!.map((x) => x.toJson())),
    "history": history == null ? [] : List<dynamic>.from(history!.map((x) => x.toJson())),
  };
  factory DashboardCardKonsulenDetailData.empty() =>
      DashboardCardKonsulenDetailData(labels: [], datasets: []);
}

class Dataset {
  String? label;
  List<double>? yAxis;

  Dataset({
    this.label,
    this.yAxis,
  });

  factory Dataset.fromJson(Map<String, dynamic> json) => Dataset(
    label: json["label"],
    yAxis: json["yAxis"] == null ? [] : List<double>.from(json["yAxis"]!.map((x) => x?.toDouble())),
  );

  Map<String, dynamic> toJson() => {
    "label": label,
    "yAxis": yAxis == null ? [] : List<dynamic>.from(yAxis!.map((x) => x)),
  };
}

class History {
  int? id;
  MahasiswaNama? mahasiswaNama;
  KonsulenNama? konsulenNama;
  DateTime? inisiateDate;
  Title? title;

  History({
    this.id,
    this.mahasiswaNama,
    this.konsulenNama,
    this.inisiateDate,
    this.title,
  });

  factory History.fromJson(Map<String, dynamic> json) => History(
    id: json["id"],
    mahasiswaNama: mahasiswaNamaValues.map[json["mahasiswa_nama"]]!,
    konsulenNama: konsulenNamaValues.map[json["konsulen_nama"]]!,
    inisiateDate: json["inisiate_date"] == null ? null : DateTime.parse(json["inisiate_date"]),
    title: titleValues.map[json["title"]]!,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "mahasiswa_nama": mahasiswaNamaValues.reverse[mahasiswaNama],
    "konsulen_nama": konsulenNamaValues.reverse[konsulenNama],
    "inisiate_date": inisiateDate?.toIso8601String(),
    "title": titleValues.reverse[title],
  };
}

enum KonsulenNama {
  ANDI_NUGRAHA_S_PT_U
}

final konsulenNamaValues = EnumValues({
  "Andi Nugraha S.PT. U": KonsulenNama.ANDI_NUGRAHA_S_PT_U
});

enum MahasiswaNama {
  LINTANG_WIBOWO,
  R_A_PUTI_DONGORAN_B
}

final mahasiswaNamaValues = EnumValues({
  "Lintang Wibowo": MahasiswaNama.LINTANG_WIBOWO,
  "R.A. Puti Dongoran b": MahasiswaNama.R_A_PUTI_DONGORAN_B
});

enum Title {
  BIOPSY_PROSTAT
}

final titleValues = EnumValues({
  "Biopsy Prostat": Title.BIOPSY_PROSTAT
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
