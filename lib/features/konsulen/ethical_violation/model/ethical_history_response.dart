class EthicalHistoryResponseModel {
  int? status;
  String? statusMessage;
  int? dataCount;
  Meta? meta;
  List<EthicalHistoryItem> data;

  EthicalHistoryResponseModel({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.meta,
    required this.data,
  });

  factory EthicalHistoryResponseModel.fromJson(Map<String, dynamic> json) {
    return EthicalHistoryResponseModel(
      status: json["status"],
      statusMessage: json["statusMessage"],
      dataCount: json["dataCount"],
      meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
      data:
          (json["data"] as List<dynamic>?)
              ?.map((x) => EthicalHistoryItem.fromJson(x))
              .toList() ??
          [],
    );
  }
}

class EthicalHistoryItem {
  int? id;
  String? recordDate;
  String? feedback;
  String? notes;
  Mahasiswa? mahasiswa;

  EthicalHistoryItem({
    this.id,
    this.recordDate,
    this.feedback,
    this.notes,
    this.mahasiswa,
  });

  factory EthicalHistoryItem.fromJson(Map<String, dynamic> json) {
    return EthicalHistoryItem(
      id: json["id"],
      recordDate: json["record_date"],
      feedback: json["feedback"],
      notes: json["notes"],
      mahasiswa:
          json["mahasiswa"] == null
              ? null
              : Mahasiswa.fromJson(json["mahasiswa"]),
    );
  }
}

class Mahasiswa {
  int? id;
  String? nama;
  String? nim;
  String? tahunAngkatan;
  String? avatar;

  Mahasiswa({this.id, this.nama, this.nim, this.tahunAngkatan, this.avatar});

  factory Mahasiswa.fromJson(Map<String, dynamic> json) {
    return Mahasiswa(
      id: json["id"],
      nama: json["nama"],
      nim: json["nim"],
      tahunAngkatan: json["tahun_angkatan"],
      avatar: json["avatar"],
    );
  }
}

class Meta {
  int? currentPage;
  int? totalPages;
  String? nextPageUrl;

  Meta({this.currentPage, this.totalPages, this.nextPageUrl});

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      currentPage: json["current_page"],
      totalPages: json["total_pages"],
      nextPageUrl: json["next_page_url"],
    );
  }
}
