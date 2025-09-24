import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/ethical_violation/data/services/ethical_history_api.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/ethical_history_request.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/ethical_history_response.dart';

class EthicalHistoryViewModel extends ChangeNotifier {
  final EthicalHistoryApi _api = EthicalHistoryApi.instance;

  bool isLoading = false;
  bool hasMore = true;
  int currentPage = 1;
  List<EthicalHistoryItem> histories = [];

  Future<void> fetchEthicalHistory(int konsulenId) async {
    if (!hasMore) return;

    isLoading = true;
    notifyListeners();

    try {
      final request = EthicalHistoryRequestModel(
        keyValue: konsulenId.toString(),
        usePaginator: true,
        getDataLengthPagitor: 5,
      );

      final result = await _api.call(request);

      histories.addAll(result.data);
      currentPage++;
      hasMore = result.meta?.nextPageUrl != null;
    } catch (e) {
      debugPrint("❌ Error fetchEthicalHistory: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
