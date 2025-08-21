// To parse this JSON data, do
//
//     final researchListResponseModel = researchListResponseModelFromJson(jsonString);

import 'dart:convert';

ResearchListResponseModel researchListResponseModelFromJson(String str) =>
    ResearchListResponseModel.fromJson(json.decode(str));

String researchListResponseModelToJson(ResearchListResponseModel data) =>
    json.encode(data.toJson());

class ResearchListResponseModel {
  int status;
  String statusMessage;
  int dataCount;
  Meta meta;
  List<ResearchListData> data;

  ResearchListResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.meta,
    required this.data,
  });

  factory ResearchListResponseModel.fromJson(Map<String, dynamic> json) =>
      ResearchListResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        meta: Meta.fromJson(json["meta"]),
        data: List<ResearchListData>.from(
          json["data"].map((x) => ResearchListData.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "meta": meta.toJson(),
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class ResearchListData {
  int id;
  String mahasiswaId;
  String konsulenId;
  String nama;
  String slug;
  dynamic desc;
  String? fileLink;
  DateTime inisiateDate;
  History latestStageHistory;
  Mahasiswa mahasiswa;
  Konsulen konsulen;
  List<History> history;

  ResearchListData({
    required this.id,
    required this.mahasiswaId,
    required this.konsulenId,
    required this.nama,
    required this.slug,
    required this.desc,
    required this.fileLink,
    required this.inisiateDate,
    required this.latestStageHistory,
    required this.mahasiswa,
    required this.konsulen,
    required this.history,
  });

  factory ResearchListData.fromJson(Map<String, dynamic> json) =>
      ResearchListData(
        id: json["id"],
        mahasiswaId: json["mahasiswa_id"],
        konsulenId: json["konsulen_id"],
        nama: json["nama"],
        slug: json["slug"],
        desc: json["desc"],
        fileLink: json["file_link"],
        inisiateDate: DateTime.parse(json["inisiate_date"]),
        latestStageHistory: History.fromJson(json["latest_stage_history"]),
        mahasiswa: Mahasiswa.fromJson(json["mahasiswa"]),
        konsulen: Konsulen.fromJson(json["konsulen"]),
        history: List<History>.from(
          json["history"].map((x) => History.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "mahasiswa_id": mahasiswaId,
    "konsulen_id": konsulenId,
    "nama": nama,
    "slug": slug,
    "desc": desc,
    "file_link": fileLink,
    "inisiate_date": inisiateDate.toIso8601String(),
    "latest_stage_history": latestStageHistory.toJson(),
    "mahasiswa": mahasiswa.toJson(),
    "konsulen": konsulen.toJson(),
    "history": List<dynamic>.from(history.map((x) => x.toJson())),
  };
}

class History {
  int id;
  String researchId;
  String statusId;
  String stateStatusId;
  String? desc;
  DateTime? tanggalWaktu;
  Statstatus status;
  Statstatus stateStatus;

  History({
    required this.id,
    required this.researchId,
    required this.statusId,
    required this.stateStatusId,
    required this.desc,
    required this.tanggalWaktu,
    required this.status,
    required this.stateStatus,
  });

  factory History.fromJson(Map<String, dynamic> json) => History(
    id: json["id"],
    researchId: json["research_id"],
    statusId: json["status_id"],
    stateStatusId: json["state_status_id"],
    desc: json["desc"],
    tanggalWaktu:
        json["tanggal_waktu"] == null
            ? null
            : DateTime.parse(json["tanggal_waktu"]),
    status: Statstatus.fromJson(json["status"]),
    stateStatus: Statstatus.fromJson(json["state_status"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "research_id": researchId,
    "status_id": statusId,
    "state_status_id": stateStatusId,
    "desc": desc,
    "tanggal_waktu": tanggalWaktu?.toIso8601String(),
    "status": status.toJson(),
    "state_status": stateStatus.toJson(),
  };
}

class Statstatus {
  int id;
  Type type;
  Category category;
  Name name;
  Desc desc;

  Statstatus({
    required this.id,
    required this.type,
    required this.category,
    required this.name,
    required this.desc,
  });

  factory Statstatus.fromJson(Map<String, dynamic> json) => Statstatus(
    id: json["id"],
    type: typeValues.map[json["type"]]!,
    category: categoryValues.map[json["category"]]!,
    name: nameValues.map[json["name"]]!,
    desc: descValues.map[json["desc"]]!,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": typeValues.reverse[type],
    "category": categoryValues.reverse[category],
    "name": nameValues.reverse[name],
    "desc": descValues.reverse[desc],
  };
}

enum Category { RESEARCH_STATE_STATUS, RESEARCH_STATUS }

final categoryValues = EnumValues({
  "Research State Status": Category.RESEARCH_STATE_STATUS,
  "Research Status": Category.RESEARCH_STATUS,
});

enum Desc {
  ACCEPTED_FOR_GREEN_CHECK_UI,
  CONCEPTUALIZATION_PROTOCOL,
  DATA_COLLECTION,
  FINALIZATION_REVIEW,
  INISIATED_FOR_UNCHECK_UI,
  MANUSCRIPT_WRITING,
  PROSESSED_FOR_ORANGE_CHECK_UI,
}

final descValues = EnumValues({
  "Accepted For Green Check UI": Desc.ACCEPTED_FOR_GREEN_CHECK_UI,
  "Conceptualization/Protocol": Desc.CONCEPTUALIZATION_PROTOCOL,
  "Data Collection": Desc.DATA_COLLECTION,
  "Finalization / Review": Desc.FINALIZATION_REVIEW,
  "Inisiated For Uncheck UI": Desc.INISIATED_FOR_UNCHECK_UI,
  "Manuscript Writing": Desc.MANUSCRIPT_WRITING,
  "Prosessed For orange Check UI": Desc.PROSESSED_FOR_ORANGE_CHECK_UI,
});

enum Name {
  ACCEPTED,
  CONCEPTUALIZATION_PROTOCOL,
  DATA_COLLECTION,
  FINALIZATION_REVIEW,
  INISIATED,
  MANUSCRIPT_WRITING,
  PROSESED,
}

final nameValues = EnumValues({
  "Accepted": Name.ACCEPTED,
  "Conceptualization/Protocol": Name.CONCEPTUALIZATION_PROTOCOL,
  "Data Collection": Name.DATA_COLLECTION,
  "Finalization / Review": Name.FINALIZATION_REVIEW,
  "Inisiated": Name.INISIATED,
  "Manuscript Writing": Name.MANUSCRIPT_WRITING,
  "Prosesed": Name.PROSESED,
});

enum Type { RESEARCH }

final typeValues = EnumValues({"Research": Type.RESEARCH});

class Konsulen {
  int id;
  KonsulenNama nama;
  Kode kode;
  KodeBpjs kodeBpjs;
  Lulusan lulusan;
  Spesialisasi spesialisasi;
  String avatar;
  String? nik;
  String nip;
  String userId;
  KonsulenAlamat alamat;
  String? postalCode;
  String? villageId;
  String? districtId;
  String? cityId;
  String? provinceId;
  dynamic noTelp;

  Konsulen({
    required this.id,
    required this.nama,
    required this.kode,
    required this.kodeBpjs,
    required this.lulusan,
    required this.spesialisasi,
    required this.avatar,
    required this.nik,
    required this.nip,
    required this.userId,
    required this.alamat,
    required this.postalCode,
    required this.villageId,
    required this.districtId,
    required this.cityId,
    required this.provinceId,
    required this.noTelp,
  });

  factory Konsulen.fromJson(Map<String, dynamic> json) => Konsulen(
    id: json["id"],
    nama: konsulenNamaValues.map[json["nama"]]!,
    kode: kodeValues.map[json["kode"]]!,
    kodeBpjs: kodeBpjsValues.map[json["kode_bpjs"]]!,
    lulusan: lulusanValues.map[json["lulusan"]]!,
    spesialisasi: spesialisasiValues.map[json["spesialisasi"]]!,
    avatar: json["avatar"],
    nik: json["nik"],
    nip: json["nip"],
    userId: json["user_id"],
    alamat: konsulenAlamatValues.map[json["alamat"]]!,
    postalCode: json["postal_code"],
    villageId: json["village_id"],
    districtId: json["district_id"],
    cityId: json["city_id"],
    provinceId: json["province_id"],
    noTelp: json["no_telp"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": konsulenNamaValues.reverse[nama],
    "kode": kodeValues.reverse[kode],
    "kode_bpjs": kodeBpjsValues.reverse[kodeBpjs],
    "lulusan": lulusanValues.reverse[lulusan],
    "spesialisasi": spesialisasiValues.reverse[spesialisasi],
    "avatar": avatar,
    "nik": nik,
    "nip": nip,
    "user_id": userId,
    "alamat": konsulenAlamatValues.reverse[alamat],
    "postal_code": postalCode,
    "village_id": villageId,
    "district_id": districtId,
    "city_id": cityId,
    "province_id": provinceId,
    "no_telp": noTelp,
  };
}

enum KonsulenAlamat { ALAMAT_LENGKAP, JALAN_SUKA_MAJU_NO_45_SURABAYA }

final konsulenAlamatValues = EnumValues({
  "ALAMAT LENGKAP": KonsulenAlamat.ALAMAT_LENGKAP,
  "Jalan Suka Maju No. 45, Surabaya":
      KonsulenAlamat.JALAN_SUKA_MAJU_NO_45_SURABAYA,
});

enum Kode { KNS001, KNS003, KNS004 }

final kodeValues = EnumValues({
  "KNS001": Kode.KNS001,
  "KNS003": Kode.KNS003,
  "KNS004": Kode.KNS004,
});

enum KodeBpjs { BPJS001, BPJS003, BPJS004 }

final kodeBpjsValues = EnumValues({
  "BPJS001": KodeBpjs.BPJS001,
  "BPJS003": KodeBpjs.BPJS003,
  "BPJS004": KodeBpjs.BPJS004,
});

enum Lulusan {
  UNIVERSITAS_AIRLANGGA,
  UNIVERSITAS_GADJAH_MADA,
  UNIVERSITAS_INDONESIA,
}

final lulusanValues = EnumValues({
  "Universitas Airlangga": Lulusan.UNIVERSITAS_AIRLANGGA,
  "Universitas Gadjah Mada": Lulusan.UNIVERSITAS_GADJAH_MADA,
  "Universitas Indonesia": Lulusan.UNIVERSITAS_INDONESIA,
});

enum KonsulenNama {
  ANDI_NUGRAHA_S_PT_U,
  DR_CLARA_SARI_SP_KJ,
  DR_HADI_PRATAMA_SP_PD,
}

final konsulenNamaValues = EnumValues({
  "Andi Nugraha S.PT. U": KonsulenNama.ANDI_NUGRAHA_S_PT_U,
  "dr. Clara Sari, Sp.KJ": KonsulenNama.DR_CLARA_SARI_SP_KJ,
  "dr. Hadi Pratama, Sp.PD": KonsulenNama.DR_HADI_PRATAMA_SP_PD,
});

enum Spesialisasi { KEDOKTERAN_JIWA, PENYAKIT_DALAM, UROLOGI }

final spesialisasiValues = EnumValues({
  "Kedokteran Jiwa": Spesialisasi.KEDOKTERAN_JIWA,
  "Penyakit Dalam": Spesialisasi.PENYAKIT_DALAM,
  "Urologi": Spesialisasi.UROLOGI,
});

class Mahasiswa {
  int id;
  String userId;
  String universitasId;
  MahasiswaNama nama;
  Nik nik;
  Nik nim;
  TempatLahir tempatLahir;
  JenisKelamin jenisKelamin;
  DateTime tanggalLahir;
  String noTelp;
  String tahunAngkatan;
  String avatar;
  dynamic jurusan;
  dynamic provinceId;
  dynamic cityId;
  dynamic districtId;
  dynamic villageId;
  dynamic postalCode;
  MahasiswaAlamat alamat;
  dynamic statusAkademis;

  Mahasiswa({
    required this.id,
    required this.userId,
    required this.universitasId,
    required this.nama,
    required this.nik,
    required this.nim,
    required this.tempatLahir,
    required this.jenisKelamin,
    required this.tanggalLahir,
    required this.noTelp,
    required this.tahunAngkatan,
    required this.avatar,
    required this.jurusan,
    required this.provinceId,
    required this.cityId,
    required this.districtId,
    required this.villageId,
    required this.postalCode,
    required this.alamat,
    required this.statusAkademis,
  });

  factory Mahasiswa.fromJson(Map<String, dynamic> json) => Mahasiswa(
    id: json["id"],
    userId: json["user_id"],
    universitasId: json["universitas_id"],
    nama: mahasiswaNamaValues.map[json["nama"]]!,
    nik: nikValues.map[json["nik"]]!,
    nim: nikValues.map[json["nim"]]!,
    tempatLahir: tempatLahirValues.map[json["tempat_lahir"]]!,
    jenisKelamin: jenisKelaminValues.map[json["jenis_kelamin"]]!,
    tanggalLahir: DateTime.parse(json["tanggal_lahir"]),
    noTelp: json["no_telp"],
    tahunAngkatan: json["tahun_angkatan"],
    avatar: json["avatar"],
    jurusan: json["jurusan"],
    provinceId: json["province_id"],
    cityId: json["city_id"],
    districtId: json["district_id"],
    villageId: json["village_id"],
    postalCode: json["postal_code"],
    alamat: mahasiswaAlamatValues.map[json["alamat"]]!,
    statusAkademis: json["status_akademis"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "universitas_id": universitasId,
    "nama": mahasiswaNamaValues.reverse[nama],
    "nik": nikValues.reverse[nik],
    "nim": nikValues.reverse[nim],
    "tempat_lahir": tempatLahirValues.reverse[tempatLahir],
    "jenis_kelamin": jenisKelaminValues.reverse[jenisKelamin],
    "tanggal_lahir":
        "${tanggalLahir.year.toString().padLeft(4, '0')}-${tanggalLahir.month.toString().padLeft(2, '0')}-${tanggalLahir.day.toString().padLeft(2, '0')}",
    "no_telp": noTelp,
    "tahun_angkatan": tahunAngkatan,
    "avatar": avatar,
    "jurusan": jurusan,
    "province_id": provinceId,
    "city_id": cityId,
    "district_id": districtId,
    "village_id": villageId,
    "postal_code": postalCode,
    "alamat": mahasiswaAlamatValues.reverse[alamat],
    "status_akademis": statusAkademis,
  };
}

enum MahasiswaAlamat { JL_KENANGAN_NO_123 }

final mahasiswaAlamatValues = EnumValues({
  "Jl. Kenangan No. 123": MahasiswaAlamat.JL_KENANGAN_NO_123,
});

enum JenisKelamin { P }

final jenisKelaminValues = EnumValues({"P": JenisKelamin.P});

enum MahasiswaNama { R_A_PUTI_DONGORAN_B }

final mahasiswaNamaValues = EnumValues({
  "R.A. Puti Dongoran b": MahasiswaNama.R_A_PUTI_DONGORAN_B,
});

enum Nik { NIM837419 }

final nikValues = EnumValues({"NIM837419": Nik.NIM837419});

enum TempatLahir { MATARAM }

final tempatLahirValues = EnumValues({"Mataram": TempatLahir.MATARAM});

class Meta {
  int currentPage;
  int totalPages;
  int perPage;
  int totalCount;
  String? nextPageUrl;
  String? prevPageUrl;
  String? firstPageUrl;
  String? lastPageUrl;
  List<PageLink> pageLinks;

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
  factory Meta.empty() => Meta(
    currentPage: 1,
    totalPages: 0,
    perPage: 0,
    totalCount: 0,
    nextPageUrl: null,
    prevPageUrl: null,
    firstPageUrl: null,
    lastPageUrl: null,
    pageLinks: const [],
  );
  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    currentPage: json["current_page"],
    totalPages: json["total_pages"],
    perPage: json["per_page"],
    totalCount: json["total_count"],
    nextPageUrl: json["next_page_url"],
    prevPageUrl: json["prev_page_url"],
    firstPageUrl: json["first_page_url"],
    lastPageUrl: json["last_page_url"],
    pageLinks: List<PageLink>.from(
      json["page_links"].map((x) => PageLink.fromJson(x)),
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
    "page_links": List<dynamic>.from(pageLinks.map((x) => x.toJson())),
  };
}

class PageLink {
  int page;
  String url;

  PageLink({required this.page, required this.url});

  factory PageLink.fromJson(Map<String, dynamic> json) =>
      PageLink(page: json["page"], url: json["url"]);

  Map<String, dynamic> toJson() => {"page": page, "url": url};
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
