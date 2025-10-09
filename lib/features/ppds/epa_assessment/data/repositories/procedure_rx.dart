import 'dart:developer';
import 'package:rxdart/streams.dart';

import 'package:urolog/database/model/procedure/procedures_request_model.dart';
import 'package:urolog/features/ppds/epa_assessment/data/services/procedure_api.dart';
import 'package:urolog/features/ppds/epa_assessment/model/procedure_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class ProcedureRx extends RxResponseInt<ProcedureResponseModel> {
  final api = ProcedureApi.instance;

  ProcedureRx({required super.empty, required super.dataFetcher});

  // strong-typed stream
  ValueStream<ProcedureResponseModel> get getFileData => dataFetcher.stream;

  Future<ProcedureResponseModel> call() async {
    try {
      final req = ProcedureRequestModel();
      final data = await api.call(req);
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<ProcedureResponseModel> handleSuccessWithReturn(dynamic data) async {
    log('ProcedureRx success');
    final response = data as ProcedureResponseModel;
    // ToastUtil.showShortToast('Load procedures success ✔');
    return response;
  }

  @override
  Future<ProcedureResponseModel> handleErrorWithReturn(dynamic error) async {
    // ToastUtil.showShortToast('Load procedures failed ❌');

    // ⛳ Kembalikan model “kosong” agar UI aman.
    // SESUAIKAN constructor di bawah dengan struktur ProcedureResponseModel kamu.
    // Contoh jika punya fields: status, statusMessage, dataCount, data:
    return ProcedureResponseModel(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: const [], // List<DataProcedure> atau yang sesuai model kamu
    );

    // Jika struktur berbeda, ganti dengan constructor minimal yang cocok.
  }
}
