import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:urolog/features/auth/model/mahasiswa_profile_response_model.dart';
import 'package:urolog/features/auth/model/konsulen_profile_response_model.dart';
import '../../../data/repositories/profile_rx.dart';

import '../profile_model/profile_model.dart';

class ProfileViewModel extends ChangeNotifier {
  final ProfileRx _rx = ProfileRx(
    empty: null,
    dataFetcher: BehaviorSubject<dynamic>(),
  );

  ProfileModel? _profile;
  bool _loading = false;
  String? _error;

  ProfileModel? get profile => _profile;
  bool get isLoading => _loading;
  String? get error => _error;

  /// Fetch profile berdasarkan role
  Future<void> fetchProfile(String role) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _rx.fetchProfile(role: role);

      if (result is MahasiswaProfileResponseModel) {
        final m = result.data.mahasiswa;
        _profile = ProfileModel(
          name: m.nama ?? '',
          avatar: m.avatar ?? '',
          role: "PPDS",
          university: m.universitas?.nama ?? '',
          major: m.jurusan?.toString() ?? '',
          semester: m.tahunAngkatan ?? '',
          hospital: '', // kalau ada field hospital, map di sini
          email: result.data.email,
          phone: m.noTelp ?? '',
          gender: m.jenisKelamin ?? '',
          address: m.alamat ?? '',
          // spesialisasi: m.
        );
      } else if (result is KonsulenProfileResponseModel) {
        final k = result.data.konsulen;
        _profile = ProfileModel(
          name: k.nama,
          avatar: k.avatar,
          role: "Konsulen",
          university: k.universitas?.nama ?? '',
          major: k.spesialisasi,
          semester: '',
          hospital: '', // kalau ada RS di konsulen, map di sini
          email: result.data.email,
          phone: k.noTelp?.toString() ?? '',
          gender: '', // tambahkan jika ada field gender
          address: k.alamat?.toString() ?? '',
          spesialisasi: k.spesialisasi,
        );
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
