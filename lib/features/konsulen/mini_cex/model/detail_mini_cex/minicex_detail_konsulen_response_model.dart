class MiniCexDetailKonsulenResponseModel {
  final int status;
  final String statusMessage;
  final int dataCount;
  final MiniCexDetailData data;

  MiniCexDetailKonsulenResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.data,
  });

  factory MiniCexDetailKonsulenResponseModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return MiniCexDetailKonsulenResponseModel(
      status: json["status"] ?? 0,
      statusMessage: json["statusMessage"] ?? "",
      dataCount: json["dataCount"] ?? 0,
      data:
          json["data"] != null
              ? MiniCexDetailData.fromJson(json["data"])
              : MiniCexDetailData.empty(),
    );
  }

  factory MiniCexDetailKonsulenResponseModel.empty() {
    return MiniCexDetailKonsulenResponseModel(
      status: 0,
      statusMessage: '',
      dataCount: 0,
      data: MiniCexDetailData.empty(),
    );
  }
}

class MiniCexDetailData {
  final int id;
  final String? namaUjian;
  final String? tanggalWaktuDiajukan;
  final String? estimateTanggalDilakukan;
  final String? tanggalWaktuDisetujui;
  final String? tanggalWaktuDilakukan;
  final String? tanggalWaktuSelesai;
  final String? desc;
  final String? slug;
  final String? statusId;
  final List<Penilaian> penilaian;
  final String? namaMahasiswa;
  final String? mahasiswaUniv;
  final String? namaDivisi;
  final String? namaFocus;

  MiniCexDetailData({
    required this.id,
    this.namaUjian,
    this.tanggalWaktuDiajukan,
    this.estimateTanggalDilakukan,
    this.tanggalWaktuDisetujui,
    this.tanggalWaktuDilakukan,
    this.tanggalWaktuSelesai,
    this.desc,
    this.slug,
    this.statusId,
    required this.penilaian,
    this.namaMahasiswa,
    this.mahasiswaUniv,
    this.namaDivisi,
    this.namaFocus,
  });

  factory MiniCexDetailData.fromJson(Map<String, dynamic> json) {
    return MiniCexDetailData(
      id: json["id"] ?? 0,
      namaUjian: json["nama_ujian"],
      tanggalWaktuDiajukan: json["tanggal_waktu_diajukan"],
      estimateTanggalDilakukan: json["estimate_tanggal_waktu_dilakukan"],
      statusId: json["status_id"],
      tanggalWaktuDisetujui: json["tanggal_waktu_disetujui"],
      tanggalWaktuDilakukan: json["tanggal_waktu_dilakukan"],
      tanggalWaktuSelesai: json["tanggal_waktu_selesai"],
      desc: json["desc"],
      slug: json["slug"],
      penilaian:
          (json["penilaian"] as List<dynamic>? ?? [])
              .map((e) => Penilaian.fromJson(e))
              .toList(),
      namaMahasiswa: json["nama_mahasiswa"],
      mahasiswaUniv: json["mahasiswa_univ"],
      namaDivisi: json["nama_divisi"],
      namaFocus: json["nama_focus"],
    );
  }

  factory MiniCexDetailData.empty() {
    return MiniCexDetailData(
      id: 0,
      namaUjian: '',
      tanggalWaktuDiajukan: '',
      estimateTanggalDilakukan: '',
      tanggalWaktuDisetujui: '',
      tanggalWaktuDilakukan: '',
      tanggalWaktuSelesai: '',
      statusId: '',
      desc: '',
      slug: '',
      penilaian: [],
      namaMahasiswa: '',
      mahasiswaUniv: '',
      namaDivisi: '',
      namaFocus: '',
    );
  }
}

class Penilaian {
  final int id;
  final int ujianId;
  final int mahasiswaId;
  final int konsulenId;
  final int penilaianId;
  final int nilaiId;
  final String observationDuration;
  final String feedbackDuration;
  final Nilai nilai;
  final ItemPenilaian itemPenilaian;

  Penilaian({
    required this.id,
    required this.ujianId,
    required this.mahasiswaId,
    required this.konsulenId,
    required this.penilaianId,
    required this.nilaiId,
    required this.observationDuration,
    required this.feedbackDuration,
    required this.nilai,
    required this.itemPenilaian,
  });

  factory Penilaian.fromJson(Map<String, dynamic> json) {
    return Penilaian(
      id: int.tryParse(json["id"].toString()) ?? 0,
      ujianId: int.tryParse(json["ujian_id"].toString()) ?? 0,
      mahasiswaId: int.tryParse(json["mahasiswa_id"].toString()) ?? 0,
      konsulenId: int.tryParse(json["konsulen_id"].toString()) ?? 0,
      penilaianId: int.tryParse(json["penilaian_id"].toString()) ?? 0,
      nilaiId: int.tryParse(json["nilai_id"].toString()) ?? 0,
      observationDuration: json["observation_duration"] ?? "0",
      feedbackDuration: json["feedback_duration"] ?? "0",
      nilai: Nilai.fromJson(json["nilai"] ?? {}),
      itemPenilaian: ItemPenilaian.fromJson(json["item_penilaian"] ?? {}),
    );
  }

  factory Penilaian.empty() {
    return Penilaian(
      id: 0,
      ujianId: 0,
      mahasiswaId: 0,
      konsulenId: 0,
      penilaianId: 0,
      nilaiId: 0,
      observationDuration: "0",
      feedbackDuration: "0",
      nilai: Nilai.empty(),
      itemPenilaian: ItemPenilaian.empty(),
    );
  }
}

class Nilai {
  final int id;
  final String? name;
  final String? romawiGrader;
  final String? desc;
  final String? type;
  final String? groub;
  final String? order;

  Nilai({
    required this.id,
    this.name,
    this.romawiGrader,
    this.desc,
    this.type,
    this.groub,
    this.order,
  });

  factory Nilai.fromJson(Map<String, dynamic> json) {
    return Nilai(
      id: json["id"] ?? 0,
      name: json["name"],
      romawiGrader: json["romawi_grader"],
      desc: json["desc"],
      type: json["type"],
      groub: json["groub"],
      order: json["order"],
    );
  }

  factory Nilai.empty() {
    return Nilai(
      id: 0,
      name: '',
      romawiGrader: '',
      desc: '',
      type: '',
      groub: '',
      order: '',
    );
  }
}

class ItemPenilaian {
  final int id;
  final String? nama;
  final String? deskripsi;
  final String? kategori;

  ItemPenilaian({required this.id, this.nama, this.deskripsi, this.kategori});

  factory ItemPenilaian.fromJson(Map<String, dynamic> json) {
    return ItemPenilaian(
      id: json["id"] ?? 0,
      nama: json["nama"],
      deskripsi: json["deskripsi"],
      kategori: json["kategori"],
    );
  }

  factory ItemPenilaian.empty() {
    return ItemPenilaian(id: 0, nama: '', deskripsi: '', kategori: '');
  }
}
