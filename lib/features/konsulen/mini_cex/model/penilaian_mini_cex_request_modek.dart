import 'dart:convert';

class MiniCexPenilaianRequest {
  final bool filterData;
  final String keyName;
  final String keyOperator;
  final String keyValue;
  final String orderBy;
  final String orderType;
  final bool showRelatedData;
  final List<String> excludedRelations;
  final List<String> additionalRelations;

  MiniCexPenilaianRequest({
    this.filterData = true,
    required this.keyName,
    required this.keyOperator,
    required this.keyValue,
    this.orderBy = "id",
    this.orderType = "asc",
    this.showRelatedData = true,
    this.excludedRelations = const [],
    this.additionalRelations = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      "filterData": filterData,
      "key_name": keyName,
      "key_operator": keyOperator,
      "key_value": keyValue,
      "order_by": orderBy,
      "order_type": orderType,
      "showRelatedData": showRelatedData,
      "excludedRelations": excludedRelations,
      "additionalRelations": additionalRelations,
    };
  }

  /// helper untuk langsung konversi ke string JSON
  String toRawJson() => jsonEncode(toJson());
}
