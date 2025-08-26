// lib/database/model/setup/app_setup_list_request_model.dart
class SetupIndexRequestModel {
  final bool filterData;
  final String keyName; // "type|setup_name"
  final String keyOperator; // "=|="
  final String
  keyValue; // "Research|id_state_status_default_create_research_done"
  final bool justUnique; // true
  final String uniqueColumn; // "setup_name"
  final String orderBy; // "setup_value"
  final String orderType; // "asc"

  SetupIndexRequestModel({
    this.filterData = true,
    this.keyName = "type|setup_name",
    this.keyOperator = "=|=",
    this.keyValue = "Research|id_state_status_default_create_research_done",
    this.justUnique = true,
    this.uniqueColumn = "setup_name",
    this.orderBy = "setup_value",
    this.orderType = "asc",
  });

  Map<String, dynamic> toJson() => {
    "filterData": filterData,
    "key_name": keyName,
    "key_operator": keyOperator,
    "key_value": keyValue,
    "justUnique": justUnique,
    "uniqueColumn": uniqueColumn,
    "order_by": orderBy,
    "order_type": orderType,
  };
}
