import 'dart:developer';
import 'package:rxdart/streams.dart';

import 'package:urolog/database/model/procedure/procedure_group_action_request_model.dart';
import 'package:urolog/features/ppds/epa_assessment/data/services/procedure_group_action_api.dart';
import 'package:urolog/features/ppds/epa_assessment/model/procedure_group_action_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class ProcedureGroupActionRx
    extends RxResponseInt<ProcedureGroupActionResponseModel> {
  final api = ProcedureGroupActionApi.instance;

  ProcedureGroupActionRx({required super.empty, required super.dataFetcher});

  // strong-typed stream
  ValueStream<ProcedureGroupActionResponseModel> get getFileData =>
      dataFetcher.stream;

  Future<ProcedureGroupActionResponseModel> call() async {
    try {
      final req = ProcedureGroupActionRequestModel(
        showRelatedData: true,
        excludeColumn: const ['desc', 'tindakan.group_id'],
      );

      final data = await api.call(req);
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<ProcedureGroupActionResponseModel> handleSuccessWithReturn(
    dynamic data,
  ) async {
    log('ProcedureGroupActionRx success');
    final response = data as ProcedureGroupActionResponseModel;
    // ToastUtil.showShortToast('Load procedure groups success ✔');
    return response;
  }

  @override
  Future<ProcedureGroupActionResponseModel> handleErrorWithReturn(
    dynamic error,
  ) async {
    // ToastUtil.showShortToast('Load procedure groups failed ❌');

    return ProcedureGroupActionResponseModel(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: const [],
    );
  }
}
