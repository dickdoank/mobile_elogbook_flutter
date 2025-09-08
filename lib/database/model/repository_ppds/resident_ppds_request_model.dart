class ResidentPpdsRequestModel {
  final bool usePaginator;
  final int getDataLengthPagitor;
  final bool showRelatedData;
  final List<String> additionalRelations;
  final List<String> excludedRelations;
  final bool showTimeStamp;
  final String makeVisibleTimeStamp;
  final bool filterData;
  final String keyName;
  final String keyOperator;
  final String keyValue;
  final String keyLogic;
  final String orderBy;
  final String orderType;

  ResidentPpdsRequestModel({
    required this.usePaginator,
    required this.getDataLengthPagitor,
    required this.showRelatedData,
    required this.additionalRelations,
    required this.excludedRelations,
    required this.showTimeStamp,
    required this.makeVisibleTimeStamp,
    required this.filterData,
    required this.keyName,
    required this.keyOperator,
    required this.keyValue,
    required this.keyLogic,
    required this.orderBy,
    required this.orderType,
  });

  Map<String, dynamic> toJson() => {
    "usePaginator": usePaginator,
    "getDataLengthPagitor": getDataLengthPagitor,
    "showRelatedData": showRelatedData,
    "additionalRelations": additionalRelations,
    "excludedRelations": excludedRelations,
    "showTimeStamp": showTimeStamp,
    "makeVisibleTimeStamp": makeVisibleTimeStamp,
    "filterData": filterData,
    "key_name": keyName,
    "key_operator": keyOperator,
    "key_value": keyValue,
    "key_logic": keyLogic,
    "order_by": orderBy,
    "order_type": orderType,
  };
}
