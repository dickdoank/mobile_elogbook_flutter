// To parse this JSON data, do
//
//     final finalScoreMiniCexResponseModel = finalScoreMiniCexResponseModelFromJson(jsonString);

import 'dart:convert';

FinalScoreMiniCexResponseModel finalScoreMiniCexResponseModelFromJson(
  String str,
) => FinalScoreMiniCexResponseModel.fromJson(json.decode(str));

String finalScoreMiniCexResponseModelToJson(
  FinalScoreMiniCexResponseModel data,
) => json.encode(data.toJson());

class FinalScoreMiniCexResponseModel {
  int? status;
  String? statusMessage;
  int? dataCount;
  List<FinalScoreData>? data;

  FinalScoreMiniCexResponseModel({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.data,
  });

  factory FinalScoreMiniCexResponseModel.fromJson(Map<String, dynamic> json) =>
      FinalScoreMiniCexResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        data:
            json["data"] == null
                ? []
                : List<FinalScoreData>.from(
                  json["data"]!.map((x) => FinalScoreData.fromJson(x)),
                ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data":
        data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class FinalScoreData {
  int? id;
  String? nama;
  String? deskripsi;
  String? kategori;
  List<SetPenilaian>? setPenilaian;

  FinalScoreData({
    this.id,
    this.nama,
    this.deskripsi,
    this.kategori,
    this.setPenilaian,
  });

  factory FinalScoreData.fromJson(Map<String, dynamic> json) => FinalScoreData(
    id: json["id"],
    nama: json["nama"],
    deskripsi: json["deskripsi"],
    kategori: json["kategori"],
    setPenilaian:
        json["set_penilaian"] == null
            ? []
            : List<SetPenilaian>.from(
              json["set_penilaian"]!.map((x) => SetPenilaian.fromJson(x)),
            ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "deskripsi": deskripsi,
    "kategori": kategori,
    "set_penilaian":
        setPenilaian == null
            ? []
            : List<dynamic>.from(setPenilaian!.map((x) => x.toJson())),
  };
}

class SetPenilaian {
  int? id;
  String? name;
  String? romawiGrader;
  String? desc;
  String? type;
  String? groub;
  String? order;
  Grade? grade;

  SetPenilaian({
    this.id,
    this.name,
    this.romawiGrader,
    this.desc,
    this.type,
    this.groub,
    this.order,
    this.grade,
  });

  factory SetPenilaian.fromJson(Map<String, dynamic> json) => SetPenilaian(
    id: json["id"],
    name: json["name"],
    romawiGrader: json["romawi_grader"],
    desc: json["desc"],
    type: json["type"],
    groub: json["groub"],
    order: json["order"],
    grade: json["grade"] == null ? null : Grade.fromJson(json["grade"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "romawi_grader": romawiGrader,
    "desc": desc,
    "type": type,
    "groub": groub,
    "order": order,
    "grade": grade?.toJson(),
  };
}

class Grade {
  String? penilaianId;
  String? ratingId;
  String? numericGrade;

  Grade({this.penilaianId, this.ratingId, this.numericGrade});

  factory Grade.fromJson(Map<String, dynamic> json) => Grade(
    penilaianId: json["penilaian_id"],
    ratingId: json["rating_id"],
    numericGrade: json["numeric_grade"],
  );

  Map<String, dynamic> toJson() => {
    "penilaian_id": penilaianId,
    "rating_id": ratingId,
    "numeric_grade": numericGrade,
  };
}
