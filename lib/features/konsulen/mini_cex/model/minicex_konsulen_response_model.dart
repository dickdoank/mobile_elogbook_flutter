import 'package:equatable/equatable.dart';

class MiniCekKonsulenResponseModel extends Equatable {
  final int status;
  final String statusMessage;
  final int dataCount;
  final List<MiniCekKonsulenStatusData> data;

  const MiniCekKonsulenResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.data,
  });

  factory MiniCekKonsulenResponseModel.fromJson(Map<String, dynamic> json) {
    return MiniCekKonsulenResponseModel(
      status: json['status'] ?? 0,
      statusMessage: json['statusMessage'] ?? '',
      dataCount: json['dataCount'] ?? 0,
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => MiniCekKonsulenStatusData.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "statusMessage": statusMessage,
      "dataCount": dataCount,
      "data": data.map((e) => e.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [status, statusMessage, dataCount, data];
}

class MiniCekKonsulenStatusData extends Equatable {
  final int id;
  final String type;
  final String category;
  final String name;
  final String desc;

  const MiniCekKonsulenStatusData({
    required this.id,
    required this.type,
    required this.category,
    required this.name,
    required this.desc,
  });

  factory MiniCekKonsulenStatusData.fromJson(Map<String, dynamic> json) {
    return MiniCekKonsulenStatusData(
      id: json['id'] ?? 0,
      type: json['type'] ?? '',
      category: json['category'] ?? '',
      name: json['name'] ?? '',
      desc: json['desc'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "type": type,
      "category": category,
      "name": name,
      "desc": desc,
    };
  }

  @override
  List<Object?> get props => [id, type, category, name, desc];
}
