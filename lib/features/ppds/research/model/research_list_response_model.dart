class ResearchListResponseModel {
  final int status;
  final String statusMessage;
  final int dataCount;
  final Meta meta;
  final List<ResearchListData> data;

  ResearchListResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.meta,
    required this.data,
  });

  factory ResearchListResponseModel.fromJson(Map<String, dynamic> json) {
    return ResearchListResponseModel(
      status: json["status"] ?? 0,
      statusMessage: json["statusMessage"] ?? '',
      dataCount: json["dataCount"] ?? 0,
      meta: Meta.fromJson(json["meta"] ?? {}),
      data:
          (json["data"] as List<dynamic>? ?? [])
              .map((x) => ResearchListData.fromJson(x))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "meta": meta.toJson(),
    "data": data.map((x) => x.toJson()).toList(),
  };

  /// Empty safe instance
  factory ResearchListResponseModel.empty() => ResearchListResponseModel(
    status: 0,
    statusMessage: '',
    dataCount: 0,
    meta: Meta.empty(),
    data: const [],
  );
}

class ResearchListData {
  final int id;
  final String nama;
  final String slug;
  final String? desc;
  final String? fileLink;
  final DateTime inisiateDate;
  final String agentOfChangeName;
  final String konsulenNama;
  final String latestHistoryStatusName;
  final String latestHistoryStageStatusName;

  ResearchListData({
    required this.id,
    required this.nama,
    required this.slug,
    this.desc,
    this.fileLink,
    required this.inisiateDate,
    required this.agentOfChangeName,
    required this.konsulenNama,
    required this.latestHistoryStatusName,
    required this.latestHistoryStageStatusName,
  });

  factory ResearchListData.fromJson(Map<String, dynamic> json) {
    return ResearchListData(
      id: json["id"] ?? 0,
      nama: json["nama"] ?? '',
      slug: json["slug"] ?? '',
      desc: json["desc"]?.toString(),
      fileLink: json["file_link"]?.toString(),
      inisiateDate:
          DateTime.tryParse(json["inisiate_date"] ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      agentOfChangeName: json["agent_of_change_name"] ?? '',
      konsulenNama: json["konsulen_nama"] ?? '',
      latestHistoryStatusName: json["latest_history_status_name"] ?? '',
      latestHistoryStageStatusName:
          json["latest_history_stage_status_name"] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "slug": slug,
    "desc": desc,
    "file_link": fileLink,
    "inisiate_date": inisiateDate.toIso8601String(),
    "agent_of_change_name": agentOfChangeName,
    "konsulen_nama": konsulenNama,
    "latest_history_status_name": latestHistoryStatusName,
    "latest_history_stage_status_name": latestHistoryStageStatusName,
  };

  /// Empty safe instance
  factory ResearchListData.empty() => ResearchListData(
    id: 0,
    nama: '',
    slug: '',
    desc: null,
    fileLink: null,
    inisiateDate: DateTime.fromMillisecondsSinceEpoch(0),
    agentOfChangeName: '',
    konsulenNama: '',
    latestHistoryStatusName: '',
    latestHistoryStageStatusName: '',
  );
}

class Meta {
  final int currentPage;
  final int totalPages;
  final int perPage;
  final int totalCount;
  final String? nextPageUrl;
  final String? prevPageUrl;
  final String? firstPageUrl;
  final String? lastPageUrl;
  final List<PageLink> pageLinks;

  Meta({
    required this.currentPage,
    required this.totalPages,
    required this.perPage,
    required this.totalCount,
    this.nextPageUrl,
    this.prevPageUrl,
    this.firstPageUrl,
    this.lastPageUrl,
    required this.pageLinks,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    currentPage: json["current_page"] ?? 0,
    totalPages: json["total_pages"] ?? 0,
    perPage: json["per_page"] ?? 0,
    totalCount: json["total_count"] ?? 0,
    nextPageUrl: json["next_page_url"]?.toString(),
    prevPageUrl: json["prev_page_url"]?.toString(),
    firstPageUrl: json["first_page_url"]?.toString(),
    lastPageUrl: json["last_page_url"]?.toString(),
    pageLinks:
        (json["page_links"] as List<dynamic>? ?? [])
            .map((e) => PageLink.fromJson(e))
            .toList(),
  );

  Map<String, dynamic> toJson() => {
    "current_page": currentPage,
    "total_pages": totalPages,
    "per_page": perPage,
    "total_count": totalCount,
    "next_page_url": nextPageUrl,
    "prev_page_url": prevPageUrl,
    "first_page_url": firstPageUrl,
    "last_page_url": lastPageUrl,
    "page_links": pageLinks.map((e) => e.toJson()).toList(),
  };

  /// Empty safe instance
  factory Meta.empty() => Meta(
    currentPage: 0,
    totalPages: 0,
    perPage: 0,
    totalCount: 0,
    nextPageUrl: null,
    prevPageUrl: null,
    firstPageUrl: null,
    lastPageUrl: null,
    pageLinks: const [],
  );
}

class PageLink {
  final int page;
  final String url;

  PageLink({required this.page, required this.url});

  factory PageLink.fromJson(Map<String, dynamic> json) =>
      PageLink(page: json["page"] ?? 0, url: json["url"] ?? '');

  Map<String, dynamic> toJson() => {"page": page, "url": url};

  /// Empty safe instance
  factory PageLink.empty() => PageLink(page: 0, url: '');
}
