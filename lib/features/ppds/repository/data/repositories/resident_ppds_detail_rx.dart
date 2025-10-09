import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/database/model/repository_ppds/resident_ppds_detail_request_model.dart';
import 'package:urolog/features/ppds/repository/model/resident_ppds_detail_model_response.dart';

import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import '../services/resudent_ppds_detail_api.dart';

final class ResidentPpdsDetailRx
    extends RxResponseInt<ResidentPpdsDetailResponseModel> {
  final api = ResidentPpdsDetailApi.instance;

  ResidentPpdsDetailRx({required super.empty, required super.dataFetcher});

  ValueStream<ResidentPpdsDetailResponseModel> get getFileData =>
      dataFetcher.stream;

  Future<ResidentPpdsDetailResponseModel> call({
    required ResidentPpdsDetailRequestModel request,
  }) async {
    try {
      final resp = await api.call(request);
      return await handleSuccessWithReturn(resp);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<ResidentPpdsDetailResponseModel> handleSuccessWithReturn(data) async {
    log('ResidentDetail load success');
    final ResidentPpdsDetailResponseModel response = data;
    // ToastUtil.showShortToast('Load Resident Detail success ✔');
    return response;
  }

  @override
  Future<ResidentPpdsDetailResponseModel> handleErrorWithReturn(error) async {
    // ToastUtil.showShortToast('Load Resident Detail failed ❌');

    return ResidentPpdsDetailResponseModel(
      status: 0,
      statusMessage: error.toString(),
    );
  }
}
