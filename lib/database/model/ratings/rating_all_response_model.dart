import 'package:hive/hive.dart';

part 'rating_all_response_model.g.dart';

///Request
@HiveType(typeId: 1)
class RatingsResponse {
  @HiveField(1)
  final List<Datum> data;
  @HiveField(2)
  final int dataCount;
  @HiveField(3)
  final int status;
  @HiveField(4)
  final String statusMessage;

  RatingsResponse({
    required this.data,
    required this.dataCount,
    required this.status,
    required this.statusMessage,
  });

  RatingsResponse copyWith({
    List<Datum>? data,
    int? dataCount,
    int? status,
    String? statusMessage,
  }) => RatingsResponse(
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
  final String groub;
  @HiveField(3)
  final int id;
  @HiveField(4)
  final dynamic logKegiatanPraktik;
  @HiveField(5)
  final String name;
  @HiveField(6)
  final String order;
  @HiveField(7)
  final dynamic romawiGrader;
  @HiveField(8)
  final String type;
  @HiveField(9)
  final String updatedAt;

  Datum({
    required this.desc,
    required this.groub,
    required this.id,
    required this.logKegiatanPraktik,
    required this.name,
    required this.order,
    required this.romawiGrader,
    required this.type,
    required this.updatedAt,
  });

  Datum copyWith({
    String? desc,
    String? groub,
    int? id,
    dynamic logKegiatanPraktik,
    String? name,
    String? order,
    dynamic romawiGrader,
    String? type,
    String? updatedAt,
  }) => Datum(
    desc: desc ?? this.desc,
    groub: groub ?? this.groub,
    id: id ?? this.id,
    logKegiatanPraktik: logKegiatanPraktik ?? this.logKegiatanPraktik,
    name: name ?? this.name,
    order: order ?? this.order,
    romawiGrader: romawiGrader ?? this.romawiGrader,
    type: type ?? this.type,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
