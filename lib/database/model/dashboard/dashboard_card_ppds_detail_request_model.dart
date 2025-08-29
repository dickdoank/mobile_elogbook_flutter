import 'dart:convert';

class DashboardCardPpdsDetailRequestModel {
  final int setupId;

  DashboardCardPpdsDetailRequestModel({required this.setupId});

  Map<String, dynamic> toJson() => {"setup_id": setupId};
}
