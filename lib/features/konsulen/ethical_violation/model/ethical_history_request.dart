class EthicalHistoryRequestModel {
  final bool usePaginator;
  final int getDataLengthPagitor;
  final int page; // tambahkan page
  final bool filterData;
  final String keyName;
  final String keyOperator;
  final String keyValue;
  final bool showRelatedData;
  final List<String> additionalRelations;
  final List<String> excludedRelations;

  EthicalHistoryRequestModel({
    this.usePaginator = true,
    this.getDataLengthPagitor = 100,
    this.page = 1,
    this.filterData = true,
    this.keyName = "pelatihanMahasiswa.konsulen_id",
    this.keyOperator = "=",
    required this.keyValue,
    this.showRelatedData = true,
    this.additionalRelations = const [
      "mahasiswa.tingkat_semester",
      "konsulen.user",
    ],
    this.excludedRelations = const ["pelatihanMahasiswa", "konsulen"],
  });

  Map<String, dynamic> toJson() {
    return {
      "usePaginator": usePaginator,
      "getDataLengthPagitor": getDataLengthPagitor,
      "page": page,
      "filterData": filterData,
      "key_name": keyName,
      "key_operator": keyOperator,
      "key_value": keyValue,
      "showRelatedData": showRelatedData,
      "additionalRelations": additionalRelations,
      "excludedRelations": excludedRelations,
    };
  }
}

// class EthicalHistoryRequestModel {
//   final bool usePaginator;
//   final int getDataLengthPagitor;
//   final bool filterData;
//   final String keyName;
//   final String keyOperator;
//   final String keyValue;
//   final bool showRelatedData;
//   final List<String> additionalRelations;
//   final List<String> excludedRelations;

//   EthicalHistoryRequestModel({
//     this.usePaginator = true,
//     this.getDataLengthPagitor = 10,
//     this.filterData = true,
//     this.keyName = "pelatihanMahasiswa.konsulen_id",
//     this.keyOperator = "=",
//     required this.keyValue,
//     this.showRelatedData = true,
//     this.additionalRelations = const [
//       "mahasiswa.tingkat_semester",
//       "konsulen.user",
//     ],
//     this.excludedRelations = const ["pelatihanMahasiswa", "konsulen"],
//   });

//   Map<String, dynamic> toJson() {
//     return {
//       "usePaginator": usePaginator,
//       "getDataLengthPagitor": getDataLengthPagitor,
//       "filterData": filterData,
//       "key_name": keyName,
//       "key_operator": keyOperator,
//       "key_value": keyValue,
//       "showRelatedData": showRelatedData,
//       "additionalRelations": additionalRelations,
//       "excludedRelations": excludedRelations,
//     };
//   }
// }
