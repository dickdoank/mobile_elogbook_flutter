class DashboardCardPpdsDetailRequestModel {
  final int setupId;
  final bool showHistory;
  final int historySize;
  final int? filterHistoryId; // opsional

  DashboardCardPpdsDetailRequestModel({
    required this.setupId,
    this.showHistory = true,
    this.historySize = 10,
    this.filterHistoryId,
  });

  Map<String, dynamic> toJson() {
    return {
      "setup_id": setupId,
      "showHistory": showHistory,
      "historySize": historySize,
      if (filterHistoryId != null) "filterHistoryId": filterHistoryId,
    };
  }
}
