import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/database/model/mini_cex/division_exam_request_model.dart';

import 'package:urolog/database/model/procedure/level_of_complexity_request_model.dart';

import 'package:urolog/features/ppds/mini_cex/model/division_exam_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import '../services/division_exam_api.dart';

final class DivisonExamRx extends RxResponseInt<DivisionExamResponseModel> {
  final api = DivisionExamApi.instance;

  DivisonExamRx({required super.empty, required super.dataFetcher});

  // ketikkan genericnya biar strong-typed
  ValueStream<DivisionExamResponseModel> get getFileData => dataFetcher.stream;

  Future<DivisionExamResponseModel> call({required String keyValue}) async {
    try {
      final req = DivisionExamRequestModel(
        filterData: true,
        keyName: "type",
        keyOperator: "=",
        keyValue: keyValue, // "difficulty" / "entrustment"
      );

      final data = await api.call(req);
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<DivisionExamResponseModel> handleSuccessWithReturn(
    dynamic data,
  ) async {
    log('  DivisonExamRx success');
    final response = data as DivisionExamResponseModel;
    ToastUtil.showShortToast('Load Division Exam success ✔');
    return response;
  }

  @override
  Future<DivisionExamResponseModel> handleErrorWithReturn(dynamic error) async {
    ToastUtil.showShortToast('Load Division Exam failed ❌');

    // Kembalikan model kosong supaya UI tetap dapat nilai aman
    return DivisionExamResponseModel(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: const [],
    );
  }
}
