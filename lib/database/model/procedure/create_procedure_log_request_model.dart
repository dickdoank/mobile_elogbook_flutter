class CreateProcedureLogRequestModel {
  final int tindakanId;
  final String tanggalWaktuLog;
  final String? deskripsi;
  final int konsulenId;
  final List<int> ratingId;
  final String? medicalRecordNumber;
  final String? patientName;
  final String? selfReflection;
  final int? mahasiswaPraktikId;
  final String? namaKegiatan;

  CreateProcedureLogRequestModel({
    required this.tindakanId,
    required this.tanggalWaktuLog,
    this.deskripsi,
    required this.konsulenId,
    required this.ratingId,
    this.medicalRecordNumber,
    this.patientName,
    this.selfReflection,
    this.mahasiswaPraktikId,
    this.namaKegiatan,
  });

  Map<String, dynamic> toJson() {
    return {
      if (mahasiswaPraktikId != null)
        "mahasiswa_praktik_id": mahasiswaPraktikId,
      "tindakan_id": tindakanId,
      "tanggal_waktu_log": tanggalWaktuLog,
      if (namaKegiatan != null) "nama_kegiatan": namaKegiatan,
      "deskripsi": deskripsi,
      "konsulen_id": konsulenId,
      "rating_id": ratingId,
      "medical_record_number": medicalRecordNumber,
      "patient_name": patientName,
      "self_reflection": selfReflection,
    };
  }
}
