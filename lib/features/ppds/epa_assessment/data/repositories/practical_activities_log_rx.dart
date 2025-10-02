// lib/features/ppds/log_praktik/data/repositories/log_praktik_rx.dart
import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/database/model/epa_assesment/practical_activities_log_request_model.dart';
import 'package:urolog/features/ppds/epa_assessment/data/services/practical_activities_log_api.dart';
import 'package:urolog/features/ppds/epa_assessment/model/practical_activities_log_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class PracticalActivitiesLogRx
    extends RxResponseInt<PracticalActivitiesLogResponseModel> {
  final _api = PracticalActivitiesLogApi.instance;

  PracticalActivitiesLogRx({required super.empty, required super.dataFetcher});

  ValueStream<PracticalActivitiesLogResponseModel> get stream =>
      dataFetcher.stream;

  /// Panggilan utama — param disesuaikan dengan request kamu
  Future<PracticalActivitiesLogResponseModel> call({
    // core
    bool usePaginator = true,
    int getDataLengthPagitor = 10,
    bool filterData = true,

    // filter
    required String keyName, // ex: "mahasiswaPraktik.mahasiswa.id|status.id"
    required String keyOperator, // ex: "=|="
    required String keyValue, // ex: "5|7"
    // order & page
    String orderBy = 'tanggal_waktu_log',
    String orderType = 'desc',
    int page = 1,

    // options
    bool showRelatedData = true,
    bool showTimeStamp = false,
    String? makeVisibleTimeStamp,

    // relations/shape
    List<String> additionalRelations = const [],
    List<String> excludedRelations = const [],
    List<String> flattenKeys = const [],
    List<String> excludeColumn = const [],
  }) async {
    try {
      final req = PracticalActivitiesLogRequestModel(
        usePaginator: usePaginator,
        getDataLengthPagitor: getDataLengthPagitor,
        filterData: filterData,
        keyName: keyName,
        keyOperator: keyOperator,
        keyValue: keyValue,
        orderBy: orderBy,
        orderType: orderType,
        page: page,
        showRelatedData: showRelatedData,
        showTimeStamp: showTimeStamp,
        makeVisibleTimeStamp: makeVisibleTimeStamp,
        additionalRelations: additionalRelations,
        excludedRelations: excludedRelations,
        flattenKeys: flattenKeys,
        excludeColumn: excludeColumn,
      );

      final data = await _api.call(req);
      return await handleSuccessWithReturn(data);
    } catch (e) {
      return await handleErrorWithReturn(e);
    }
  }

  @override
  Future<PracticalActivitiesLogResponseModel> handleSuccessWithReturn(
    dynamic data,
  ) async {
    log('PracticalActivitiesLogRx success');
    final resp = data as PracticalActivitiesLogResponseModel;
    // ToastUtil.showShortToast('Load log practice success ✔');
    dataFetcher.sink.add(resp);
    return resp;
  }

  @override
  Future<PracticalActivitiesLogResponseModel> handleErrorWithReturn(
    dynamic error,
  ) async {
    // ToastUtil.showShortToast('Load log practice failed ❌');
    // Kembalikan model kosong supaya aman di UI
    final empty = PracticalActivitiesLogResponseModel.empty(error.toString());
    dataFetcher.sink.add(empty);
    return empty;
  }
}
