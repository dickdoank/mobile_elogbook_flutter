class MiniCexExpandDuaModel {
  final int id;
  final String namaUjian;
  final List<Penilaian> penilaian;

  MiniCexExpandDuaModel({
    required this.id,
    required this.namaUjian,
    required this.penilaian,
  });

  factory MiniCexExpandDuaModel.fromJson(Map<String, dynamic> json) {
    return MiniCexExpandDuaModel(
      id: json['id'],
      namaUjian: json['nama_ujian'],
      penilaian:
          (json['penilaian'] as List<dynamic>?)
              ?.map((e) => Penilaian.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class Penilaian {
  final int id;
  final String nama;
  final String deskripsi;
  final String nilai;

  Penilaian({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.nilai,
  });

  factory Penilaian.fromJson(Map<String, dynamic> json) {
    return Penilaian(
      id: json['id'],
      nama: json['item_penilaian']['nama'],
      deskripsi: json['item_penilaian']['deskripsi'],
      nilai: json['nilai']['name'],
    );
  }
}
