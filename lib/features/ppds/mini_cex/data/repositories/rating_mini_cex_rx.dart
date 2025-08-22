import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/database/model/mini_cex/division_exam_request_model.dart';
import 'package:urolog/database/model/mini_cex/rating_mini_cex_request_model.dart';

import 'package:urolog/database/model/procedure/level_of_complexity_request_model.dart';
import 'package:urolog/features/ppds/mini_cex/data/services/rating_mini_cex_api.dart';

import 'package:urolog/features/ppds/mini_cex/model/division_exam_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import '../../model/rating_mini_cex_response_model.dart';
import '../services/division_exam_api.dart';

final class RatingMiniCexRx extends RxResponseInt<RatingMiniCexResponseModel> {
  final api = RatingMiniCexApi.instance;

  RatingMiniCexRx({required super.empty, required super.dataFetcher});

  // ketikkan genericnya biar strong-typed
  ValueStream<RatingMiniCexResponseModel> get getFileData => dataFetcher.stream;

  Future<RatingMiniCexResponseModel> call() async {
    try {
      final req = RatingMiniCexRequestModel(
        keyName: "type|groub",
        keyOperator: "=|=",
        keyValue: "Satisfaction with MiniCEX|minicek",
        orderBy: "order",
        orderType: "asc",
        additionalRelations: ["itemPenilaian"],
        filterData: true,
        showRelatedData: true,
      );

      final data = await api.call(req);
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<RatingMiniCexResponseModel> handleSuccessWithReturn(
    dynamic data,
  ) async {
    log('  RatingMiniCexRx success');
    final response = data as RatingMiniCexResponseModel;
    ToastUtil.showShortToast('Load Division Exam success ✔');
    return response;
  }

  @override
  Future<RatingMiniCexResponseModel> handleErrorWithReturn(
    dynamic error,
  ) async {
    ToastUtil.showShortToast('Load Division Exam failed ❌');

    // Kembalikan model kosong supaya UI tetap dapat nilai aman
    return RatingMiniCexResponseModel(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: const [],
    );
  }
}
