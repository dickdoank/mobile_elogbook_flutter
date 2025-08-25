// lib/database/model/research/research_reqeust_model.dart
class ResearchListRequestModel {
  final bool usePaginator;
  final int getDataLengthPagitor;
  final bool showRelatedData;
  final bool filterData;
  final String keyName;
  final String keyOperator;
  final String keyValue;
  final String keyLogic;
  final String orderBy;
  final String orderType;

  // ⬇⬇ baru
  final List<String> excludeColumn; // "excludeColumn"
  final List<String> excludedRelations; // "excludedRelations"
  final List<String> flattenKeys; // "flatten_keys"
  final List<String> additionalRelations; // sudah ada? kalau belum tambahkan
  final bool showLatestHistoryData; // "showLatestHistoryData"

  const ResearchListRequestModel({
    required this.usePaginator,
    required this.getDataLengthPagitor,
    required this.showRelatedData,
    required this.filterData,
    required this.keyName,
    required this.keyOperator,
    required this.keyValue,
    required this.keyLogic,
    required this.orderBy,
    required this.orderType,
    this.excludeColumn = const [],
    this.excludedRelations = const [],
    this.flattenKeys = const [],
    this.additionalRelations = const [],
    this.showLatestHistoryData = false,
  });

  Map<String, dynamic> toJson() => {
    "usePaginator": usePaginator,
    "getDataLengthPagitor": getDataLengthPagitor,
    "showRelatedData": showRelatedData,
    "filterData": filterData,
    "key_name": keyName,
    "key_operator": keyOperator,
    "key_value": keyValue,
    "key_logic": keyLogic,
    "order_by": orderBy,
    "order_type": orderType,

    // ⬇⬇ mapping sesuai BE
    "excludeColumn": excludeColumn,
    "excludedRelations": excludedRelations,
    "flatten_keys": flattenKeys,
    "additionalRelations": additionalRelations,
    "showLatestHistoryData": showLatestHistoryData,
  };
}
