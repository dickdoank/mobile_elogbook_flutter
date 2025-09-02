// file: models/mahasiswa_praktik_model.dart
class MahasiswaPraktikResponse {
  final int status;
  final String statusMessage;
  final int dataCount;
  final List<MahasiswaData> data;

  MahasiswaPraktikResponse({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.data,
  });

  factory MahasiswaPraktikResponse.fromJson(Map<String, dynamic> json) {
    return MahasiswaPraktikResponse(
      status: json['status'],
      statusMessage: json['statusMessage'],
      dataCount: json['dataCount'],
      data: (json['data'] as List)
          .map((e) => MahasiswaData.fromJson(e))
          .toList(),
    );
  }
}

class MahasiswaData {
  final int id;
  final String mahasiswaNama;
  final String mahasiswaUniversitasNama;
  final String rumahSakitNama;
  final List<PraktikData> praktiks;

  MahasiswaData({
    required this.id,
    required this.mahasiswaNama,
    required this.mahasiswaUniversitasNama,
    required this.rumahSakitNama,
    required this.praktiks,
  });

  factory MahasiswaData.fromJson(Map<String, dynamic> json) {
    return MahasiswaData(
      id: json['id'],
      mahasiswaNama: json['mahasiswa_nama'],
      mahasiswaUniversitasNama: json['mahasiswa_universitas_nama'],
      rumahSakitNama: json['rumahSakit_nama'],
      praktiks: (json['praktiks'] as List)
          .map((e) => PraktikData.fromJson(e))
          .toList(),
    );
  }
}

class PraktikData {
  final int id;
  final String namaKegiatan;
  final String deskripsi;
  final String tanggalWaktuLog;
  final String? patientName;
  final String namaTindakan;
  final String descTindakan;
  final String? selfReflection;

  PraktikData({
    required this.id,
    required this.namaKegiatan,
    required this.deskripsi,
    required this.tanggalWaktuLog,
    required this.patientName,
    required this.namaTindakan,
    required this.descTindakan,
    required this.selfReflection,
  });

  factory PraktikData.fromJson(Map<String, dynamic> json) {
    return PraktikData(
      id: json['id'],
      namaKegiatan: json['nama_kegiatan'] ?? '',
      deskripsi: json['deskripsi'] ?? '',
      tanggalWaktuLog: json['tanggal_waktu_log'] ?? '',
      patientName: json['patient_name'],
      namaTindakan: json['nama_tindakan'] ?? '',
      descTindakan: json['desc_tindakan'] ?? '',
      selfReflection: json['self_reflection'],
    );
  }
}
