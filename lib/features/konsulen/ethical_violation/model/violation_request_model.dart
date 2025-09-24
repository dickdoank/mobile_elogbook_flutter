class ViolationRequestModel {
  final String mahasiswaId;
  final DateTime recorderDate;
  final String notes;
  final String audioPath;

  ViolationRequestModel({
    required this.mahasiswaId,
    required this.recorderDate,
    required this.notes,
    required this.audioPath,
  });

  Map<String, dynamic> toMap() {
    return {
      "mahasiswa_id": mahasiswaId,
      "recorder_date": recorderDate.toIso8601String(),
      "notes": notes,
      "feedback_file":
          audioPath, // Hanya path, nanti MultipartFile dibuat di API
    };
  }
}
