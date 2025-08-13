import 'package:hive/hive.dart';

part 'diagnosa_create_response_model.g.dart';

///Request
@HiveType(typeId: 1)
class DiagnosaCreateResponse {
  @HiveField(1)
  final Data data;
  @HiveField(2)
  final int status;
  @HiveField(3)
  final String statusMessage;

  DiagnosaCreateResponse({
    required this.data,
    required this.status,
    required this.statusMessage,
  });

  DiagnosaCreateResponse copyWith({
    Data? data,
    int? status,
    String? statusMessage,
  }) => DiagnosaCreateResponse(
    data: data ?? this.data,
    status: status ?? this.status,
    statusMessage: statusMessage ?? this.statusMessage,
  );
}

@HiveType(typeId: 2)
class Data {
  @HiveField(1)
  final String code;
  @HiveField(2)
  final String createdAt;
  @HiveField(3)
  final String desc;
  @HiveField(4)
  final String group;
  @HiveField(5)
  final int id;
  @HiveField(6)
  final String name;
  @HiveField(7)
  final String type;
  @HiveField(8)
  final String updatedAt;

  Data({
    required this.code,
    required this.createdAt,
    required this.desc,
    required this.group,
    required this.id,
    required this.name,
    required this.type,
    required this.updatedAt,
  });

  Data copyWith({
    String? code,
    String? createdAt,
    String? desc,
    String? group,
    int? id,
    String? name,
    String? type,
    String? updatedAt,
  }) => Data(
    code: code ?? this.code,
    createdAt: createdAt ?? this.createdAt,
    desc: desc ?? this.desc,
    group: group ?? this.group,
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
