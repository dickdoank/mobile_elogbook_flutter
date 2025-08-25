import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/database/model/mini_cex/division_exam_request_model.dart';
import 'package:urolog/database/model/mini_cex/exam_index_request_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';
import '../../model/exam_index_response_model.dart';
import '../services/division_exam_api.dart';
import '../services/index_exam_api.dart';

final class ExamIndexRx extends RxResponseInt<ExamIndexResponseModel> {
  final api = ExamIndexApi.instance;

  ExamIndexRx({required super.empty, required super.dataFetcher});

  // ketikkan genericnya biar strong-typed
  ValueStream<ExamIndexResponseModel> get getFileData => dataFetcher.stream;

  Future<ExamIndexResponseModel> call({required String keyValue}) async {
    try {
      final req = ExamIndexRequestModel(
        usePaginator: true,
        getDataLengthPagitor: 10,
        useUserId: true,
        orderBy: 'id',
        orderType: 'asc',
        page: 1,
        filterData: true,
        keyName: "konsulen.user.id",
        keyOperator: "=",
        keyLogic: 'and',
        keyValue: keyValue,
        showRelatedData: true,
        additionalRelations: [
          "levelOfComplexity.rate",
          "satisfying.rate",
          "mahasiswa",
        ],
        excludedRelations: ["pelatihanMahasiswa"],
      );

      final data = await api.call(req);
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<ExamIndexResponseModel> handleSuccessWithReturn(dynamic data) async {
    log('  ExamIndexRx success');
    final response = data as ExamIndexResponseModel;
    ToastUtil.showShortToast('Load Division Exam success ✔');
    return response;
  }

  @override
  Future<ExamIndexResponseModel> handleErrorWithReturn(dynamic error) async {
    ToastUtil.showShortToast('Load Division Exam failed ❌');

    // Kembalikan model kosong supaya UI tetap dapat nilai aman
    return ExamIndexResponseModel(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      meta: Meta.empty(),
      data: const [],
    );
  }
}
