class TeachingStaffRequest {
  final bool usePaginator;
  final int getDataLengthPagitor;
  final String orderBy;
  final String orderType;
  final int page;
  final bool filterData;
  final String keyName;
  final String keyOperator;
  final String keyValue;
  final String keyLogic;
  final bool showRelatedData;

  TeachingStaffRequest({
    required this.usePaginator,
    required this.getDataLengthPagitor,
    required this.orderBy,
    required this.orderType,
    required this.page,
    required this.filterData,
    required this.keyName,
    required this.keyOperator,
    required this.keyValue,
    required this.keyLogic,
    required this.showRelatedData,
  });

  Map<String, dynamic> toJson() {
    return {
      "usePaginator": usePaginator,
      "getDataLengthPagitor": getDataLengthPagitor,
      "order_by": orderBy,
      "order_type": orderType,
      "page": page,
      "filterData": filterData,
      "key_name": keyName,
      "key_operator": keyOperator,
      "key_value": keyValue,
      "key_logic": keyLogic,
      "showRelatedData": showRelatedData,
    };
  }
}
