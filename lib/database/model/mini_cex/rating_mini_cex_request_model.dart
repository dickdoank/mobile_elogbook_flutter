class RatingMiniCexRequestModel {
  // Filtering
  final bool filterData;
  final String keyName;
  final String keyOperator;
  final String keyValue;

  // Ordering
  final String orderBy;
  final String orderType;

  // Relations
  final bool showRelatedData;
  final List<String> additionalRelations;

  const RatingMiniCexRequestModel({
    this.filterData = true,
    required this.keyName,
    required this.keyOperator,
    required this.keyValue,
    required this.orderBy,
    required this.orderType,
    this.showRelatedData = true,
    required this.additionalRelations,
  });

  Map<String, dynamic> toJson() => {
    "filterData": filterData,
    "key_name": keyName,
    "key_operator": keyOperator,
    "key_value": keyValue,
    "order_by": orderBy,
    "order_type": orderType,
    "showRelatedData": showRelatedData,
    "additionalRelations": additionalRelations,
  };
}
