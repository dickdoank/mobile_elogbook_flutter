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
  final List<String> additionalRelations;
  final List<String> excludedRelations;

  ResearchListRequestModel({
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
    this.additionalRelations = const [],
    this.excludedRelations = const [],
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
    "additionalRelations": additionalRelations,
    "excludedRelations": excludedRelations,
  };
}
