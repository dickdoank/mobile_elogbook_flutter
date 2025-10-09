// lib/features/ppds/research/data/rx/research_detail_rx.dart

import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';
import 'package:urolog/features/ppds/research/model/research_detail_response_model.dart';
import 'package:urolog/features/ppds/research/data/services/research_detail_api.dart';
import 'package:urolog/database/model/research/research_detail_request_model.dart';

final class ResearchDetailRx
    extends RxResponseInt<ResearchDetailResponseModel> {
  final api = ResearchDetailApi.instance;

  ResearchDetailRx({required super.empty, required super.dataFetcher});

  // biar gampang di UI, bisa listen stream
  ValueStream<ResearchDetailResponseModel> get getDetailStream =>
      dataFetcher.stream;

  Future<ResearchDetailResponseModel> call({String? researchSlug}) async {
    try {
      final req = ResearchDetailRequestModel(
        researchSlug: researchSlug,
        showRelatedData: true,
        isDeletable: false,
        excludedRelations: const [
          "mahasiswa",
          "konsulen",
          "history.statestatus",
          "history.status",
        ],
        flattenKeys: const [
          "mahasiswa.nama:agent_of_change_name",
          "konsulen.nama",
          "history.status.name:status_name",
          "history.statestatus.name:state",
        ],
        excludeColumn: const [
          "mahasiswa_id",
          "konsulen_id",
          "history.research_id",
          "history.status_id",
        ],
      );

      final data = await api.call(req);
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<ResearchDetailResponseModel> handleSuccessWithReturn(
    dynamic data,
  ) async {
    log('ResearchDetailRx success');
    final response = data as ResearchDetailResponseModel;
    // ToastUtil.showShortToast('Load research detail success ✔');
    return response;
  }

  @override
  Future<ResearchDetailResponseModel> handleErrorWithReturn(
    dynamic error,
  ) async {
    // ToastUtil.showShortToast('Load research detail failed ❌');
    return ResearchDetailResponseModel.empty(error.toString());
  }
}
