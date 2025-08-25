/// SIMPLE: Request model untuk list Mini-CEX
class ExamIndexRequestModel {
  // paginator
  final bool usePaginator;
  final int? getDataLengthPagitor; // page size
  final int? page;
  final bool useUserId; // <-- tambahin
  final bool useMhsId;

  // ordering
  final String? orderBy; // "id"
  final String? orderType; // "asc" / "desc"

  // filtering
  final bool filterData;
  final String? keyName; // contoh: "konsulen.user.id"
  final String? keyOperator; // contoh: "="
  final String? keyValue; // contoh: "107"
  final String? keyLogic; // contoh: "and"

  // relations
  final bool showRelatedData;
  final List<String>? additionalRelations;
  final List<String>? excludedRelations;

  const ExamIndexRequestModel({
    this.usePaginator = true,
    this.useUserId = false, // default false
    this.useMhsId = false,
    this.getDataLengthPagitor,
    this.page,
    this.orderBy,
    this.orderType,
    this.filterData = true,
    this.keyName,
    this.keyOperator,
    this.keyValue,
    this.keyLogic,
    this.showRelatedData = true,
    this.additionalRelations,
    this.excludedRelations,
  });

  Map<String, dynamic> toJson() => {
    "usePaginator": usePaginator,
    "getDataLengthPagitor": getDataLengthPagitor,
    "page": page,
    "order_by": orderBy,
    "order_type": orderType,
    "filterData": filterData,
    "key_name": keyName,
    "key_operator": keyOperator,
    "key_value": keyValue,
    "key_logic": keyLogic,
    "showRelatedData": showRelatedData,
    "additionalRelations": additionalRelations,
    "excludedRelations": excludedRelations,
    "useUserId": useUserId, // <-- flag khusus
    "useMhsId": useMhsId,
  };
}
