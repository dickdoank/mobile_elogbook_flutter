import 'package:hive/hive.dart';

part 'diagnosa_response_model.g.dart';

///Request
@HiveType(typeId: 1)
class Diagnosa {
  @HiveField(1)
  final List<Datum> data;
  @HiveField(2)
  final int dataCount;
  @HiveField(3)
  final int status;
  @HiveField(4)
  final String statusMessage;

  Diagnosa({
    required this.data,
    required this.dataCount,
    required this.status,
    required this.statusMessage,
  });

  Diagnosa copyWith({
    List<Datum>? data,
    int? dataCount,
    int? status,
    String? statusMessage,
  }) => Diagnosa(
    data: data ?? this.data,
    dataCount: dataCount ?? this.dataCount,
    status: status ?? this.status,
    statusMessage: statusMessage ?? this.statusMessage,
  );
}

@HiveType(typeId: 2)
class Datum {
  @HiveField(1)
  final String? code;
  @HiveField(2)
  final String? desc;
  @HiveField(3)
  final String? group;
  @HiveField(4)
  final int? id;
  @HiveField(5)
  final String? name;
  @HiveField(6)
  final String? type;

  Datum({this.code, this.desc, this.group, this.id, this.name, this.type});

  Datum copyWith({
    String? code,
    String? desc,
    String? group,
    int? id,
    String? name,
    String? type,
  }) => Datum(
    code: code ?? this.code,
    desc: desc ?? this.desc,
    group: group ?? this.group,
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
  );
}
