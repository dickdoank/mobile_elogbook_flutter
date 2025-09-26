// To parse this JSON data, do
//
//     final researchDetailResponseModel = researchDetailResponseModelFromJson(jsonString);

import 'dart:convert';

ResearchDetailResponseModel researchDetailResponseModelFromJson(String str) =>
    ResearchDetailResponseModel.fromJson(
      json.decode(str) as Map<String, dynamic>,
    );

String researchDetailResponseModelToJson(ResearchDetailResponseModel data) =>
    json.encode(data.toJson());

class ResearchDetailResponseModel {
  final int status;
  final String statusMessage;
  final int dataCount;
  final ResearchDetailResponseData data;

  ResearchDetailResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.data,
  });

  factory ResearchDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      ResearchDetailResponseModel(
        status:
            (json["status"] is int)
                ? json["status"] as int
                : int.tryParse("${json["status"]}") ?? 0,
        statusMessage: json["statusMessage"]?.toString() ?? '',
        dataCount:
            (json["dataCount"] is int)
                ? json["dataCount"] as int
                : int.tryParse("${json["dataCount"]}") ?? 0,
        data:
            (json["data"] != null)
                ? ResearchDetailResponseData.fromJson(
                  json["data"] as Map<String, dynamic>,
                )
                : ResearchDetailResponseData.empty(),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data": data.toJson(),
  };

  factory ResearchDetailResponseModel.empty([String? message]) =>
      ResearchDetailResponseModel(
        status: 0,
        statusMessage: message ?? 'Empty',
        dataCount: 0,
        data: ResearchDetailResponseData.empty(),
      );
}

class ResearchDetailResponseData {
  final int id;
  final String nama;
  final String slug;
  final String? desc;
  final String? fileLink;
  final DateTime inisiateDate;
  final List<History> history;
  final String? agentOfChangeName;
  final String? konsulenNama;

  ResearchDetailResponseData({
    required this.id,
    required this.nama,
    required this.slug,
    this.desc,
    this.fileLink,
    required this.inisiateDate,
    required this.history,
    this.agentOfChangeName,
    this.konsulenNama,
  });

  factory ResearchDetailResponseData.fromJson(Map<String, dynamic> json) =>
      ResearchDetailResponseData(
        id:
            (json["id"] is int)
                ? json["id"] as int
                : int.tryParse("${json["id"]}") ?? 0,
        nama: json["nama"]?.toString() ?? '',
        slug: json["slug"]?.toString() ?? '',
        desc: json["desc"]?.toString() ?? '',
        fileLink: json["file_link"]?.toString() ?? '',
        inisiateDate:
            DateTime.tryParse(json["inisiate_date"]?.toString() ?? '') ??
            DateTime.fromMillisecondsSinceEpoch(0),
        history:
            (json["history"] as List<dynamic>? ?? [])
                .map((x) => History.fromJson(x as Map<String, dynamic>))
                .toList(),
        agentOfChangeName: json["agent_of_change_name"]?.toString() ?? '',
        konsulenNama: json["konsulen_nama"]?.toString() ?? '',
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "slug": slug,
    "desc": desc ?? '',
    "file_link": fileLink ?? '',
    "inisiate_date": inisiateDate.toIso8601String(),
    "history": history.map((x) => x.toJson()).toList(),
    "agent_of_change_name": agentOfChangeName ?? '',
    "konsulen_nama": konsulenNama ?? '',
  };

  factory ResearchDetailResponseData.empty() => ResearchDetailResponseData(
    id: 0,
    nama: '',
    slug: '',
    desc: '',
    fileLink: '',
    inisiateDate: DateTime.fromMillisecondsSinceEpoch(0),
    history: const [],
    agentOfChangeName: '',
    konsulenNama: '',
  );
}

class History {
  final int id;
  final String stateStatusId;
  final String? desc;
  final DateTime? tanggalWaktu;
  final String statusName;
  final String state;

  History({
    required this.id,
    required this.stateStatusId,
    this.desc,
    this.tanggalWaktu,
    required this.statusName,
    required this.state,
  });

  factory History.fromJson(Map<String, dynamic> json) => History(
    id:
        (json["id"] is int)
            ? json["id"] as int
            : int.tryParse("${json["id"]}") ?? 0,
    stateStatusId: json["state_status_id"]?.toString() ?? '',
    desc: json["desc"]?.toString() ?? '',
    tanggalWaktu:
        (json["tanggal_waktu"] != null &&
                json["tanggal_waktu"].toString().isNotEmpty)
            ? DateTime.tryParse(json["tanggal_waktu"].toString())
            : null,
    statusName: json["status_name"]?.toString() ?? '',
    state: json["state"]?.toString() ?? '',
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "state_status_id": stateStatusId,
    "desc": desc ?? '',
    "tanggal_waktu": tanggalWaktu?.toIso8601String(),
    "status_name": statusName,
    "state": state,
  };

  factory History.empty() => History(
    id: 0,
    stateStatusId: '',
    desc: '',
    tanggalWaktu: null,
    statusName: '',
    state: '',
  );
}
