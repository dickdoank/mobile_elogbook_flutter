// lib/features/konsulen/ethical_violation/presentation/viewmodel/violation_viewmodel.dart
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:urolog/features/konsulen/ethical_violation/data/repositories/violation_rx.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/violation_request_model.dart';

class ViolationViewModel extends ChangeNotifier {
  final ViolationRx _rx = ViolationRx();

  bool isLoading = false;
  String? errorMessage;
  bool isSuccess = false;

  ViolationViewModel() {
    _rx.loadingStream.listen((loading) {
      isLoading = loading;
      notifyListeners();
    });

    _rx.responseStream.listen((response) {
      if (response != null) {
        isSuccess = response.success;
        notifyListeners();
      }
    });

    _rx.errorStream.listen((error) {
      if (error != null) {
        errorMessage = error;
        notifyListeners();
      }
    });
  }

  Future<void> submit({
    required String mahasiswaId,
    required File feedbackFile,
    required String notes,
    required DateTime recorderDate,
  }) async {
    final dateNow = DateFormat("yyyy-MM-dd").format(recorderDate);
    final request = ViolationRequestModel(
      mahasiswaId: mahasiswaId,
      recordDate: dateNow,
      notes: notes,
      feedbackFile: feedbackFile,
    );

    await _rx.submitViolation(request);
  }

  @override
  void dispose() {
    _rx.dispose();
    super.dispose();
  }
}
