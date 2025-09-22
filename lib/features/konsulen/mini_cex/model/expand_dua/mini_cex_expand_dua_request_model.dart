class MiniCexExpandDuaRequestModel {
  final int ujianId;
  final String slug;

  MiniCexExpandDuaRequestModel({required this.ujianId, required this.slug});

  Map<String, dynamic> toJson() {
    return {
      "ujian_id": ujianId,
      "slug": slug,
      "showRelatedData": true,
      "additionalRelations": [
        "levelOfComplexity.rate",
        "satisfying.rate",
        "pasien.type",
        "penilaian.nilai",
        "penilaian.itemPenilaian",
      ],
    };
  }
}
