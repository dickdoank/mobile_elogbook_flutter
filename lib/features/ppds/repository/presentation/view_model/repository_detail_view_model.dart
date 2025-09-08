import 'package:rxdart/rxdart.dart';
import 'package:urolog/database/model/repository_ppds/resident_ppds_detail_request_model.dart';
import 'package:urolog/features/ppds/repository/data/repositories/resident_ppds_detail_rx.dart';
import 'package:urolog/features/ppds/repository/model/resident_ppds_detail_model_response.dart';
import '../../../../../database/model/repository_ppds/teaching_staff_detail_request_model.dart';
import '../../data/repositories/teaching_staff_detail_rx.dart';
import '../../model/teaching_staff_detail_model_response.dart';

import 'package:flutter/foundation.dart';

class RepositoryDetailViewModel extends ChangeNotifier {
  final _rx = TeachingStaffDetailRx(
    empty: TeachingStaffDetailResponseModel(),
    dataFetcher: BehaviorSubject<TeachingStaffDetailResponseModel>(),
  );
  final _rxResidentDetail = ResidentPpdsDetailRx(
    empty: ResidentPpdsDetailResponseModel(),
    dataFetcher: BehaviorSubject<ResidentPpdsDetailResponseModel>(),
  );
  bool _loading = false;
  String? _error;
  TeachingStaffDetailResponseModel? _teachingStaffdetail;
  ResidentPpdsDetailResponseModel? _residentPpdsDetail;

  bool get isLoading => _loading;
  String? get error => _error;
  TeachingStaffDetailResponseModel? get teachingStaffDetail =>
      _teachingStaffdetail;
  ResidentPpdsDetailResponseModel? get residentPpdsDetail =>
      _residentPpdsDetail;

  // optional: cache per konsulenId
  final _cacheTeachingStaffDetail = <int, TeachingStaffDetailResponseModel>{};
  final _cacheResidentDetail = <int, ResidentPpdsDetailResponseModel>{};

  Future<void> loadTeachingStaffDetail(
    int konsulenId, {
    bool force = false,
  }) async {
    if (!force && _cacheTeachingStaffDetail.containsKey(konsulenId)) {
      _teachingStaffdetail = _cacheTeachingStaffDetail[konsulenId];
      notifyListeners();
      return;
    }
    _loading = true;
    _error = null;
    _teachingStaffdetail = null;
    notifyListeners();
    try {
      final resp = await _rx.call(
        request: TeachingStaffDetailRequestModel(konsulenId: konsulenId),
      );
      _teachingStaffdetail = resp;
      _cacheTeachingStaffDetail[konsulenId] = resp;
    } catch (e) {
      _error = e.toString();
      _teachingStaffdetail = null;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> loadResidentPpdsDetail(
    int studentId, {
    bool force = false,
  }) async {
    if (!force && _cacheResidentDetail.containsKey(studentId)) {
      _residentPpdsDetail = _cacheResidentDetail[studentId];
      notifyListeners();
      return;
    }
    _loading = true;
    _error = null;
    _residentPpdsDetail = null;
    notifyListeners();
    try {
      final resp = await _rxResidentDetail.call(
        request: ResidentPpdsDetailRequestModel(studentId: studentId),
      );
      _residentPpdsDetail = resp;
      _cacheResidentDetail[studentId] = resp;
    } catch (e) {
      _error = e.toString();
      _residentPpdsDetail = null;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
