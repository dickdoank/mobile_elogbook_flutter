// lib/database/model/research/research_detail_request_model.dart

class ResearchDetailRequestModel {
  final String? researchSlug;
  final bool showRelatedData;
  final bool? isDeletable;
  final List<String> excludedRelations;
  final List<String> flattenKeys;
  final List<String> excludeColumn;

  ResearchDetailRequestModel({
    this.researchSlug,
    this.showRelatedData = true,
    this.isDeletable,
    this.excludedRelations = const [],
    this.flattenKeys = const [],
    this.excludeColumn = const [],
  });

  factory ResearchDetailRequestModel.fromJson(Map<String, dynamic> json) {
    return ResearchDetailRequestModel(
      researchSlug: json['research_slug'],
      showRelatedData: json['showRelatedData'] ?? true,
      isDeletable: json['is_deletable'],
      excludedRelations: List<String>.from(json['excludedRelations'] ?? []),
      flattenKeys: List<String>.from(json['flatten_keys'] ?? []),
      excludeColumn: List<String>.from(json['excludeColumn'] ?? []),
    );
  }

  Map<String, dynamic> toJson() => {
    if (researchSlug != null) 'research_slug': researchSlug,
    'showRelatedData': showRelatedData,
    if (isDeletable != null) 'is_deletable': isDeletable,
    'excludedRelations': excludedRelations,
    'flatten_keys': flattenKeys,
    'excludeColumn': excludeColumn,
  };
}
