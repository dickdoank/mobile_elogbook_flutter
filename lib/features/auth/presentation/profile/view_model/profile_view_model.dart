import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:rxdart/rxdart.dart';

import 'package:urolog/features/auth/model/mahasiswa_profile_response_model.dart';
import 'package:urolog/features/auth/model/konsulen_profile_response_model.dart';

import '../../../data/repositories/profile_edit_rx.dart';
import '../../../data/repositories/profile_rx.dart';
import '../profile_model/profile_model.dart';

import 'package:urolog/features/auth/model/edit_profile_response_model.dart';
import 'package:urolog/database/model/profile/edit_profile_request.dart';

class ProfileViewModel extends ChangeNotifier {
  // ------- fetch profile -------
  final ProfileRx _rx = ProfileRx(
    empty: null,
    dataFetcher: BehaviorSubject<dynamic>(),
  );

  // ------- edit profile -------
  final ProfileEditRx _editRx = ProfileEditRx(
    empty: EditProfileResponseModel(), // kosongkan sesuai modelmu
    dataFetcher: BehaviorSubject<EditProfileResponseModel>(),
  );

  ProfileModel? _profile;
  bool _loading = false; // untuk fetch
  bool _saving = false; // untuk edit/update
  String? _error;
  String? _lastRole; // simpan role terakhir untuk re-fetch

  ProfileModel? get profile => _profile;
  bool get isLoading => _loading;
  bool get isSaving => _saving;
  String? get error => _error;

  /// Fetch profile berdasarkan role
  Future<void> fetchProfile(String role) async {
    _lastRole = role; // simpan untuk re-fetch setelah edit
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _rx.fetchProfile(role: role);

      if (result is MahasiswaProfileResponseModel) {
        final m = result.data.mahasiswa;
        final raw = (m.avatar ?? '').trim();
        final buster = DateTime.now().millisecondsSinceEpoch;
        final avatarUrl = raw.isEmpty ? '' : '$raw?ts=$buster';

        _profile = ProfileModel(
          name: m.nama ?? '',
          avatar: avatarUrl,
          role: "PPDS",
          university: m.universitas?.nama ?? '',
          major: m.jurusan?.toString() ?? '',
          semester: m.tahunAngkatan ?? '',
          hospital: '',
          email: result.data.email,
          phone: m.noTelp ?? '',
          gender: m.jenisKelamin ?? '',
          address: m.alamat ?? '',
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
          hospital: '',
          email: result.data.email,
          phone: k.noTelp?.toString() ?? '',
          gender: '',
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

  Future<bool> editProfile(ProfileEditRequestModel request) async {
    _saving = true;
    _error = null;
    notifyListeners();
    try {
      final resp = await _editRx.call(request: request);

      // Hapus cache URL lama (kalau ada)
      final oldUrl = _profile?.avatar ?? '';
      if (oldUrl.isNotEmpty) {
        final img = NetworkImage(oldUrl);
        await img.evict(); // buang dari cache
      }

      if ((_lastRole ?? '').isNotEmpty) {
        await fetchProfile(_lastRole!);
      }

      _saving = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _saving = false;
      notifyListeners();
      return false;
    }
  }
}
