class ProcedureGroupActionRequestModel {
  bool? showRelatedData;
  List<String>? excludeColumn;

  ProcedureGroupActionRequestModel({this.showRelatedData, this.excludeColumn});

  Map<String, dynamic> toJson() {
    return {"showRelatedData": showRelatedData, "excludeColumn": excludeColumn};
  }
}
