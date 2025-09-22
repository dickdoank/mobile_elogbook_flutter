class MiniCexExpandDuaResponseModel {
  final int status;
  final String statusMessage;
  final MiniCexExpandDuaData? data;

  MiniCexExpandDuaResponseModel({
    required this.status,
    required this.statusMessage,
    required this.data,
  });

  factory MiniCexExpandDuaResponseModel.fromJson(Map<String, dynamic> json) {
    return MiniCexExpandDuaResponseModel(
      status: json['status'] ?? 0,
      statusMessage: json['statusMessage'] ?? '',
      data:
          json['data'] != null
              ? MiniCexExpandDuaData.fromJson(json['data'])
              : null,
    );
  }
}

class MiniCexExpandDuaData {
  final String id;
  final String namaUjian;
  final String desc;
  final List<Penilaian>? penilaian;

  MiniCexExpandDuaData({
    required this.id,
    required this.namaUjian,
    required this.desc,
    this.penilaian,
  });

  factory MiniCexExpandDuaData.fromJson(Map<String, dynamic> json) {
    return MiniCexExpandDuaData(
      id: json['id'].toString(),
      namaUjian: json['nama_ujian'] ?? '',
      desc: json['desc'] ?? '',
      penilaian:
          json['penilaian'] != null
              ? List<Penilaian>.from(
                json['penilaian'].map((x) => Penilaian.fromJson(x)),
              )
              : [],
    );
  }
}

class Penilaian {
  final String id;
  final String namaItem;
  final String nilai;

  Penilaian({required this.id, required this.namaItem, required this.nilai});

  factory Penilaian.fromJson(Map<String, dynamic> json) {
    return Penilaian(
      id: json['id'].toString(),
      namaItem: json['item_penilaian']?['nama'] ?? '',
      nilai: json['nilai']?['name'] ?? '',
    );
  }
}
