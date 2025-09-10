class ResearchDetailRequestKonsulen {
  final int researchId;

  ResearchDetailRequestKonsulen({required this.researchId});

  Map<String, dynamic> toJson() => {
    "research_id": researchId,
    "research_slug": "",
    "showRelatedData": true,
    "is_deletable": false,
    "excludedRelations": [
      "mahasiswa",
      "konsulen",
      "history.statestatus",
      "history.status",
    ],
    "flatten_keys": [
      "mahasiswa.nama:agent_of_change_name",
      "konsulen.nama",
      "history.status.name:status_name",
      "history.statestatus.name:state",
    ],
    "excludeColumn": [
      "mahasiswa_id",
      "konsulen_id",
      "history.research_id",
      "history.status_id",
    ],
  };
}
