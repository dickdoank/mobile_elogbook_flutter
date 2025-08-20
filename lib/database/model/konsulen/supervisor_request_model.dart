// To parse this JSON data, do
//
//     final supervisorRequestModel = supervisorRequestModelFromJson(jsonString);

import 'package:hive/hive.dart';
import 'dart:convert';

part 'supervisor_request_model.g.dart';

SupervisorRequestModel supervisorRequestModelFromJson(String str) =>
    SupervisorRequestModel.fromJson(json.decode(str));

String supervisorRequestModelToJson(SupervisorRequestModel data) =>
    json.encode(data.toJson());

///Request
@HiveType(typeId: 1)
class SupervisorRequestModel {
  @HiveField(1)
  bool filterData;
  @HiveField(2)
  int getDataLengthPagitor;
  @HiveField(3)
  String keyName;
  @HiveField(4)
  String keyOperator;
  @HiveField(5)
  String keyValue;
  @HiveField(6)
  String makeVisibleTimeStamp;
  @HiveField(7)
  String orderBy;
  @HiveField(8)
  String orderType;
  @HiveField(9)
  bool showRelatedData;
  @HiveField(10)
  bool showTimeStamp;
  @HiveField(11)
  bool usePaginator;

  SupervisorRequestModel({
    this.filterData = true,
    this.getDataLengthPagitor = 5,
    this.keyName = 'rumahSakits.id',
    this.keyOperator = '=',
    this.keyValue = '7',
    this.makeVisibleTimeStamp = 'updated_at',
    this.orderBy = 'id',
    this.orderType = 'asc',
    this.showRelatedData = false,
    this.showTimeStamp = true,
    this.usePaginator = false,
  });

  SupervisorRequestModel copyWith({
    bool? filterData,
    int? getDataLengthPagitor,
    String? keyName,
    String? keyOperator,
    String? keyValue,
    String? makeVisibleTimeStamp,
    String? orderBy,
    String? orderType,
    bool? showRelatedData,
    bool? showTimeStamp,
    bool? usePaginator,
  }) => SupervisorRequestModel(
    filterData: filterData ?? this.filterData,
    getDataLengthPagitor: getDataLengthPagitor ?? this.getDataLengthPagitor,
    keyName: keyName ?? this.keyName,
    keyOperator: keyOperator ?? this.keyOperator,
    keyValue: keyValue ?? this.keyValue,
    makeVisibleTimeStamp: makeVisibleTimeStamp ?? this.makeVisibleTimeStamp,
    orderBy: orderBy ?? this.orderBy,
    orderType: orderType ?? this.orderType,
    showRelatedData: showRelatedData ?? this.showRelatedData,
    showTimeStamp: showTimeStamp ?? this.showTimeStamp,
    usePaginator: usePaginator ?? this.usePaginator,
  );

  factory SupervisorRequestModel.fromJson(Map<String, dynamic> json) =>
      SupervisorRequestModel(
        filterData: json["filterData"],
        getDataLengthPagitor: json["getDataLengthPagitor"],
        keyName: json["key_name"],
        keyOperator: json["key_operator"],
        keyValue: json["key_value"],
        makeVisibleTimeStamp: json["makeVisibleTimeStamp"],
        orderBy: json["order_by"],
        orderType: json["order_type"],
        showRelatedData: json["showRelatedData"],
        showTimeStamp: json["showTimeStamp"],
        usePaginator: json["usePaginator"],
      );

  Map<String, dynamic> toJson() => {
    "filterData": filterData,
    "getDataLengthPagitor": getDataLengthPagitor,
    "key_name": keyName,
    "key_operator": keyOperator,
    "key_value": keyValue,
    "makeVisibleTimeStamp": makeVisibleTimeStamp,
    "order_by": orderBy,
    "order_type": orderType,
    "showRelatedData": showRelatedData,
    "showTimeStamp": showTimeStamp,
    "usePaginator": usePaginator,
  };
}
