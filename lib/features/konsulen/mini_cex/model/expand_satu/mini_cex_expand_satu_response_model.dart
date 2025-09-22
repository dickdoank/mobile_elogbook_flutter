// To parse this JSON data, do
//
//     final miniCexExpandSatuResponseModel = miniCexExpandSatuResponseModelFromJson(jsonString);

import 'dart:convert';

MiniCexExpandSatuResponseModel miniCexExpandSatuResponseModelFromJson(
  String str,
) => MiniCexExpandSatuResponseModel.fromJson(json.decode(str));

String miniCexExpandSatuResponseModelToJson(
  MiniCexExpandSatuResponseModel data,
) => json.encode(data.toJson());

class MiniCexExpandSatuResponseModel {
  int? status;
  String? statusMessage;
  int? dataCount;
  Meta? meta;
  List<ExpandSatuData>? data;

  MiniCexExpandSatuResponseModel({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.meta,
    this.data,
  });

  factory MiniCexExpandSatuResponseModel.fromJson(Map<String, dynamic> json) =>
      MiniCexExpandSatuResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
        data:
            json["data"] == null
                ? []
                : List<ExpandSatuData>.from(
                  json["data"]!.map((x) => ExpandSatuData.fromJson(x)),
                ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "meta": meta?.toJson(),
    "data":
        data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class ExpandSatuData {
  int? id;
  String? userId;
  String? universitasId;
  String? nama;
  String? nik;
  String? nim;
  String? tempatLahir;
  String? jenisKelamin;
  DateTime? tanggalLahir;
  String? noTelp;
  String? tahunAngkatan;
  String? avatar;
  String? jurusan;
  dynamic provinceId;
  dynamic cityId;
  dynamic districtId;
  dynamic villageId;
  dynamic postalCode;
  dynamic alamat;
  dynamic statusAkademis;
  dynamic universitas;
  dynamic konsulen;
  dynamic province;
  dynamic city;
  dynamic district;
  dynamic village;
  List<dynamic>? levelOfComplexityUjian;
  List<PenilaianEtika>? penilaianEtika;
  List<UjianData>? ujian;

  ExpandSatuData({
    this.id,
    this.userId,
    this.universitasId,
    this.nama,
    this.nik,
    this.nim,
    this.tempatLahir,
    this.jenisKelamin,
    this.tanggalLahir,
    this.noTelp,
    this.tahunAngkatan,
    this.avatar,
    this.jurusan,
    this.provinceId,
    this.cityId,
    this.districtId,
    this.villageId,
    this.postalCode,
    this.alamat,
    this.statusAkademis,
    this.universitas,
    this.konsulen,
    this.province,
    this.city,
    this.district,
    this.village,
    this.levelOfComplexityUjian,
    this.penilaianEtika,
    this.ujian,
  });

  factory ExpandSatuData.fromJson(Map<String, dynamic> json) => ExpandSatuData(
    id: json["id"],
    userId: json["user_id"],
    universitasId: json["universitas_id"],
    nama: json["nama"],
    nik: json["nik"],
    nim: json["nim"],
    tempatLahir: json["tempat_lahir"],
    jenisKelamin: json["jenis_kelamin"],
    tanggalLahir:
        json["tanggal_lahir"] == null
            ? null
            : DateTime.parse(json["tanggal_lahir"]),
    noTelp: json["no_telp"],
    tahunAngkatan: json["tahun_angkatan"],
    avatar: json["avatar"],
    jurusan: json["jurusan"],
    provinceId: json["province_id"],
    cityId: json["city_id"],
    districtId: json["district_id"],
    villageId: json["village_id"],
    postalCode: json["postal_code"],
    alamat: json["alamat"],
    statusAkademis: json["status_akademis"],
    universitas: json["universitas"],
    konsulen: json["konsulen"],
    province: json["province"],
    city: json["city"],
    district: json["district"],
    village: json["village"],
    levelOfComplexityUjian:
        json["level_of_complexity_ujian"] == null
            ? []
            : List<dynamic>.from(
              json["level_of_complexity_ujian"]!.map((x) => x),
            ),
    penilaianEtika:
        json["penilaian_etika"] == null
            ? []
            : List<PenilaianEtika>.from(
              json["penilaian_etika"]!.map((x) => PenilaianEtika.fromJson(x)),
            ),
    ujian:
        json["ujian"] == null
            ? []
            : List<UjianData>.from(
              json["ujian"]!.map((x) => UjianData.fromJson(x)),
            ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "universitas_id": universitasId,
    "nama": nama,
    "nik": nik,
    "nim": nim,
    "tempat_lahir": tempatLahir,
    "jenis_kelamin": jenisKelamin,
    "tanggal_lahir":
        "${tanggalLahir!.year.toString().padLeft(4, '0')}-${tanggalLahir!.month.toString().padLeft(2, '0')}-${tanggalLahir!.day.toString().padLeft(2, '0')}",
    "no_telp": noTelp,
    "tahun_angkatan": tahunAngkatan,
    "avatar": avatar,
    "jurusan": jurusan,
    "province_id": provinceId,
    "city_id": cityId,
    "district_id": districtId,
    "village_id": villageId,
    "postal_code": postalCode,
    "alamat": alamat,
    "status_akademis": statusAkademis,
    "universitas": universitas,
    "konsulen": konsulen,
    "province": province,
    "city": city,
    "district": district,
    "village": village,
    "level_of_complexity_ujian":
        levelOfComplexityUjian == null
            ? []
            : List<dynamic>.from(levelOfComplexityUjian!.map((x) => x)),
    "penilaian_etika":
        penilaianEtika == null
            ? []
            : List<dynamic>.from(penilaianEtika!.map((x) => x.toJson())),
    "ujian":
        ujian == null ? [] : List<dynamic>.from(ujian!.map((x) => x.toJson())),
  };
}

class PenilaianEtika {
  int? id;
  String? pelatihanMahasiswaId;
  String? mahasiswaId;
  String? konsulenId;
  DateTime? recordDate;
  String? feedback;
  String? notes;

  PenilaianEtika({
    this.id,
    this.pelatihanMahasiswaId,
    this.mahasiswaId,
    this.konsulenId,
    this.recordDate,
    this.feedback,
    this.notes,
  });

  factory PenilaianEtika.fromJson(Map<String, dynamic> json) => PenilaianEtika(
    id: json["id"],
    pelatihanMahasiswaId: json["pelatihan_mahasiswa_id"],
    mahasiswaId: json["mahasiswa_id"],
    konsulenId: json["konsulen_id"],
    recordDate:
        json["record_date"] == null
            ? null
            : DateTime.parse(json["record_date"]),
    feedback: json["feedback"],
    notes: json["notes"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "pelatihan_mahasiswa_id": pelatihanMahasiswaId,
    "mahasiswa_id": mahasiswaId,
    "konsulen_id": konsulenId,
    "record_date":
        "${recordDate!.year.toString().padLeft(4, '0')}-${recordDate!.month.toString().padLeft(2, '0')}-${recordDate!.day.toString().padLeft(2, '0')}",
    "feedback": feedback,
    "notes": notes,
  };
}

class UjianData {
  int? id;
  String? pelatihanMahasiswaId;
  String? mahasiswaId;
  String? konsulenId;
  String? statusId;
  String? pasienId;
  String? divisiUjianId;
  String? departementId;
  String? focusUjianId;
  String? namaUjian;
  DateTime? tanggalWaktuDiajukan;
  DateTime? estimateTanggalWaktuDilakukan;
  DateTime? tanggalWaktuDisetujui;
  dynamic tanggalWaktuDilakukan;
  dynamic tanggalWaktuSelesai;
  String? desc;
  String? slug;
  Status? status;
  String? namaKonsulen;

  UjianData({
    this.id,
    this.pelatihanMahasiswaId,
    this.mahasiswaId,
    this.konsulenId,
    this.statusId,
    this.pasienId,
    this.divisiUjianId,
    this.departementId,
    this.focusUjianId,
    this.namaUjian,
    this.tanggalWaktuDiajukan,
    this.estimateTanggalWaktuDilakukan,
    this.tanggalWaktuDisetujui,
    this.tanggalWaktuDilakukan,
    this.tanggalWaktuSelesai,
    this.desc,
    this.slug,
    this.status,
    this.namaKonsulen,
  });

  factory UjianData.fromJson(Map<String, dynamic> json) => UjianData(
    id: json["id"],
    pelatihanMahasiswaId: json["pelatihan_mahasiswa_id"],
    mahasiswaId: json["mahasiswa_id"],
    konsulenId: json["konsulen_id"],
    statusId: json["status_id"],
    pasienId: json["pasien_id"],
    divisiUjianId: json["divisi_ujian_id"],
    departementId: json["departement_id"],
    focusUjianId: json["focus_ujian_id"],
    namaUjian: json["nama_ujian"],
    tanggalWaktuDiajukan:
        json["tanggal_waktu_diajukan"] == null
            ? null
            : DateTime.parse(json["tanggal_waktu_diajukan"]),
    estimateTanggalWaktuDilakukan:
        json["estimate_tanggal_waktu_dilakukan"] == null
            ? null
            : DateTime.parse(json["estimate_tanggal_waktu_dilakukan"]),
    tanggalWaktuDisetujui:
        json["tanggal_waktu_disetujui"] == null
            ? null
            : DateTime.parse(json["tanggal_waktu_disetujui"]),
    tanggalWaktuDilakukan: json["tanggal_waktu_dilakukan"],
    tanggalWaktuSelesai: json["tanggal_waktu_selesai"],
    desc: json["desc"],
    slug: json["slug"],
    status: json["status"] == null ? null : Status.fromJson(json["status"]),
    namaKonsulen: json["nama_konsulen"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "pelatihan_mahasiswa_id": pelatihanMahasiswaId,
    "mahasiswa_id": mahasiswaId,
    "konsulen_id": konsulenId,
    "status_id": statusId,
    "pasien_id": pasienId,
    "divisi_ujian_id": divisiUjianId,
    "departement_id": departementId,
    "focus_ujian_id": focusUjianId,
    "nama_ujian": namaUjian,
    "tanggal_waktu_diajukan": tanggalWaktuDiajukan?.toIso8601String(),
    "estimate_tanggal_waktu_dilakukan":
        estimateTanggalWaktuDilakukan?.toIso8601String(),
    "tanggal_waktu_disetujui": tanggalWaktuDisetujui?.toIso8601String(),
    "tanggal_waktu_dilakukan": tanggalWaktuDilakukan,
    "tanggal_waktu_selesai": tanggalWaktuSelesai,
    "desc": desc,
    "slug": slug,
    "status": status?.toJson(),
    "nama_konsulen": namaKonsulen,
  };
}

class Status {
  int? id;
  String? type;
  String? category;
  String? name;
  String? desc;

  Status({this.id, this.type, this.category, this.name, this.desc});

  factory Status.fromJson(Map<String, dynamic> json) => Status(
    id: json["id"],
    type: json["type"],
    category: json["category"],
    name: json["name"],
    desc: json["desc"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "category": category,
    "name": name,
    "desc": desc,
  };
}

class Meta {
  int? currentPage;
  int? totalPages;
  int? perPage;
  int? totalCount;
  dynamic nextPageUrl;
  dynamic prevPageUrl;
  String? firstPageUrl;
  String? lastPageUrl;
  List<PageLink>? pageLinks;

  Meta({
    this.currentPage,
    this.totalPages,
    this.perPage,
    this.totalCount,
    this.nextPageUrl,
    this.prevPageUrl,
    this.firstPageUrl,
    this.lastPageUrl,
    this.pageLinks,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    currentPage: json["current_page"],
    totalPages: json["total_pages"],
    perPage: json["per_page"],
    totalCount: json["total_count"],
    nextPageUrl: json["next_page_url"],
    prevPageUrl: json["prev_page_url"],
    firstPageUrl: json["first_page_url"],
    lastPageUrl: json["last_page_url"],
    pageLinks:
        json["page_links"] == null
            ? []
            : List<PageLink>.from(
              json["page_links"]!.map((x) => PageLink.fromJson(x)),
            ),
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
    "page_links":
        pageLinks == null
            ? []
            : List<dynamic>.from(pageLinks!.map((x) => x.toJson())),
  };
}

class PageLink {
  int? page;
  String? url;

  PageLink({this.page, this.url});

  factory PageLink.fromJson(Map<String, dynamic> json) =>
      PageLink(page: json["page"], url: json["url"]);

  Map<String, dynamic> toJson() => {"page": page, "url": url};
}

// class MiniCexExpandSatuResponseModel {
//   final int status;
//   final String statusMessage;
//   final int dataCount;
//   final List<ExpandSatuData> data;

//   MiniCexExpandSatuResponseModel({
//     required this.status,
//     required this.statusMessage,
//     required this.dataCount,
//     required this.data,
//   });

//   factory MiniCexExpandSatuResponseModel.fromJson(Map<String, dynamic> json) {
//     return MiniCexExpandSatuResponseModel(
//       status: json['status'] ?? 0,
//       statusMessage: json['statusMessage'] ?? '',
//       dataCount: json['dataCount'] ?? 0,
//       data:
//           json['data'] != null
//               ? List<ExpandSatuData>.from(
//                 json['data'].map((x) => ExpandSatuData.fromJson(x)),
//               )
//               : [],
//     );
//   }
// }

// class ExpandSatuData {
//   final String id;
//   final String nama;
//   final List<UjianData> ujian;

//   ExpandSatuData({required this.id, required this.nama, required this.ujian});

//   factory ExpandSatuData.fromJson(Map<String, dynamic> json) {
//     return ExpandSatuData(
//       id: json['id'].toString(),
//       nama: json['nama'] ?? '',
//       ujian:
//           json['ujian'] != null
//               ? List<UjianData>.from(
//                 json['ujian'].map((x) => UjianData.fromJson(x)),
//               )
//               : [],
//     );
//   }
// }

// class UjianData {
//   final String id;
//   final String namaUjian;
//   final String desc;
//   final String statusName;

//   UjianData({
//     required this.id,
//     required this.namaUjian,
//     required this.desc,
//     required this.statusName,
//   });

//   factory UjianData.fromJson(Map<String, dynamic> json) {
//     return UjianData(
//       id: json['id'].toString(),
//       namaUjian: json['nama_ujian'] ?? '',
//       desc: json['desc'] ?? '',
//       statusName: json['status']?['name'] ?? '',
//     );
//   }
// }
