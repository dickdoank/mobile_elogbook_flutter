// lib/features/konsulen/ethical_violation/presentation/rx/violation_rx.dart
import 'package:rxdart/rxdart.dart';
import 'package:urolog/features/konsulen/ethical_violation/data/services/violation_api.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/violation_request_model.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/violation_response_model.dart';

final class ViolationRx {
  final _api = ViolationApi.instance;

  /// Loading indicator
  final _loading = BehaviorSubject<bool>.seeded(false);
  Stream<bool> get loadingStream => _loading.stream;

  /// Response data
  final _response = BehaviorSubject<ViolationResponseModel?>();
  Stream<ViolationResponseModel?> get responseStream => _response.stream;

  /// Error message
  final _error = BehaviorSubject<String?>();
  Stream<String?> get errorStream => _error.stream;

  Future<void> submitViolation(ViolationRequestModel request) async {
    _loading.add(true);
    _error.add(null);
    try {
      final result = await _api.call(request);
      _response.add(result);
    } catch (e) {
      _error.add(e.toString());
    } finally {
      _loading.add(false);
    }
  }

  void dispose() {
    _loading.close();
    _response.close();
    _error.close();
  }
}
