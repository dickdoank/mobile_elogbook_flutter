class EthicalViolationRequestModel {
  final bool usePaginator;
  final int getDataLengthPagitor;
  final int page; // tambahkan page
  final bool showRelatedData;
  final List<String> additionalRelations;
  final List<String> excludedRelations;
  final bool filterData;
  final String keyName;
  final String keyOperator;
  final String keyValue;
  final String keyLogic;
  final String orderBy;
  final String orderType;
  final List<String> flattenKeys;

  EthicalViolationRequestModel({
    this.usePaginator = true,
    this.getDataLengthPagitor = 100,
    this.page = 1,
    this.showRelatedData = true,
    this.additionalRelations = const ["ujian", "ujian.status"],
    this.excludedRelations = const [
      "universitas",
      "user",
      "praktiks",
      "pelatihan_mahasiswa",
      "praktik_ratings",
      "tingkat_semester",
      "ujian.konsulen",
      "level_of_complexity_ujian",
    ],
    this.filterData = true,
    this.keyName = "pelatihanMahasiswa.konsulen_id",
    this.keyOperator = "=",
    required this.keyValue,
    this.keyLogic = "and",
    this.orderBy = "tahun_angkatan",
    this.orderType = "desc",
    this.flattenKeys = const ["ujian.konsulen.nama:nama_konsulen"],
  });

  Map<String, dynamic> toJson() {
    return {
      "usePaginator": usePaginator,
      "getDataLengthPagitor": getDataLengthPagitor,
      "page": page,
      "showRelatedData": showRelatedData,
      "additionalRelations": additionalRelations,
      "excludedRelations": excludedRelations,
      "filterData": filterData,
      "key_name": keyName,
      "key_operator": keyOperator,
      "key_value": keyValue,
      "key_logic": keyLogic,
      "order_by": orderBy,
      "order_type": orderType,
      "flatten_keys": flattenKeys,
    };
  }
}

// class EthicalViolationRequestModel {
//   final bool usePaginator;
//   final int getDataLengthPagitor;
//   final bool showRelatedData;
//   final List<String> additionalRelations;
//   final List<String> excludedRelations;
//   final bool filterData;
//   final String keyName;
//   final String keyOperator;
//   final String keyValue;
//   final String keyLogic;
//   final String orderBy;
//   final String orderType;
//   final List<String> flattenKeys;

//   EthicalViolationRequestModel({
//     this.usePaginator = true,
//     this.getDataLengthPagitor = 10,
//     this.showRelatedData = true,
//     this.additionalRelations = const ["ujian", "ujian.status"],
//     this.excludedRelations = const [
//       "universitas",
//       "user",
//       "praktiks",
//       "pelatihan_mahasiswa",
//       "praktik_ratings",
//       "tingkat_semester",
//       "ujian.konsulen",
//       "level_of_complexity_ujian",
//     ],
//     this.filterData = true,
//     this.keyName = "pelatihanMahasiswa.konsulen_id",
//     this.keyOperator = "=",
//     required this.keyValue,
//     this.keyLogic = "and",
//     this.orderBy = "tahun_angkatan",
//     this.orderType = "desc",
//     this.flattenKeys = const ["ujian.konsulen.nama:nama_konsulen"],
//   });

//   Map<String, dynamic> toJson() {
//     return {
//       "usePaginator": usePaginator,
//       "getDataLengthPagitor": getDataLengthPagitor,
//       "showRelatedData": showRelatedData,
//       "additionalRelations": additionalRelations,
//       "excludedRelations": excludedRelations,
//       "filterData": filterData,
//       "key_name": keyName,
//       "key_operator": keyOperator,
//       "key_value": keyValue,
//       "key_logic": keyLogic,
//       "order_by": orderBy,
//       "order_type": orderType,
//       "flatten_keys": flattenKeys,
//     };
//   }
// }
