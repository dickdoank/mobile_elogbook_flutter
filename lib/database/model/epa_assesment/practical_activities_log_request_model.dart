// lib/database/model/log_praktik/log_praktik_request_model.dart

class PracticalActivitiesLogRequestModel {
  // core
  final bool usePaginator;
  final int getDataLengthPagitor;
  final bool filterData;

  // filtering by multi-key (gunakan | sebagai pemisah)
  final String keyName; // => "key_name"
  final String keyOperator; // => "key_operator"
  final String keyValue; // => "key_value"

  // ordering & page
  final String orderBy; // => "order_by"
  final String orderType; // => "order_type"  (asc/desc)
  final int page;

  // options
  final bool showRelatedData; // => "showRelatedData"
  final bool showTimeStamp; // => "showTimeStamp"
  final String? makeVisibleTimeStamp; // => "makeVisibleTimeStamp"

  // relations & shape
  final List<String> additionalRelations; // => "additionalRelations"
  final List<String> excludedRelations; // => "excludedRelations"
  final List<String> flattenKeys; // => "flatten_keys"
  final List<String> excludeColumn; // => "excludeColumn"

  const PracticalActivitiesLogRequestModel({
    this.usePaginator = true,
    this.getDataLengthPagitor = 10,
    this.filterData = true,
    required this.keyName,
    required this.keyOperator,
    required this.keyValue,
    this.orderBy = 'tanggal_waktu_log',
    this.orderType = 'desc',
    this.page = 1,
    this.showRelatedData = true,
    this.showTimeStamp = false,
    this.makeVisibleTimeStamp,
    this.additionalRelations = const [],
    this.excludedRelations = const [],
    this.flattenKeys = const [],
    this.excludeColumn = const [],
  });

  Map<String, dynamic> toJson() => {
    "usePaginator": usePaginator,
    "getDataLengthPagitor": getDataLengthPagitor,
    "filterData": filterData,
    "key_name": keyName,
    "key_operator": keyOperator,
    "key_value": keyValue,
    "order_by": orderBy,
    "order_type": orderType,
    "showRelatedData": showRelatedData,
    "showTimeStamp": showTimeStamp,
    if (makeVisibleTimeStamp != null)
      "makeVisibleTimeStamp": makeVisibleTimeStamp,
    "page": page,
    "additionalRelations": additionalRelations,
    "excludedRelations": excludedRelations,
    "flatten_keys": flattenKeys,
    "excludeColumn": excludeColumn,
  };

  PracticalActivitiesLogRequestModel copyWith({
    bool? usePaginator,
    int? getDataLengthPagitor,
    bool? filterData,
    String? keyName,
    String? keyOperator,
    String? keyValue,
    String? orderBy,
    String? orderType,
    int? page,
    bool? showRelatedData,
    bool? showTimeStamp,
    String? makeVisibleTimeStamp,
    List<String>? additionalRelations,
    List<String>? excludedRelations,
    List<String>? flattenKeys,
    List<String>? excludeColumn,
  }) {
    return PracticalActivitiesLogRequestModel(
      usePaginator: usePaginator ?? this.usePaginator,
      getDataLengthPagitor: getDataLengthPagitor ?? this.getDataLengthPagitor,
      filterData: filterData ?? this.filterData,
      keyName: keyName ?? this.keyName,
      keyOperator: keyOperator ?? this.keyOperator,
      keyValue: keyValue ?? this.keyValue,
      orderBy: orderBy ?? this.orderBy,
      orderType: orderType ?? this.orderType,
      page: page ?? this.page,
      showRelatedData: showRelatedData ?? this.showRelatedData,
      showTimeStamp: showTimeStamp ?? this.showTimeStamp,
      makeVisibleTimeStamp: makeVisibleTimeStamp ?? this.makeVisibleTimeStamp,
      additionalRelations: additionalRelations ?? this.additionalRelations,
      excludedRelations: excludedRelations ?? this.excludedRelations,
      flattenKeys: flattenKeys ?? this.flattenKeys,
      excludeColumn: excludeColumn ?? this.excludeColumn,
    );
  }
}
