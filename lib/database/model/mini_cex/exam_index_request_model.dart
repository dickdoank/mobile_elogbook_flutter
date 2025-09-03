/// SIMPLE: Request model untuk list Mini-CEX
class ExamIndexRequestModel {
  // paginator
  final bool usePaginator;
  final int? getDataLengthPagitor; // page size
  final int? page;

  // kalau backend butuh flag khusus pakai mahasiswa_id tersimpan

  // ordering
  final String? orderBy; // contoh: "id"
  final String? orderType; // "asc" / "desc"

  // filtering (pakai pipe '|' kalau lebih dari satu kondisi)
  final bool filterData;
  final String? keyName; // contoh: "mahasiswa_id|status.id"
  final String? keyOperator; // contoh: "=|="
  final String? keyValue; // contoh: "5|21"
  final String? keyLogic; // contoh: "and" (atau "and|or|or")

  // relations
  final bool showRelatedData;
  final List<String>? additionalRelations;
  final List<String>? excludedRelations;

  // NEW: flatten keys (snake_case sesuai BE)
  final List<String>? flattenKeys;

  const ExamIndexRequestModel({
    this.usePaginator = false,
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

    this.flattenKeys,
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

    "flatten_keys": flattenKeys,
  };
}
