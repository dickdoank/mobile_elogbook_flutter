class MiniCekKonsulenRequestModel {
  final bool filterData;
  final String keyName;
  final String keyOperator;
  final String keyValue;
  final String orderBy;
  final String orderType;

  MiniCekKonsulenRequestModel({
    this.filterData = true,
    this.keyName = "type|category",
    this.keyOperator = "=|=",
    this.keyValue = "mini-cek|mini-cek-status",
    this.orderBy = "id",
    this.orderType = "asc",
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
