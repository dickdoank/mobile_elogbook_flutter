class CreateExamRequestModel {
  final String examName;
  final String estimatedDateTime;
  final int division;
  final int supervisorId;
  final String patientName;
  final int patientAge;
  final String patientGender; // "L" or "P"
  final int patientType;
  final int location;
  final int complexityLevel;
  final int focus;
  final int satisfaction;
  final String? description;

  CreateExamRequestModel({
    required this.examName,
    required this.estimatedDateTime,
    required this.division,
    required this.supervisorId,
    required this.patientName,
    required this.patientAge,
    required this.patientGender,
    required this.patientType,
    required this.location,
    required this.complexityLevel,
    required this.focus,
    required this.satisfaction,
    this.description,
  });

  Map<String, dynamic> toJson() => {
    "nama_ujian": examName,
    "estimate_tanggal_waktu_dilakukan": estimatedDateTime,
    "divisi": division,
    "konsulen_id": supervisorId,
    "pasien": patientName,
    "umur_pasien": patientAge,
    "jenis_kelamin_pasien": patientGender,
    "type_pasien": patientType,
    "location": location,
    "level_complexity": complexityLevel,
    "focus": focus,
    "satisfying": satisfaction,
    "desc": description,
  };
}
