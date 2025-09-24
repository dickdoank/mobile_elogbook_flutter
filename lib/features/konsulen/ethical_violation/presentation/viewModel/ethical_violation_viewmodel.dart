import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/ethical_violation/data/services/ethical_violation_api.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/ethical_violation_request.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/ethical_violation_response.dart';

class EthicalViolationViewModel extends ChangeNotifier {
  final EthicalViolationApi _api = EthicalViolationApi.instance;

  bool isLoading = false;
  bool hasMore = true;
  int currentPage = 1;
  List<EthicalViolationStudent> students = [];

  Future<void> fetchEthicalViolation(int konsulenId) async {
    if (!hasMore) return;

    isLoading = true;
    notifyListeners();

    try {
      final request = EthicalViolationRequestModel(
        keyValue: konsulenId.toString(),
        usePaginator: true,
        getDataLengthPagitor: 100,
      );

      final result = await _api.call(request);

      students.addAll(result.data);
      currentPage++;
      hasMore = result.meta?.nextPageUrl != null;
    } catch (e) {
      debugPrint("❌ Error fetchEthicalViolation: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
