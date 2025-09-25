import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/ethical_violation/data/services/ethical_history_api.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/ethical_history_request.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/ethical_history_response.dart';

class EthicalHistoryViewModel extends ChangeNotifier {
  final EthicalHistoryApi _api = EthicalHistoryApi.instance;

  List<EthicalHistoryItem> histories = [];
  bool isLoading = false;
  bool hasMore = true;
  int _page = 1;
  final int _pageSize = 50;
  int _totalCount = 0;

  Future<void> fetchEthicalHistory(
    int konsulenId, {
    bool isRefresh = false,
  }) async {
    if (isLoading) return;

    if (isRefresh) {
      _page = 1;
      hasMore = true;
      histories.clear();
      _totalCount = 0;
      notifyListeners();
    }

    if (!hasMore) return;

    isLoading = true;
    notifyListeners();

    final request = EthicalHistoryRequestModel(
      keyValue: konsulenId.toString(),
      getDataLengthPagitor: _pageSize,
      page: _page,
    );

    try {
      final response = await _api.call(request);
      final newData = response.data;
      _totalCount = response.dataCount!;

      histories.addAll(newData);

      if (histories.length >= _totalCount || newData.isEmpty) {
        hasMore = false;
      } else {
        _page++;
      }
    } catch (_) {
      hasMore = false;
    }

    isLoading = false;
    notifyListeners();
  }

  void reset() {
    histories.clear();
    isLoading = false;
    hasMore = true;
    _page = 1;
    _totalCount = 0;
    notifyListeners();
  }
}

// import 'package:flutter/material.dart';
// import 'package:urolog/features/konsulen/ethical_violation/data/services/ethical_history_api.dart';
// import 'package:urolog/features/konsulen/ethical_violation/model/ethical_history_request.dart';
// import 'package:urolog/features/konsulen/ethical_violation/model/ethical_history_response.dart';

// class EthicalHistoryViewModel extends ChangeNotifier {
//   final EthicalHistoryApi _api = EthicalHistoryApi.instance;

//   bool isLoading = false;
//   bool hasMore = true;
//   int currentPage = 1;
//   final int pageSize = 10; // sesuai request getDataLengthPagitor
//   List<EthicalHistoryItem> histories = [];

//   Future<void> fetchEthicalHistory(int konsulenId) async {
//     if (!hasMore || isLoading) return;

//     isLoading = true;
//     notifyListeners();

//     try {
//       final request = EthicalHistoryRequestModel(
//         keyValue: konsulenId.toString(),
//         usePaginator: true,
//         getDataLengthPagitor: pageSize,
//       );

//       final result = await _api.call(request);

//       if (result.data.isNotEmpty) {
//         histories.addAll(result.data);
//         currentPage++;
//         hasMore = result.data.length == pageSize;
//       } else {
//         hasMore = false;
//       }
//     } catch (e) {
//       debugPrint("❌ Error fetchEthicalHistory: $e");
//       hasMore = false;
//     } finally {
//       isLoading = false;
//       notifyListeners();
//     }
//   }

//   // Optional: reset list saat ingin refresh data
//   void reset() {
//     histories.clear();
//     currentPage = 1;
//     hasMore = true;
//     notifyListeners();
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:urolog/features/konsulen/ethical_violation/data/services/ethical_history_api.dart';
// import 'package:urolog/features/konsulen/ethical_violation/model/ethical_history_request.dart';
// import 'package:urolog/features/konsulen/ethical_violation/model/ethical_history_response.dart';

// class EthicalHistoryViewModel extends ChangeNotifier {
//   final EthicalHistoryApi _api = EthicalHistoryApi.instance;

//   bool isLoading = false;
//   bool hasMore = true;
//   int currentPage = 1;
//   List<EthicalHistoryItem> histories = [];

//   Future<void> fetchEthicalHistory(int konsulenId) async {
//     if (!hasMore) return;

//     isLoading = true;
//     notifyListeners();

//     try {
//       final request = EthicalHistoryRequestModel(
//         keyValue: konsulenId.toString(),
//         usePaginator: true,
//         getDataLengthPagitor: 5,
//       );

//       final result = await _api.call(request);

//       histories.addAll(result.data);
//       currentPage++;
//       hasMore = result.meta?.nextPageUrl != null;
//     } catch (e) {
//       debugPrint("❌ Error fetchEthicalHistory: $e");
//     } finally {
//       isLoading = false;
//       notifyListeners();
//     }
//   }
// }
