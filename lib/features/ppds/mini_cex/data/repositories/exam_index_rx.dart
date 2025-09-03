// lib/features/ppds/mini_cex/data/repositories/exam_index_rx.dart
import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import 'package:urolog/database/model/mini_cex/exam_index_request_model.dart';
import '../../model/exam_index_response_model.dart';
import '../services/index_exam_api.dart';

final class ExamIndexRx extends RxResponseInt<ExamIndexResponseModel> {
  final ExamIndexApi _api = ExamIndexApi.instance;

  ExamIndexRx({required super.empty, required super.dataFetcher});

  // Stream biar gampang di-listen di UI
  ValueStream<ExamIndexResponseModel> get stream => dataFetcher.stream;

  /// Panggilan utama — seluruh opsi dibuat parameter agar tidak hardcode.
  Future<ExamIndexResponseModel> call({
    // core
    bool usePaginator = false,
    int getDataLengthPagitor = 10,
    int page = 1,

    // optional flag dari BE
    bool useMhsId = false,

    // ordering
    String orderBy = 'id',
    String orderType = 'asc',

    // filtering (pakai pipe '|' untuk multi kondisi)
    bool filterData = true,
    required String keyName, // ex: "mahasiswa_id|status.id"
    required String keyOperator, // ex: "=|="
    required String keyValue, // ex: "5|21"
    String? keyLogic, // ex: "and" / "and|or|or"
    // relations/shape
    bool showRelatedData = true,
    List<String> additionalRelations = const [],
    List<String> excludedRelations = const [],
    List<String> flattenKeys = const [],
  }) async {
    try {
      final req = ExamIndexRequestModel(
        usePaginator: usePaginator,
        getDataLengthPagitor: getDataLengthPagitor,
        page: page,

        

        orderBy: orderBy,
        orderType: orderType,

        filterData: filterData,
        keyName: keyName,
        keyOperator: keyOperator,
        keyValue: keyValue,
        keyLogic: keyLogic,

        showRelatedData: showRelatedData,
        additionalRelations: additionalRelations,
        excludedRelations: excludedRelations,

        flattenKeys: flattenKeys,
      );

      final data = await _api.call(req);
      return await handleSuccessWithReturn(data);
    } catch (e) {
      return await handleErrorWithReturn(e);
    }
  }

  @override
  Future<ExamIndexResponseModel> handleSuccessWithReturn(dynamic data) async {
    log('ExamIndexRx success');
    final resp = data as ExamIndexResponseModel;
    ToastUtil.showShortToast('Load Division Exam success ✔');
    dataFetcher.sink.add(resp);
    return resp;
  }

  @override
  Future<ExamIndexResponseModel> handleErrorWithReturn(dynamic error) async {
    ToastUtil.showShortToast('Load Division Exam failed ❌');

    final empty = ExamIndexResponseModel(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      meta: Meta.empty(),
      data: const [],
    );

    dataFetcher.sink.add(empty);
    return empty;
  }
}
