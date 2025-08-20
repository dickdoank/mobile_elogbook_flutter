class LevelOfComplexityRequestModel {
  final bool filterData;
  final String keyName;
  final String keyOperator;
  final String keyValue;
  final String orderBy;
  final String orderType;

  LevelOfComplexityRequestModel({
    required this.filterData,
    required this.keyName,
    required this.keyOperator,
    required this.keyValue,
    required this.orderBy,
    required this.orderType,
  });

  Map<String, dynamic> toJson() {
    return {
      "filterData": filterData,
      "key_name": keyName,
      "key_operator": keyOperator,
      "key_value": keyValue,
      "order_by": orderBy,
      "order_type": orderType,
    };
  }
}
