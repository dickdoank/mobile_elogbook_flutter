// lib/features/ppds/home/data/rx/dashboard_card_ppds_detail_rx.dart

import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/features/ppds/home/model/dashboard_card_ppds_detail_response.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import 'package:urolog/features/ppds/home/model/dashboard_card_ppds_response.dart';
import 'package:urolog/features/ppds/home/data/services/dashboard_card_ppds_detail_api.dart';
import 'package:urolog/database/model/dashboard/dashboard_card_ppds_detail_request_model.dart';

final class DashboardCardPpdsDetailRx
    extends RxResponseInt<DashboardCardPpdsDetailResponse> {
  final api = DashboardCardPpdsDetailApi.instance;

  DashboardCardPpdsDetailRx({required super.empty, required super.dataFetcher});

  /// biar gampang di UI, bisa listen stream
  ValueStream<DashboardCardPpdsDetailResponse> get getDetailStream =>
      dataFetcher.stream;

  /// Panggil detail card
  Future<DashboardCardPpdsDetailResponse> call({
    required int setupId,
    bool showHistory = false,
    int historySize = 10,
    int? filterHistoryId,
  }) async {
    try {
      final req = DashboardCardPpdsDetailRequestModel(
        setupId: setupId,
        showHistory: showHistory,
        historySize: historySize,
        filterHistoryId: filterHistoryId,
      );
      final data = await api.call(req);

      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<DashboardCardPpdsDetailResponse> handleSuccessWithReturn(
    dynamic data,
  ) async {
    log('DashboardCardPpdsDetailRx success');
    final response = data as DashboardCardPpdsDetailResponse;
    ToastUtil.showShortToast('Load card detail success ✔');
    return response;
  }

  @override
  Future<DashboardCardPpdsDetailResponse> handleErrorWithReturn(
    dynamic error,
  ) async {
    ToastUtil.showShortToast('Load card detail failed ❌');
    // Model kamu gak punya `empty()`, jadi balikin objek minimal
    return DashboardCardPpdsDetailResponse(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: null,
    );
  }
}
