// To parse this JSON data, do
//
//     final penilaianMiniCexResponseModel = penilaianMiniCexResponseModelFromJson(jsonString);

import 'dart:convert';

PenilaianMiniCexResponseModel penilaianMiniCexResponseModelFromJson(
  String str,
) => PenilaianMiniCexResponseModel.fromJson(json.decode(str));

String penilaianMiniCexResponseModelToJson(
  PenilaianMiniCexResponseModel data,
) => json.encode(data.toJson());

class PenilaianMiniCexResponseModel {
  int? status;
  String? statusMessage;
  int? dataCount;
  List<PenilaianMinicexResponseData>? data;

  PenilaianMiniCexResponseModel({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.data,
  });

  factory PenilaianMiniCexResponseModel.fromJson(Map<String, dynamic> json) =>
      PenilaianMiniCexResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        data:
            json["data"] == null
                ? []
                : List<PenilaianMinicexResponseData>.from(
                  json["data"]!.map(
                    (x) => PenilaianMinicexResponseData.fromJson(x),
                  ),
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

class PenilaianMinicexResponseData {
  int? id;
  String? nama;
  String? deskripsi;
  String? kategori;
  List<SetPenilaian>? setPenilaian;

  PenilaianMinicexResponseData({
    this.id,
    this.nama,
    this.deskripsi,
    this.kategori,
    this.setPenilaian,
  });

  factory PenilaianMinicexResponseData.fromJson(Map<String, dynamic> json) =>
      PenilaianMinicexResponseData(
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
  Desc? desc;
  Type? type;
  Groub? groub;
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
    desc: descValues.map[json["desc"]]!,
    type: typeValues.map[json["type"]]!,
    groub: groubValues.map[json["groub"]]!,
    order: json["order"],
    grade: json["grade"] == null ? null : Grade.fromJson(json["grade"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "romawi_grader": romawiGrader,
    "desc": descValues.reverse[desc],
    "type": typeValues.reverse[type],
    "groub": groubValues.reverse[groub],
    "order": order,
    "grade": grade?.toJson(),
  };
}

enum Desc { NOT_SATISFACTORY, SATISFACTORY, SUPERIOR }

final descValues = EnumValues({
  "Not Satisfactory": Desc.NOT_SATISFACTORY,
  "Satisfactory": Desc.SATISFACTORY,
  "Superior": Desc.SUPERIOR,
});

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

enum Groub { MINICEK }

final groubValues = EnumValues({"minicek": Groub.MINICEK});

enum Type { FINAL_EVALUATION_PENILAIAN_MINI_CEK, PENILAIAN_MINI_CEK }

final typeValues = EnumValues({
  "Final Evaluation Penilaian MiniCek":
      Type.FINAL_EVALUATION_PENILAIAN_MINI_CEK,
  "Penilaian MiniCek": Type.PENILAIAN_MINI_CEK,
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
