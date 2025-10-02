import 'dart:developer';
import 'package:rxdart/streams.dart';

import 'package:urolog/database/model/procedure/level_of_complexity_request_model.dart';
import 'package:urolog/features/ppds/epa_assessment/model/level_of_complexity_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import '../services/level_of_complexity_api.dart';

final class LevelOfComplexityRx
    extends RxResponseInt<LevelOfComplexityResponse> {
  final api = LevelOfComplexityApi.instance;

  LevelOfComplexityRx({required super.empty, required super.dataFetcher});

  // ketikkan genericnya biar strong-typed
  ValueStream<LevelOfComplexityResponse> get getFileData => dataFetcher.stream;

  Future<LevelOfComplexityResponse> call({required String keyValue}) async {
    try {
      final req = LevelOfComplexityRequestModel(
        filterData: true,
        keyName: "type",
        keyOperator: "=",
        keyValue: keyValue, // "difficulty" / "entrustment"
        orderBy: "order",
        orderType: "asc",
      );

      final data = await api.call(req);
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<LevelOfComplexityResponse> handleSuccessWithReturn(
    dynamic data,
  ) async {
    log('LevelOfComplexityRx success');
    final response = data as LevelOfComplexityResponse;
    // ToastUtil.showShortToast('Load level/entrustment success ✔');
    return response;
  }

  @override
  Future<LevelOfComplexityResponse> handleErrorWithReturn(dynamic error) async {
    // ToastUtil.showShortToast('Load level/entrustment failed ❌');

    // Kembalikan model kosong supaya UI tetap dapat nilai aman
    return LevelOfComplexityResponse(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: const [],
    );
  }
}
