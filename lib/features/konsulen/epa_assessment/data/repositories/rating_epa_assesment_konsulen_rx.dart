import 'dart:developer';
import 'package:rxdart/streams.dart';

import 'package:urolog/database/model/procedure/level_of_complexity_request_model.dart';
import 'package:urolog/features/konsulen/epa_assessment/data/services/rating_epa_assesment_konsulen_api.dart';
import 'package:urolog/features/ppds/epa_assessment/model/level_of_complexity_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import '../../../../../database/model/epa_assesment/rating_epa_konsulen_request_model.dart';

/// Rx untuk ambil daftar level (difficulty / entrustment)
final class RatingEpaAssesmentKonsulenRx
    extends RxResponseInt<LevelOfComplexityResponse> {
  final api = RatingEpaAssesmentKonsulenApi.instance;

  RatingEpaAssesmentKonsulenRx({
    required super.empty,
    required super.dataFetcher,
  });

  ValueStream<LevelOfComplexityResponse> get getFileData => dataFetcher.stream;

  /// Versi generik: bebas kirim request dari luar
  Future<LevelOfComplexityResponse> callWithRequest(
    RatingEpaKonsulenRequestModel req,
  ) async {
    try {
      final data = await api.call(req);
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  /// Helper spesifik: Difficulty (type|groub = difficulty|clinical-skill)
  Future<LevelOfComplexityResponse> callDifficulty() {
    final req = RatingEpaKonsulenRequestModel(
      filterData: true,
      keyName: "type|groub",
      keyOperator: "=|=",
      keyValue: "difficulty|clinical-skill",
      orderBy: "order",
      orderType: "asc",
      showRelatedData: false,
      additionalRelations: const [],
      excludeColumn: const ["romawi_grader"],
    );
    return callWithRequest(req);
  }

  /// Helper spesifik: Entrustment (type|groub = entrustment|entrustment-level)
  Future<LevelOfComplexityResponse> callEntrustment() {
    final req = RatingEpaKonsulenRequestModel(
      filterData: true,
      keyName: "type|groub",
      keyOperator: "=|=",
      keyValue: "entrustment|entrustment-level",
      orderBy: "order",
      orderType: "asc",
      showRelatedData: false,
      additionalRelations: const [],
      excludeColumn: const ["romawi_grader"],
    );
    return callWithRequest(req);
  }

  @override
  Future<LevelOfComplexityResponse> handleSuccessWithReturn(
    dynamic data,
  ) async {
    log('[LevelOfComplexityRx] success');
    ToastUtil.showShortToast('Load level berhasil ✔');
    return data as LevelOfComplexityResponse;
  }

  @override
  Future<LevelOfComplexityResponse> handleErrorWithReturn(dynamic error) async {
    log('[LevelOfComplexityRx] failed: $error');
    ToastUtil.showShortToast('Load level gagal ❌');
    return LevelOfComplexityResponse(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: const [],
    );
  }
}
