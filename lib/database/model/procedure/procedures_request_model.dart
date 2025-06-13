class ProcedureRequestModel {
  bool usePaginator;
  int getDataLengthPagitor;
  bool showRelatedData;
  bool showTimeStamp;
  String makeVisibleTimeStamp;
  String orderBy;
  String orderType;

  ProcedureRequestModel({
    this.usePaginator = false,
    this.getDataLengthPagitor = 50,
    this.showRelatedData = false,
    this.showTimeStamp = false,
    this.makeVisibleTimeStamp = "updated_at",
    this.orderBy = "nama",
    this.orderType = "asc",
  });

  Map<String, dynamic> toJson() {
    return {
      'usePaginator': usePaginator,
      'getDataLengthPagitor': getDataLengthPagitor,
      'showRelatedData': showRelatedData,
      'showTimeStamp': showTimeStamp,
      'makeVisibleTimeStamp': makeVisibleTimeStamp,
      'order_by': orderBy,
      'order_type': orderType,
    };
  }
}
