class MahasiswaDetail {
  final String? mahasiswaNama;
  final String? mahasiswaUniversitasNama;
  final String? rumahSakitNama;
  final List<PraktikDetail> praktiks;

  MahasiswaDetail({
    this.mahasiswaNama,
    this.mahasiswaUniversitasNama,
    this.rumahSakitNama,
    required this.praktiks,
  });

  factory MahasiswaDetail.fromJson(Map<String, dynamic> json) {
    return MahasiswaDetail(
      mahasiswaNama: json['mahasiswa_nama'],
      mahasiswaUniversitasNama: json['mahasiswa_universitas_nama'],
      rumahSakitNama: json['rumahSakit_nama'],
      praktiks:
          (json['praktiks'] as List<dynamic>? ?? [])
              .map((e) => PraktikDetail.fromJson(e))
              .toList(),
    );
  }
}

class PraktikDetail {
  final String? namaKegiatan;
  final String? namaTindakan;
  final String? descTindakan;
  final String? patientName;
  final String? nilai;
  final String? tanggalWaktuLog;

  PraktikDetail({
    this.namaKegiatan,
    this.namaTindakan,
    this.descTindakan,
    this.patientName,
    this.nilai,
    this.tanggalWaktuLog,
  });

  factory PraktikDetail.fromJson(Map<String, dynamic> json) {
    return PraktikDetail(
      namaKegiatan: json['nama_kegiatan'],
      namaTindakan: json['nama_tindakan'],
      descTindakan: json['desc_tindakan'],
      patientName: json['patient_name'],
      nilai: json['nilai'],
      tanggalWaktuLog: json['tanggal_waktu_log'],
    );
  }
}
