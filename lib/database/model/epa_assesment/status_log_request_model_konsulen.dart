// lib/database/model/common/simple_filter_request_model.dart
class StatusLogRequestModelKonsulen {
  final bool filterData;
  final String keyName; // contoh: "category|type"
  final String keyOperator; // contoh: "=|="
  final String keyValue; // contoh: "Log Praktik|Praktik"
  final String? orderBy; // contoh: "id"
  final String? orderType; // contoh: "asc"

  const StatusLogRequestModelKonsulen({
    required this.filterData,
    required this.keyName,
    required this.keyOperator,
    required this.keyValue,
    this.orderBy,
    this.orderType,
  });

  Map<String, dynamic> toJson() => {
    "filterData": filterData,
    "key_name": keyName,
    "key_operator": keyOperator,
    "key_value": keyValue,
    if (orderBy != null) "order_by": orderBy,
    if (orderType != null) "order_type": orderType,
  };
}
