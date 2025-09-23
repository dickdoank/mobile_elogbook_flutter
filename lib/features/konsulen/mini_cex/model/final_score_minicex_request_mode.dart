// final_mini_cex_request_model.dart
import 'dart:convert';

FinalMiniCexRequestModel finalMiniCexRequestModelFromJson(String str) =>
    FinalMiniCexRequestModel.fromJson(json.decode(str));

String finalMiniCexRequestModelToJson(FinalMiniCexRequestModel data) =>
    json.encode(data.toJson());

class FinalMiniCexRequestModel {
  bool? filterData;
  String? keyName;
  String? keyOperator;
  String? keyValue;
  String? orderBy;
  String? orderType;
  bool? showRelatedData;
  List<String>? excludedRelations;
  List<String>? additionalRelations;

  FinalMiniCexRequestModel({
    this.filterData,
    this.keyName,
    this.keyOperator,
    this.keyValue,
    this.orderBy,
    this.orderType,
    this.showRelatedData,
    this.excludedRelations,
    this.additionalRelations,
  });

  factory FinalMiniCexRequestModel.fromJson(Map<String, dynamic> json) =>
      FinalMiniCexRequestModel(
        filterData: json["filterData"],
        keyName: json["key_name"],
        keyOperator: json["key_operator"],
        keyValue: json["key_value"],
        orderBy: json["order_by"],
        orderType: json["order_type"],
        showRelatedData: json["showRelatedData"],
        excludedRelations:
            json["excludedRelations"] == null
                ? []
                : List<String>.from(json["excludedRelations"]!.map((x) => x)),
        additionalRelations:
            json["additionalRelations"] == null
                ? []
                : List<String>.from(json["additionalRelations"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
    "filterData": filterData,
    "key_name": keyName,
    "key_operator": keyOperator,
    "key_value": keyValue,
    "order_by": orderBy,
    "order_type": orderType,
    "showRelatedData": showRelatedData,
    "excludedRelations":
        excludedRelations == null
            ? []
            : List<dynamic>.from(excludedRelations!.map((x) => x)),
    "additionalRelations":
        additionalRelations == null
            ? []
            : List<dynamic>.from(additionalRelations!.map((x) => x)),
  };
}
