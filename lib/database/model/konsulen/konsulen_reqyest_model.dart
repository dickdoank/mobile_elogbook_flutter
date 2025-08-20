class KonsulenRequestModel {
  final bool showRelatedData;
  final bool filterData;
  final String keyName;
  final String keyOperator;
  final String keyValue;
  final String orderBy;
  final String orderType;

  KonsulenRequestModel({
    required this.showRelatedData,
    required this.filterData,
    required this.keyName,
    required this.keyOperator,
    required this.keyValue,
    required this.orderBy,
    required this.orderType,
  });

  Map<String, dynamic> toJson() {
    return {
      "showRelatedData": showRelatedData,
      "filterData": filterData,
      "key_name": keyName,
      "key_operator": keyOperator,
      "key_value": keyValue,
      "order_by": orderBy,
      "order_type": orderType,
    };
  }
}
