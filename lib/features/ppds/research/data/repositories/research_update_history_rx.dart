// lib/features/ppds/research/data/repositories/research_update_history_rx.dart
import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/database/model/research/research_update_request_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import 'package:urolog/features/ppds/research/data/services/research_update_history_api.dart';
import 'package:urolog/features/ppds/research/model/research_update_response_model.dart';

/// Rx untuk UPDATE Research History (multipart/form-data + _method=PUT)
final class ResearchUpdateHistoryRx
    extends RxResponseInt<ResearchUpdateHistoryResponseModel> {
  final api = ResearchUpdateHistoryApi.instance;

  ResearchUpdateHistoryRx({required super.empty, required super.dataFetcher});

  /// (opsional) alias stream bertipe jelas
  ValueStream<ResearchUpdateHistoryResponseModel> get stream =>
      dataFetcher.stream;

  /// Panggil UPDATE
  Future<ResearchUpdateHistoryResponseModel> call({
    required ResearchUpdateHistoryRequestModel request,
  }) async {
    try {
      final resp = await api.call(request); // API akan kirim FormData
      return await handleSuccessWithReturn(resp);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<ResearchUpdateHistoryResponseModel> handleSuccessWithReturn(
    data,
  ) async {
    final ResearchUpdateHistoryResponseModel res = data;
    log(
      'ResearchUpdateHistoryRx success: ${res.status} - ${res.statusMessage}',
    );
    ToastUtil.showShortToast('Research history updated ✔');
    // push ke stream biar yang listen dapat
    dataFetcher.add(res);
    return res;
  }

  @override
  Future<ResearchUpdateHistoryResponseModel> handleErrorWithReturn(
    error,
  ) async {
    log('ResearchUpdateHistoryRx error: $error');
    ToastUtil.showShortToast('Update research history failed ❌');

    dataFetcher.addError(error);

    return ResearchUpdateHistoryResponseModel(
      status: 0,
      statusMessage: error.toString(),
      data: ResearchUpdateHistoryData.empty(), // sesuaikan dengan modelmu
    );
  }
}
