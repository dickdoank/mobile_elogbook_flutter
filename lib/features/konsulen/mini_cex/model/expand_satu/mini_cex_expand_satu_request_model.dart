class MiniCexExpandSatuRequestModel {
  final String cardID;
  final String konsulenId;

  MiniCexExpandSatuRequestModel({
    required this.cardID,
    required this.konsulenId,
  });

  Map<String, dynamic> toJson() {
    return {
      "usePaginator": true,
      "getDataLengthPagitor": 3,
      "showRelatedData": true,
      "additionalRelations": ["ujian", "ujian.status"],
      "excludedRelations": [
        "universitas",
        "user",
        "praktiks",
        "pelatihan_mahasiswa",
        "praktik_ratings",
        "tingkat_semester",
      ],
      "filterData": true,
      "key_name":
          "pelatihanMahasiswa.konsulen_id|ujian.status_id|ujian.konsulen_id",
      "key_operator": "=|=|=",
      "key_value": "$konsulenId|$cardID|$konsulenId",
      "key_logic": "and|and|and",
      "order_by": "tahun_angkatan",
      "order_type": "desc",
      "flatten_keys": ["ujian.konsulen.nama:nama_konsulen"],
      "useNestedFilter": true,
      "nested_filter_name": "ujian.konsulen_id|ujian.status_id",
      "nested_filter_operator": "=|=",
      "nested_filter_value": "$konsulenId|$cardID",
      "nested_filter_logic": "and|and",
    };
  }
}
