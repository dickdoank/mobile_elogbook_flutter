import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/database/model/repository_ppds/teaching_staff_detail_request_model.dart';
import 'package:urolog/features/ppds/epa_assessment/data/services/konsulen_api.dart';
import 'package:urolog/features/ppds/epa_assessment/model/konsulen_response_response_model.dart';
import 'package:urolog/features/ppds/repository/model/teaching_staff_detail_model_response.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import '../services/detail_teaching_staff_detail_api.dart';

final class TeachingStaffDetailRx
    extends RxResponseInt<TeachingStaffDetailResponseModel> {
  final api = TeachingStaffDetailApi.instance;

  TeachingStaffDetailRx({required super.empty, required super.dataFetcher});

  ValueStream<TeachingStaffDetailResponseModel> get getFileData =>
      dataFetcher.stream;

  Future<TeachingStaffDetailResponseModel> call({
    required TeachingStaffDetailRequestModel request,
  }) async {
    try {
      final resp = await api.call(request);
      return await handleSuccessWithReturn(resp);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<TeachingStaffDetailResponseModel> handleSuccessWithReturn(data) async {
    log('TeachingStaffDetail load success');
    final TeachingStaffDetailResponseModel response = data;
    ToastUtil.showShortToast('Load Teaching Staff Detail success ✔');
    return response;
  }

  @override
  Future<TeachingStaffDetailResponseModel> handleErrorWithReturn(error) async {
    ToastUtil.showShortToast('Load Teaching Staff Detail failed ❌');

    return TeachingStaffDetailResponseModel(
      status: 0,
      statusMessage: error.toString(),
    );
  }
}
