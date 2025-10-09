import 'dart:developer';
import 'package:rxdart/streams.dart';

import 'package:urolog/database/model/konsulen/supervisor_request_model.dart';
import 'package:urolog/features/ppds/epa_assessment/data/services/supervisor_api.dart';
import 'package:urolog/features/ppds/epa_assessment/model/supervisor_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class SupervisorRx extends RxResponseInt<SupervisorResponseModel> {
  final api = SupervisorApi.instance;

  SupervisorRx({required super.empty, required super.dataFetcher});

  // Strong-typed stream
  ValueStream<SupervisorResponseModel> get getFileData => dataFetcher.stream;

  Future<SupervisorResponseModel> call() async {
    try {
      final req = SupervisorRequestModel();
      final data = await api.call(req);
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<SupervisorResponseModel> handleSuccessWithReturn(dynamic data) async {
    log('SupervisorRx success');
    final response = data as SupervisorResponseModel;
    // ToastUtil.showShortToast('Supervisor success ✔');
    return response;
  }

  @override
  Future<SupervisorResponseModel> handleErrorWithReturn(dynamic error) async {
    // ToastUtil.showShortToast('Supervisor failed ❌');

    return SupervisorResponseModel(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: const [],
    );
  }
}
