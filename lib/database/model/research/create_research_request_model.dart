class CreateResearchRequestModel {
  final int konsulenId;
  final String nama;
  final String inisiateDate;
  final String fileLink;

  CreateResearchRequestModel({
    required this.konsulenId,
    required this.nama,
    required this.inisiateDate,
    required this.fileLink,
  });

  Map<String, dynamic> toJson() => {
    "konsulen_id": konsulenId,
    "nama": nama,
    "inisiate_date": inisiateDate,
    "file_link": fileLink,
  };
}
