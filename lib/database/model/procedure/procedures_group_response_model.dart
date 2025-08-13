import 'package:hive/hive.dart';

part 'procedures_group_response_model.g.dart';

///Request
@HiveType(typeId: 1)
class ProcedureGroupResponse {
  @HiveField(1)
  final List<Datum> data;
  @HiveField(2)
  final int dataCount;
  @HiveField(3)
  final int status;
  @HiveField(4)
  final String statusMessage;

  ProcedureGroupResponse({
    required this.data,
    required this.dataCount,
    required this.status,
    required this.statusMessage,
  });

  ProcedureGroupResponse copyWith({
    List<Datum>? data,
    int? dataCount,
    int? status,
    String? statusMessage,
  }) => ProcedureGroupResponse(
    data: data ?? this.data,
    dataCount: dataCount ?? this.dataCount,
    status: status ?? this.status,
    statusMessage: statusMessage ?? this.statusMessage,
  );
}

@HiveType(typeId: 2)
class Datum {
  @HiveField(1)
  final String desc;
  @HiveField(2)
  final int id;
  @HiveField(3)
  final String image;
  @HiveField(4)
  final String nama;
  @HiveField(5)
  final List<Tindakan> tindakan;

  Datum({
    required this.desc,
    required this.id,
    required this.image,
    required this.nama,
    required this.tindakan,
  });

  Datum copyWith({
    String? desc,
    int? id,
    String? image,
    String? nama,
    List<Tindakan>? tindakan,
  }) => Datum(
    desc: desc ?? this.desc,
    id: id ?? this.id,
    image: image ?? this.image,
    nama: nama ?? this.nama,
    tindakan: tindakan ?? this.tindakan,
  );
}

@HiveType(typeId: 3)
class Tindakan {
  @HiveField(1)
  final String deskripsi;
  @HiveField(2)
  final String groupId;
  @HiveField(3)
  final int id;
  @HiveField(4)
  final String nama;

  Tindakan({
    required this.deskripsi,
    required this.groupId,
    required this.id,
    required this.nama,
  });

  Tindakan copyWith({
    String? deskripsi,
    String? groupId,
    int? id,
    String? nama,
  }) => Tindakan(
    deskripsi: deskripsi ?? this.deskripsi,
    groupId: groupId ?? this.groupId,
    id: id ?? this.id,
    nama: nama ?? this.nama,
  );
}
