import 'dart:convert';

PracticalActivitiesLogResponseModel practicalActivitiesLogResponseModelFromJson(
  String str,
) => PracticalActivitiesLogResponseModel.fromJson(json.decode(str));

String practicalActivitiesLogResponseModelToJson(
  PracticalActivitiesLogResponseModel data,
) => json.encode(data.toJson());

class PracticalActivitiesLogResponseModel {
  final int status;
  final String statusMessage;
  final int dataCount;
  final Meta meta;
  final List<PracticalActivitiesLogData> data;

  PracticalActivitiesLogResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.meta,
    required this.data,
  });

  factory PracticalActivitiesLogResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => PracticalActivitiesLogResponseModel(
    status: json["status"] ?? 0,
    statusMessage: json["statusMessage"] ?? '',
    dataCount: json["dataCount"] ?? 0,
    meta: json["meta"] != null ? Meta.fromJson(json["meta"]) : Meta.empty(),
    data:
        (json["data"] as List? ?? [])
            .map((x) => PracticalActivitiesLogData.fromJson(x))
            .toList(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "meta": meta.toJson(),
    "data": data.map((x) => x.toJson()).toList(),
  };

  /// ✅ versi kosong
  factory PracticalActivitiesLogResponseModel.empty([String? message]) =>
      PracticalActivitiesLogResponseModel(
        status: 0,
        statusMessage: message ?? 'Empty',
        dataCount: 0,
        meta: Meta.empty(),
        data: const [],
      );
}

class PracticalActivitiesLogData {
  final int id;
  final String namaKegiatan;
  final String deskripsi;
  final DateTime tanggalWaktuLog;
  final String nilai;
  final String deskripsiNilai;
  final DateTime createdAt;
  final String medicalRecordNumber;
  final String patientName;
  final String selfReflection;
  final List<Rating> rating;
  final String lokasiPtaktikMhs;
  final String konsulenNama;
  final String statusName;
  final String tindakanNama;

  PracticalActivitiesLogData({
    required this.id,
    required this.namaKegiatan,
    required this.deskripsi,
    required this.tanggalWaktuLog,
    required this.nilai,
    required this.deskripsiNilai,
    required this.createdAt,
    required this.medicalRecordNumber,
    required this.patientName,
    required this.selfReflection,
    required this.rating,
    required this.lokasiPtaktikMhs,
    required this.konsulenNama,
    required this.statusName,
    required this.tindakanNama,
  });

  factory PracticalActivitiesLogData.fromJson(Map<String, dynamic> json) =>
      PracticalActivitiesLogData(
        id: json["id"] ?? 0,
        namaKegiatan: json["nama_kegiatan"] ?? '',
        deskripsi: json["deskripsi"] ?? '',
        tanggalWaktuLog:
            DateTime.tryParse(json["tanggal_waktu_log"] ?? '') ??
            DateTime.fromMillisecondsSinceEpoch(0),
        nilai: json["nilai"] ?? '',
        deskripsiNilai: json["deskripsi_nilai"] ?? '',
        createdAt:
            DateTime.tryParse(json["created_at"] ?? '') ??
            DateTime.fromMillisecondsSinceEpoch(0),
        medicalRecordNumber: json["medical_record_number"] ?? '',
        patientName: json["patient_name"] ?? '',
        selfReflection: json["self_reflection"] ?? '',
        rating:
            (json["rating"] as List? ?? [])
                .map((x) => Rating.fromJson(x))
                .toList(),
        lokasiPtaktikMhs: json["lokasi_ptaktik_mhs"] ?? '',
        konsulenNama: json["konsulen_nama"] ?? '',
        statusName: json["status_name"] ?? '',
        tindakanNama: json["tindakan_nama"] ?? '',
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama_kegiatan": namaKegiatan,
    "deskripsi": deskripsi,
    "tanggal_waktu_log": tanggalWaktuLog.toIso8601String(),
    "nilai": nilai,
    "deskripsi_nilai": deskripsiNilai,
    "created_at": createdAt.toIso8601String(),
    "medical_record_number": medicalRecordNumber,
    "patient_name": patientName,
    "self_reflection": selfReflection,
    "rating": rating.map((x) => x.toJson()).toList(),
    "lokasi_ptaktik_mhs": lokasiPtaktikMhs,
    "konsulen_nama": konsulenNama,
    "status_name": statusName,
    "tindakan_nama": tindakanNama,
  };

  /// ✅ versi kosong
  factory PracticalActivitiesLogData.empty() => PracticalActivitiesLogData(
    id: 0,
    namaKegiatan: '',
    deskripsi: '',
    tanggalWaktuLog: DateTime.fromMillisecondsSinceEpoch(0),
    nilai: '',
    deskripsiNilai: '',
    createdAt: DateTime.fromMillisecondsSinceEpoch(0),
    medicalRecordNumber: '',
    patientName: '',
    selfReflection: '',
    rating: const [],
    lokasiPtaktikMhs: '',
    konsulenNama: '',
    statusName: '',
    tindakanNama: '',
  );
}

class Rating {
  final int id;
  final String raterRoleName;
  final String raterName;
  final String rateName;
  final String rateType;

  Rating({
    required this.id,
    required this.raterRoleName,
    required this.raterName,
    required this.rateName,
    required this.rateType,
  });

  factory Rating.fromJson(Map<String, dynamic> json) => Rating(
    id: json["id"] ?? 0,
    raterRoleName: json["rater_role_name"] ?? '',
    raterName: json["rater_name"] ?? '',
    rateName: json["rate_name"] ?? '',
    rateType: json["rate_type"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "rater_role_name": raterRoleName,
    "rater_name": raterName,
    "rate_name": rateName,
    "rate_type": rateType,
  };

  /// ✅ versi kosong
  factory Rating.empty() => Rating(
    id: 0,
    raterRoleName: '',
    raterName: '',
    rateName: '',
    rateType: '',
  );
}

class Meta {
  final int currentPage;
  final int totalPages;
  final int perPage;
  final int totalCount;
  final String nextPageUrl;
  final dynamic prevPageUrl;
  final String firstPageUrl;
  final String lastPageUrl;
  final List<PageLink> pageLinks;

  Meta({
    required this.currentPage,
    required this.totalPages,
    required this.perPage,
    required this.totalCount,
    required this.nextPageUrl,
    required this.prevPageUrl,
    required this.firstPageUrl,
    required this.lastPageUrl,
    required this.pageLinks,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    currentPage: json["current_page"] ?? 0,
    totalPages: json["total_pages"] ?? 0,
    perPage: json["per_page"] ?? 0,
    totalCount: json["total_count"] ?? 0,
    nextPageUrl: json["next_page_url"]?.toString() ?? '',
    prevPageUrl: json["prev_page_url"]?.toString(),
    firstPageUrl: json["first_page_url"]?.toString() ?? '',
    lastPageUrl: json["last_page_url"]?.toString() ?? '',
    pageLinks:
        (json["page_links"] as List? ?? [])
            .map((x) => PageLink.fromJson(x))
            .toList(),
  );

  Map<String, dynamic> toJson() => {
    "current_page": currentPage,
    "total_pages": totalPages,
    "per_page": perPage,
    "total_count": totalCount,
    "next_page_url": nextPageUrl,
    "prev_page_url": prevPageUrl,
    "first_page_url": firstPageUrl,
    "last_page_url": lastPageUrl,
    "page_links": pageLinks.map((x) => x.toJson()).toList(),
  };

  /// ✅ versi kosong
  factory Meta.empty() => Meta(
    currentPage: 0,
    totalPages: 0,
    perPage: 0,
    totalCount: 0,
    nextPageUrl: '',
    prevPageUrl: null,
    firstPageUrl: '',
    lastPageUrl: '',
    pageLinks: const [],
  );
}

class PageLink {
  final int page;
  final String url;

  PageLink({required this.page, required this.url});

  factory PageLink.fromJson(Map<String, dynamic> json) =>
      PageLink(page: json["page"] ?? 0, url: json["url"] ?? '');

  Map<String, dynamic> toJson() => {"page": page, "url": url};

  /// ✅ versi kosong
  factory PageLink.empty() => PageLink(page: 0, url: '');
}
