// To parse this JSON data, do
//
//     final ratingMiniCexResponseModel = ratingMiniCexResponseModelFromJson(jsonString);

import 'dart:convert';

RatingMiniCexResponseModel ratingMiniCexResponseModelFromJson(String str) =>
    RatingMiniCexResponseModel.fromJson(json.decode(str));

String ratingMiniCexResponseModelToJson(RatingMiniCexResponseModel data) =>
    json.encode(data.toJson());

class RatingMiniCexResponseModel {
  int status;
  String statusMessage;
  int dataCount;
  List<RatingMiniCexResponseData> data;

  RatingMiniCexResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.data,
  });

  factory RatingMiniCexResponseModel.fromJson(Map<String, dynamic> json) =>
      RatingMiniCexResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        data: List<RatingMiniCexResponseData>.from(
          json["data"].map((x) => RatingMiniCexResponseData.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class RatingMiniCexResponseData {
  int id;
  String name;
  dynamic romawiGrader;
  String desc;
  Type type;
  Groub groub;
  String order;
  dynamic logKegiatanPraktik;
  List<dynamic> itemPenilaian;

  RatingMiniCexResponseData({
    required this.id,
    required this.name,
    required this.romawiGrader,
    required this.desc,
    required this.type,
    required this.groub,
    required this.order,
    required this.logKegiatanPraktik,
    required this.itemPenilaian,
  });

  factory RatingMiniCexResponseData.fromJson(Map<String, dynamic> json) =>
      RatingMiniCexResponseData(
        id: json["id"],
        name: json["name"],
        romawiGrader: json["romawi_grader"],
        desc: json["desc"],
        type: typeValues.map[json["type"]]!,
        groub: groubValues.map[json["groub"]]!,
        order: json["order"],
        logKegiatanPraktik: json["log_kegiatan_praktik"],
        itemPenilaian: List<dynamic>.from(json["item_penilaian"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "romawi_grader": romawiGrader,
    "desc": desc,
    "type": typeValues.reverse[type],
    "groub": groubValues.reverse[groub],
    "order": order,
    "log_kegiatan_praktik": logKegiatanPraktik,
    "item_penilaian": List<dynamic>.from(itemPenilaian.map((x) => x)),
  };
}

enum Groub { MINICEK }

final groubValues = EnumValues({"minicek": Groub.MINICEK});

enum Type { SATISFACTION_WITH_MINI_CEX }

final typeValues = EnumValues({
  "Satisfaction with MiniCEX": Type.SATISFACTION_WITH_MINI_CEX,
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
