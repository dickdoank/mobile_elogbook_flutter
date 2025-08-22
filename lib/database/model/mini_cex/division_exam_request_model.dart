class DivisionExamRequestModel {
  final bool filterData;
  final String keyName;
  final String keyOperator;
  final String keyValue;

  DivisionExamRequestModel({
    required this.filterData,
    required this.keyName,
    required this.keyOperator,
    required this.keyValue,
  });

  Map<String, dynamic> toJson() => {
    "filterData": filterData,
    "key_name": keyName,
    "key_operator": keyOperator,
    "key_value": keyValue,
  };
}
