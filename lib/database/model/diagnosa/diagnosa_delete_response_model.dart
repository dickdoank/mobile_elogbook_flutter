import 'package:hive/hive.dart';

part 'diagnosa_delete_response_model.g.dart';

///Request
@HiveType(typeId: 1)
class DiagnosaDeleteResponse {
  @HiveField(1)
  final List<String> data;
  @HiveField(2)
  final int dataCount;
  @HiveField(3)
  final int status;
  @HiveField(4)
  final String statusMessage;

  DiagnosaDeleteResponse({
    required this.data,
    required this.dataCount,
    required this.status,
    required this.statusMessage,
  });

  DiagnosaDeleteResponse copyWith({
    List<String>? data,
    int? dataCount,
    int? status,
    String? statusMessage,
  }) => DiagnosaDeleteResponse(
    data: data ?? this.data,
    dataCount: dataCount ?? this.dataCount,
    status: status ?? this.status,
    statusMessage: statusMessage ?? this.statusMessage,
  );
}
