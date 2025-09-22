class MiniCexDetailKonsulenRequestModel {
  final String slug;
  final List<String> additionalRelations;
  final List<String> excludedRelations;
  final List<String> flattenKeys;

  MiniCexDetailKonsulenRequestModel({
    required this.slug,
    required this.additionalRelations,
    required this.excludedRelations,
    required this.flattenKeys,
  });

  Map<String, dynamic> toJson() {
    return {
      "slug": slug,
      "additionalRelations": additionalRelations,
      "excludedRelations": excludedRelations,
      "flatten_keys": flattenKeys,
    };
  }
}
