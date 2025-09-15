class UpdateHistoryResearchRequestModel {
  final int historyId;
  final int stepStatusId;
  final String tanggalWaktu; // format: "yyyy-MM-dd HH:mm:ss"
  final String? desc;
  final String? fileLink; // opsional
  final String? method; // biasanya "_method": "PUT" (opsional)

  UpdateHistoryResearchRequestModel({
    required this.historyId,
    required this.stepStatusId,
    required this.tanggalWaktu,
    this.desc,
    this.fileLink,
    this.method, // isi "PUT" jika perlu override method
  });

  factory UpdateHistoryResearchRequestModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return UpdateHistoryResearchRequestModel(
      historyId: json['history_id'] as int,
      stepStatusId: json['step_status_id'] as int,
      tanggalWaktu: json['tanggal_waktu'] as String,
      desc: json['desc'] as String?,
      fileLink: json['file_link'] as String?,
      method: json['_method'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'history_id': historyId,
      'step_status_id': stepStatusId,
      'tanggal_waktu': tanggalWaktu,
      if (desc != null) 'desc': desc,
      if (fileLink != null) 'file_link': fileLink,
      if (method != null) '_method': method,
    };
  }

  UpdateHistoryResearchRequestModel copyWith({
    int? historyId,
    int? stepStatusId,
    String? tanggalWaktu,
    String? desc,
    String? fileLink,
    String? method,
  }) {
    return UpdateHistoryResearchRequestModel(
      historyId: historyId ?? this.historyId,
      stepStatusId: stepStatusId ?? this.stepStatusId,
      tanggalWaktu: tanggalWaktu ?? this.tanggalWaktu,
      desc: desc ?? this.desc,
      fileLink: fileLink ?? this.fileLink,
      method: method ?? this.method,
    );
  }
}
