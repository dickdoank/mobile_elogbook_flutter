class ResearchResponseModel {
  final int status;
  final String statusMessage;
  final int dataCount;
  final List<ResearchDataModel> data;

  ResearchResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.data,
  });

  factory ResearchResponseModel.fromJson(Map<String, dynamic> json) {
    return ResearchResponseModel(
      status: json['status'] ?? 0,
      statusMessage: json['statusMessage'] ?? '',
      dataCount: json['dataCount'] ?? 0,
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => ResearchDataModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class ResearchDataModel {
  final int id;
  final String nama;
  final String? desc;
  final String? fileLink;
  final String inisiateDate;
  final String agentOfChangeName;
  final String konsulenNama;
  final String latestHistoryStatusName;
  final String latestHistoryStageStatusName;

  ResearchDataModel({
    required this.id,
    required this.nama,
    this.desc,
    this.fileLink,
    required this.inisiateDate,
    required this.agentOfChangeName,
    required this.konsulenNama,
    required this.latestHistoryStatusName,
    required this.latestHistoryStageStatusName,
  });

  factory ResearchDataModel.fromJson(Map<String, dynamic> json) {
    return ResearchDataModel(
      id: json['id'],
      nama: json['nama'] ?? '',
      desc: json['desc'],
      fileLink: json['file_link'],
      inisiateDate: json['inisiate_date'] ?? '',
      agentOfChangeName: json['agent_of_change_name'] ?? '',
      konsulenNama: json['konsulen_nama'] ?? '',
      latestHistoryStatusName: json['latest_history_status_name'] ?? '',
      latestHistoryStageStatusName:
          json['latest_history_stage_status_name'] ?? '',
    );
  }
}
