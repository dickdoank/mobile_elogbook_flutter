// lib/features/konsulen/home/data/rx/dashboard_card_konsulen_detail_rx.dart

import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/features/konsulen/dashboard_detail_card_konsulen/presentation/detail_view_model/dashboard_card_konsulen_detail_respone.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';
import 'package:urolog/database/model/dashboard/dashboard_card_konsulen_detail_request_model.dart';

import '../services/DashboardCardKonsulenDetailApi.dart';

final class DashboardCardKonsulenDetailRx
    extends RxResponseInt<DashboardCardKonsulenDetailResponse> {
  final api = DashboardCardKonsulenDetailApi.instance;

  DashboardCardKonsulenDetailRx({
    required super.empty,
    required super.dataFetcher,
  });

  ValueStream<DashboardCardKonsulenDetailResponse> get getDetailStream =>
      dataFetcher.stream;

  Future<DashboardCardKonsulenDetailResponse> call({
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
      ); // 👈 pakai request konsulen
      final data = await api.call(req);
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<DashboardCardKonsulenDetailResponse> handleSuccessWithReturn(dynamic data) async {
    log('DashboardCardKonsulenDetailRx success');
    final response = data as DashboardCardKonsulenDetailResponse;
    ToastUtil.showShortToast('Load card detail success ✔');
    return response;
  }

  @override
  Future<DashboardCardKonsulenDetailResponse> handleErrorWithReturn(dynamic error) async {
    ToastUtil.showShortToast('Load card detail failed ❌');
    return DashboardCardKonsulenDetailResponse(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: null,
    );
  }
}
