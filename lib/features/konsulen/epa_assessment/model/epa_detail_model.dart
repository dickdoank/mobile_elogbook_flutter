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
    int? asInt(dynamic v) {
      if (v == null) return null;
      if (v is int) return v;
      return int.tryParse(v.toString());
    }

    String? asStr(dynamic v) => v?.toString();

    return PraktikDetail(
      id: asInt(json['id']),
      mahasiswaPraktikId: asInt(json['mahasiswa_praktik_id']),
      statusId: asInt(json['status_id']),
      tindakanId: asInt(json['tindakan_id']),
      konsulenId: asInt(json['konsulen_id']),

      namaKegiatan: asStr(json['nama_kegiatan']),
      deskripsi: asStr(json['deskripsi']),
      tanggalWaktuLog: asStr(json['tanggal_waktu_log']),
      nilai: asStr(json['nilai']),
      deskripsiNilai: asStr(json['deskripsi_nilai']),
      medicalRecordNumber: asStr(json['medical_record_number']),
      patientName: asStr(json['patient_name']),
      selfReflection: asStr(json['self_reflection']),

      namaTindakan: asStr(json['nama_tindakan']),
      descTindakan: asStr(json['desc_tindakan']),

      praktiksId: asInt(json['praktiks_id']),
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
