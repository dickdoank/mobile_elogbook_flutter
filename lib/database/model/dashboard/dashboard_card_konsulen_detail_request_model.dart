class DashboardCardKonsulenDetailRequestModel {
  final int setupId;
  final bool showHistory;
  final int historySize;
  final int filterHistoryId;

  DashboardCardKonsulenDetailRequestModel({
    required this.setupId,
    this.showHistory = true,
    this.historySize = 10,
    this.filterHistoryId = 0,
  });

  Map<String, dynamic> toJson() => {
    "setup_id": setupId,
    "showHistory": showHistory,
    "historySize": historySize,
    "filterHistoryId": filterHistoryId,
  };
}
