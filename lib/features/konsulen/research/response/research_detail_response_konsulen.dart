class ResearchDetailResponseKonsulen {
  final int id;
  final String nama;
  final String? desc;
  final String? fileLink;
  final String inisiateDate;
  final String agentOfChangeName;
  final String konsulenNama;
  final List<ResearchHistoryKonsulen> history;

  ResearchDetailResponseKonsulen({
    required this.id,
    required this.nama,
    this.desc,
    this.fileLink,
    required this.inisiateDate,
    required this.agentOfChangeName,
    required this.konsulenNama,
    required this.history,
  });

  factory ResearchDetailResponseKonsulen.fromJson(Map<String, dynamic> json) {
    return ResearchDetailResponseKonsulen(
      id: json['id'],
      nama: json['nama'],
      desc: json['desc'],
      fileLink: json['file_link'],
      inisiateDate: json['inisiate_date'],
      agentOfChangeName: json['agent_of_change_name'],
      konsulenNama: json['konsulen_nama'],
      history:
          (json['history'] as List<dynamic>)
              .map((e) => ResearchHistoryKonsulen.fromJson(e))
              .toList(),
    );
  }
}

class ResearchHistoryKonsulen {
  final int id;
  final String stateStatusId;
  final String? desc;
  final String? tanggalWaktu;
  final String statusName;
  final String state;

  ResearchHistoryKonsulen({
    required this.id,
    required this.stateStatusId,
    this.desc,
    this.tanggalWaktu,
    required this.statusName,
    required this.state,
  });

  factory ResearchHistoryKonsulen.fromJson(Map<String, dynamic> json) {
    return ResearchHistoryKonsulen(
      id: json['id'],
      stateStatusId: json['state_status_id'],
      desc: json['desc'],
      tanggalWaktu: json['tanggal_waktu'],
      statusName: json['status_name'],
      state: json['state'],
    );
  }
}
