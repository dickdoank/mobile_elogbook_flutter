class MiniCexLogDetailRequestModel {
  final String? slug;
  final bool showRelatedData;
  final List<String>? additionalRelations;

  MiniCexLogDetailRequestModel({
    this.slug,
    this.showRelatedData = true,
    this.additionalRelations,
  });

  Map<String, dynamic> toJson() => {
    if (slug != null) "slug": slug,
    "showRelatedData": showRelatedData,
    "additionalRelations": additionalRelations,
  };
}
