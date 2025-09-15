// resident_request.dart
class ResidentRequestKonsulen {
  final int konsulenId;
  final bool usePaginator;
  final int getDataLengthPagitor;

  ResidentRequestKonsulen({
    required this.konsulenId,
    this.usePaginator = false,
    this.getDataLengthPagitor = 20,
  });

  Map<String, dynamic> toJson() {
    return {
      "usePaginator": usePaginator,
      "getDataLengthPagitor": getDataLengthPagitor,
      "showRelatedData": false,
      "additionalRelations": [
        "praktiks.tindakan",
        "pelatihans.praktik",
        "pelatihans.praktik.logKegiatanPraktik",
        "pelatihans.praktik.logKegiatanPraktik.status",
      ],
      "excludedRelations": [
        "universitas",
        "user",
        "praktiks",
        "pelatihan_mahasiswa",
        "praktik_ratings",
        "tingkat_semester",
        "praktik_ratings",
      ],
      "showTimeStamp": true,
      "makeVisibleTimeStamp": "updated_at",
      "filterData": true,
      "key_name": "pelatihanMahasiswa.konsulen_id|nama",
      "key_operator": "=|like",
      "key_value": "$konsulenId|",
      "key_logic": "and|and",
      "order_by": "tahun_angkatan",
      "order_type": "desc",
    };
  }
}
