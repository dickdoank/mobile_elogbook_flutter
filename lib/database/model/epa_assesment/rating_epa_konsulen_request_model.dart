// lib/features/konsulen/epa_assessment/model/level_request_model.dart
class RatingEpaKonsulenRequestModel {
  final bool filterData;
  final String keyName; // contoh: "type|groub"
  final String keyOperator; // contoh: "=|="
  final String keyValue; // contoh: "entrustment|entrustment-level"
  final String orderBy; // contoh: "order"
  final String orderType; // contoh: "asc"
  final bool showRelatedData; // contoh: false
  final List<String> additionalRelations;
  final List<String> excludeColumn;

  const RatingEpaKonsulenRequestModel({
    required this.filterData,
    required this.keyName,
    required this.keyOperator,
    required this.keyValue,
    required this.orderBy,
    required this.orderType,
    required this.showRelatedData,
    this.additionalRelations = const [],
    this.excludeColumn = const [],
  });

  /// Payload ke JSON (sesuai format BE)
  Map<String, dynamic> toJson() => {
    "filterData": filterData,
    "key_name": keyName,
    "key_operator": keyOperator,
    "key_value": keyValue,
    "order_by": orderBy,
    "order_type": orderType,
    "showRelatedData": showRelatedData,
    "additionalRelations": additionalRelations,
    "excludeColumn": excludeColumn,
  };

  /// Helper untuk default **ENTRUSTMENT**
  factory RatingEpaKonsulenRequestModel.entrustment() => const RatingEpaKonsulenRequestModel(
    filterData: true,
    keyName: "type|groub",
    keyOperator: "=|=",
    keyValue: "entrustment|entrustment-level",
    orderBy: "order",
    orderType: "asc",
    showRelatedData: false,
    additionalRelations: [],
    excludeColumn: ["romawi_grader"],
  );

  /// (Opsional) Helper untuk default **DIFFICULTY**
  factory RatingEpaKonsulenRequestModel.difficulty() => const RatingEpaKonsulenRequestModel(
    filterData: true,
    keyName: "type|groub",
    keyOperator: "=|=",
    keyValue: "difficulty|clinical-skill",
    orderBy: "order",
    orderType: "asc",
    showRelatedData: false,
    additionalRelations: [],
    excludeColumn: ["romawi_grader"],
  );
}
