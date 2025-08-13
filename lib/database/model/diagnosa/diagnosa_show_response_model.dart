import 'package:hive/hive.dart';

part 'diagnosa_show_response_model.g.dart';

///Request
@HiveType(typeId: 1)
class DiagnosaShow {
  @HiveField(1)
  final Data data;
  @HiveField(2)
  final int status;
  @HiveField(3)
  final String statusMessage;

  DiagnosaShow({
    required this.data,
    required this.status,
    required this.statusMessage,
  });

  DiagnosaShow copyWith({Data? data, int? status, String? statusMessage}) =>
      DiagnosaShow(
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
  final String desc;
  @HiveField(3)
  final String group;
  @HiveField(4)
  final int id;
  @HiveField(5)
  final bool isDeletable;
  @HiveField(6)
  final String name;
  @HiveField(7)
  final String type;

  Data({
    required this.code,
    required this.desc,
    required this.group,
    required this.id,
    required this.isDeletable,
    required this.name,
    required this.type,
  });

  Data copyWith({
    String? code,
    String? desc,
    String? group,
    int? id,
    bool? isDeletable,
    String? name,
    String? type,
  }) => Data(
    code: code ?? this.code,
    desc: desc ?? this.desc,
    group: group ?? this.group,
    id: id ?? this.id,
    isDeletable: isDeletable ?? this.isDeletable,
    name: name ?? this.name,
    type: type ?? this.type,
  );
}
