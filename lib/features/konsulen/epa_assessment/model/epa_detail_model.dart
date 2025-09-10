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
  final int? id;
  final int? mahasiswaPraktikId;
  final int? statusId;
  final int? tindakanId;
  final int? konsulenId;

  final String? namaKegiatan;
  final String? deskripsi;
  final String? tanggalWaktuLog;
  final String? nilai;
  final String? deskripsiNilai;
  final String? medicalRecordNumber;
  final String? patientName;
  final String? selfReflection;

  final String? namaTindakan;
  final String? descTindakan;

  final int? praktiksId;

  PraktikDetail({
    this.id,
    this.mahasiswaPraktikId,
    this.statusId,
    this.tindakanId,
    this.konsulenId,
    this.namaKegiatan,
    this.deskripsi,
    this.tanggalWaktuLog,
    this.nilai,
    this.deskripsiNilai,
    this.medicalRecordNumber,
    this.patientName,
    this.selfReflection,
    this.namaTindakan,
    this.descTindakan,
    this.praktiksId,
  });

  factory PraktikDetail.fromJson(Map<String, dynamic> json) {
    int? _asInt(dynamic v) {
      if (v == null) return null;
      if (v is int) return v;
      return int.tryParse(v.toString());
    }

    String? _asStr(dynamic v) => v?.toString();

    return PraktikDetail(
      id: _asInt(json['id']),
      mahasiswaPraktikId: _asInt(json['mahasiswa_praktik_id']),
      statusId: _asInt(json['status_id']),
      tindakanId: _asInt(json['tindakan_id']),
      konsulenId: _asInt(json['konsulen_id']),

      namaKegiatan: _asStr(json['nama_kegiatan']),
      deskripsi: _asStr(json['deskripsi']),
      tanggalWaktuLog: _asStr(json['tanggal_waktu_log']),
      nilai: _asStr(json['nilai']),
      deskripsiNilai: _asStr(json['deskripsi_nilai']),
      medicalRecordNumber: _asStr(json['medical_record_number']),
      patientName: _asStr(json['patient_name']),
      selfReflection: _asStr(json['self_reflection']),

      namaTindakan: _asStr(json['nama_tindakan']),
      descTindakan: _asStr(json['desc_tindakan']),

      praktiksId: _asInt(json['praktiks_id']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'mahasiswa_praktik_id': mahasiswaPraktikId,
    'status_id': statusId,
    'tindakan_id': tindakanId,
    'konsulen_id': konsulenId,
    'nama_kegiatan': namaKegiatan,
    'deskripsi': deskripsi,
    'tanggal_waktu_log': tanggalWaktuLog,
    'nilai': nilai,
    'deskripsi_nilai': deskripsiNilai,
    'medical_record_number': medicalRecordNumber,
    'patient_name': patientName,
    'self_reflection': selfReflection,
    'nama_tindakan': namaTindakan,
    'desc_tindakan': descTindakan,
    'praktiks_id': praktiksId,
  };
}
