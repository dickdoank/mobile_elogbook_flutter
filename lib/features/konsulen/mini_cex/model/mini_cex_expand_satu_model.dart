class MiniCexExpandSatuModel {
  final int id;
  final String nama;
  final List<Ujian> ujian;

  MiniCexExpandSatuModel({
    required this.id,
    required this.nama,
    required this.ujian,
  });

  factory MiniCexExpandSatuModel.fromJson(Map<String, dynamic> json) {
    return MiniCexExpandSatuModel(
      id: json['id'],
      nama: json['nama'],
      ujian:
          (json['ujian'] as List<dynamic>?)
              ?.map((e) => Ujian.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class Ujian {
  final int id;
  final String namaUjian;
  final String desc;
  final String slug;

  Ujian({
    required this.id,
    required this.namaUjian,
    required this.desc,
    required this.slug,
  });

  factory Ujian.fromJson(Map<String, dynamic> json) {
    return Ujian(
      id: json['id'],
      namaUjian: json['nama_ujian'],
      desc: json['desc'],
      slug: json['slug'],
    );
  }
}
