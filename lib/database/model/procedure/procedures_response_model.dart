import 'package:hive/hive.dart';

part 'procedures_response_model.g.dart';

///Request
@HiveType(typeId: 1)
class ProcedureResponse {
  @HiveField(1)
  final List<Datum> data;
  @HiveField(2)
  final int dataCount;
  @HiveField(3)
  final int status;
  @HiveField(4)
  final String statusMessage;

  ProcedureResponse({
    required this.data,
    required this.dataCount,
    required this.status,
    required this.statusMessage,
  });

  ProcedureResponse copyWith({
    List<Datum>? data,
    int? dataCount,
    int? status,
    String? statusMessage,
  }) => ProcedureResponse(
    data: data ?? this.data,
    dataCount: dataCount ?? this.dataCount,
    status: status ?? this.status,
    statusMessage: statusMessage ?? this.statusMessage,
  );
}

@HiveType(typeId: 2)
class Datum {
  @HiveField(1)
  final String deskripsi;
  @HiveField(2)
  final String groupId;
  @HiveField(3)
  final int id;
  @HiveField(4)
  final String nama;

  Datum({
    required this.deskripsi,
    required this.groupId,
    required this.id,
    required this.nama,
  });

  Datum copyWith({String? deskripsi, String? groupId, int? id, String? nama}) =>
      Datum(
        deskripsi: deskripsi ?? this.deskripsi,
        groupId: groupId ?? this.groupId,
        id: id ?? this.id,
        nama: nama ?? this.nama,
      );
}
