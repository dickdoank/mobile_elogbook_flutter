// lib/features/ppds/research/model/research_detail_response_model.dart

import 'dart:convert';

ResearchDetailResponseModel detailResearchResponseModelFromJson(String str) =>
    ResearchDetailResponseModel.fromJson(json.decode(str));

String detailResearchResponseModelToJson(ResearchDetailResponseModel data) =>
    json.encode(data.toJson());

class ResearchDetailResponseModel {
  final int status;
  final String statusMessage;
  final int dataCount;
  final ResearchDetailData data;

  ResearchDetailResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.data,
  });

  factory ResearchDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      ResearchDetailResponseModel(
        status: json["status"] ?? 0,
        statusMessage: json["statusMessage"] ?? '',
        dataCount: json["dataCount"] ?? 0,
        data:
            (json["data"] != null)
                ? ResearchDetailData.fromJson(json["data"])
                : ResearchDetailData.empty(),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data": data.toJson(),
  };

  /// ✅ versi kosong
  factory ResearchDetailResponseModel.empty([String? message]) =>
      ResearchDetailResponseModel(
        status: 0,
        statusMessage: message ?? 'Empty',
        dataCount: 0,
        data: ResearchDetailData.empty(),
      );
}

class ResearchDetailData {
  final int id;
  final String nama;
  final String slug;
  final dynamic desc;
  final dynamic fileLink;
  final DateTime inisiateDate;
  final List<History> history;
  final String agentOfChangeName;
  final String konsulenNama;

  ResearchDetailData({
    required this.id,
    required this.nama,
    required this.slug,
    required this.desc,
    required this.fileLink,
    required this.inisiateDate,
    required this.history,
    required this.agentOfChangeName,
    required this.konsulenNama,
  });

  factory ResearchDetailData.fromJson(Map<String, dynamic> json) =>
      ResearchDetailData(
        id: json["id"] ?? 0,
        nama: json["nama"] ?? '',
        slug: json["slug"] ?? '',
        desc: json["desc"],
        fileLink: json["file_link"],
        inisiateDate:
            DateTime.tryParse(json["inisiate_date"] ?? '') ??
            DateTime.fromMillisecondsSinceEpoch(0),
        history:
            (json["history"] as List<dynamic>? ?? [])
                .map((x) => History.fromJson(x))
                .toList(),
        agentOfChangeName: json["agent_of_change_name"] ?? '',
        konsulenNama: json["konsulen_nama"] ?? '',
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "slug": slug,
    "desc": desc,
    "file_link": fileLink,
    "inisiate_date": inisiateDate.toIso8601String(),
    "history": history.map((x) => x.toJson()).toList(),
    "agent_of_change_name": agentOfChangeName,
    "konsulen_nama": konsulenNama,
  };

  /// ✅ versi kosong
  factory ResearchDetailData.empty() => ResearchDetailData(
    id: 0,
    nama: '',
    slug: '',
    desc: null,
    fileLink: null,
    inisiateDate: DateTime.fromMillisecondsSinceEpoch(0),
    history: const [],
    agentOfChangeName: '',
    konsulenNama: '',
  );
}

class History {
  final int id;
  final String stateStatusId;
  final dynamic desc;
  final DateTime? tanggalWaktu;
  final String statusName;
  final String state;

  History({
    required this.id,
    required this.stateStatusId,
    required this.desc,
    required this.tanggalWaktu,
    required this.statusName,
    required this.state,
  });

  factory History.fromJson(Map<String, dynamic> json) => History(
    id: json["id"] ?? 0,
    stateStatusId: json["state_status_id"]?.toString() ?? '',
    desc: json["desc"],
    tanggalWaktu:
        (json["tanggal_waktu"] != null &&
                json["tanggal_waktu"].toString().isNotEmpty)
            ? DateTime.tryParse(json["tanggal_waktu"].toString())
            : null,
    statusName: json["status_name"] ?? '',
    state: json["state"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "state_status_id": stateStatusId,
    "desc": desc,
    "tanggal_waktu": tanggalWaktu?.toIso8601String(),
    "status_name": statusName,
    "state": state,
  };

  /// ✅ versi kosong
  factory History.empty() => History(
    id: 0,
    stateStatusId: '',
    desc: null,
    tanggalWaktu: null,
    statusName: '',
    state: '',
  );
}
