import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/ethical_violation/data/repositories/ethical_violation_rx.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/ethical_violation_request.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/ethical_violation_response.dart';
import 'package:rxdart/rxdart.dart';

class EthicalViolationViewModel extends ChangeNotifier {
  final EthicalViolationRx _rx = EthicalViolationRx(
    empty: EthicalViolationResponseModel(
      status: 0,
      statusMessage: '',
      dataCount: 0,
      data: [],
      meta: null,
    ),
    dataFetcher: BehaviorSubject<EthicalViolationResponseModel>(),
  );

  List<EthicalViolationStudent> students = [];
  bool isLoading = false;
  bool hasMore = true;
  int _page = 1;
  final int _pageSize = 100;
  int _totalCount = 0;

  Future<void> fetchEthicalViolation(
    int konsulenId, {
    bool isRefresh = false,
  }) async {
    if (isLoading) return;

    if (isRefresh) {
      _page = 1;
      hasMore = true;
      students.clear();
      _totalCount = 0;
      notifyListeners();
    }

    if (!hasMore) return;

    isLoading = true;
    notifyListeners();

    final request = EthicalViolationRequestModel(
      keyValue: konsulenId.toString(),
      getDataLengthPagitor: _pageSize,
      page: _page,
    );

    try {
      final response = await _rx.call(request);
      final newData = response.data;
      _totalCount = response.dataCount!;

      students.addAll(newData);

      if (students.length >= _totalCount || newData.isEmpty) {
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
    students.clear();
    isLoading = false;
    hasMore = true;
    _page = 1;
    _totalCount = 0;
    notifyListeners();
  }
}

// import 'package:flutter/material.dart';
// import 'package:urolog/features/konsulen/ethical_violation/data/services/ethical_violation_api.dart';
// import 'package:urolog/features/konsulen/ethical_violation/model/ethical_violation_request.dart';
// import 'package:urolog/features/konsulen/ethical_violation/model/ethical_violation_response.dart';

// class EthicalViolationViewModel extends ChangeNotifier {
//   final EthicalViolationApi _api = EthicalViolationApi.instance;

//   bool isLoading = false;
//   bool hasMore = true;
//   int currentPage = 1;
//   final int pageSize = 10; // sesuai request getDataLengthPagitor
//   List<EthicalViolationStudent> students = [];

//   Future<void> fetchEthicalViolation(int konsulenId) async {
//     if (!hasMore || isLoading) return;

//     isLoading = true;
//     notifyListeners();

//     try {
//       final request = EthicalViolationRequestModel(
//         keyValue: konsulenId.toString(),
//         usePaginator: true,
//         getDataLengthPagitor: pageSize,
//       );

//       final result = await _api.call(request);

//       if (result.data.isNotEmpty) {
//         students.addAll(result.data);
//         currentPage++;
//         hasMore = result.data.length == pageSize;
//       } else {
//         hasMore = false;
//       }
//     } catch (e) {
//       debugPrint("❌ Error fetchEthicalViolation: $e");
//       hasMore = false;
//     } finally {
//       isLoading = false;
//       notifyListeners();
//     }
//   }

//   // Optional: reset list saat ingin refresh data
//   void reset() {
//     students.clear();
//     currentPage = 1;
//     hasMore = true;
//     notifyListeners();
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:urolog/features/konsulen/ethical_violation/data/services/ethical_violation_api.dart';
// import 'package:urolog/features/konsulen/ethical_violation/model/ethical_violation_request.dart';
// import 'package:urolog/features/konsulen/ethical_violation/model/ethical_violation_response.dart';

// class EthicalViolationViewModel extends ChangeNotifier {
//   final EthicalViolationApi _api = EthicalViolationApi.instance;

//   bool isLoading = false;
//   bool hasMore = true;
//   int currentPage = 1;
//   List<EthicalViolationStudent> students = [];

//   Future<void> fetchEthicalViolation(int konsulenId) async {
//     if (!hasMore) return;

//     isLoading = true;
//     notifyListeners();

//     try {
//       final request = EthicalViolationRequestModel(
//         keyValue: konsulenId.toString(),
//         usePaginator: true,
//         getDataLengthPagitor: 10,
//       );

//       final result = await _api.call(request);

//       students.addAll(result.data);
//       currentPage++;
//       hasMore = result.meta?.nextPageUrl != null;
//     } catch (e) {
//       debugPrint("❌ Error fetchEthicalViolation: $e");
//     } finally {
//       isLoading = false;
//       notifyListeners();
//     }
//   }
// }
