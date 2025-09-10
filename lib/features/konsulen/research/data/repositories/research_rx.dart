import 'package:rxdart/rxdart.dart';
import 'package:urolog/features/konsulen/research/presentation/model/research_response_model.dart';
import '../services/research_api.dart';
import 'package:urolog/shared/networks/rx_base.dart';

final class ResearchRx extends RxResponseInt<ResearchResponseModel> {
  final api = ResearchApi.instance;

  ResearchRx({required super.empty, required super.dataFetcher});

  ValueStream<ResearchResponseModel> get researchStream => dataFetcher.stream;

  /// [completed] true = complete endpoint, false = active endpoint
  Future<ResearchResponseModel> call(
    int konsulenId, {
    required bool completed,
  }) async {
    try {
      final resp = await api.fetchResearchList(
        konsulenId: konsulenId,
        completed: completed,
      );
      return await handleSuccessWithReturn(resp);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<ResearchResponseModel> handleSuccessWithReturn(data) async {
    return data;
  }

  @override
  Future<ResearchResponseModel> handleErrorWithReturn(error) async {
    return ResearchResponseModel(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: [],
    );
  }
}
