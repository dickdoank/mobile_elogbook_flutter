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
    empty: EditProfileResponseModel(),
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
  String? get lastRole => _lastRole;

  /// Versi lama (tetap disediakan): fetch dengan role eksplisit
  Future<void> fetchProfile(String role) async {
    _lastRole = role;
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
          dob: m.tanggalLahir ?? '',
          email: result.data.email,
          phone: m.noTelp ?? '',
          gender: m.jenisKelamin ?? '',
          address: m.alamat ?? '',
        );
      } else if (result is KonsulenProfileResponseModel) {
        final k = result.data?.konsulen;
        final raw = (k?.avatar ?? '').trim();
        final buster = DateTime.now().millisecondsSinceEpoch;
        final avatarUrl = raw.isEmpty ? '' : '$raw?ts=$buster';

        _profile = ProfileModel(
          name: k?.nama ?? '',
          avatar: avatarUrl,
          role: "Konsulen",
          university: k?.universitas?.nama ?? '',
          major: k?.spesialisasi ?? '',
          semester: '',
          hospital: '',
          dob: '',
          email: result.data?.email ?? '',
          phone: k?.noTelp?.toString() ?? '',
          gender: '',
          address: k?.alamat?.toString() ?? '',
          spesialisasi: k?.spesialisasi,
        );
      } else {
        _error = 'Tipe respons tidak dikenali.';
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Versi baru: otomatis deteksi PPDS/Konsulen.
  /// - preferredRole bisa diisi "PPDS" atau "Konsulen" untuk prioritas.
  /// - Kalau gagal / modelnya tidak cocok, akan fallback ke role lain.
  Future<void> fetchProfileAuto({String? preferredRole}) async {
    _loading = true;
    _error = null;
    notifyListeners();

    // Urutan percobaan
    final List<String> tryOrder =
        (preferredRole == null)
            ? const ['PPDS', 'Konsulen']
            : (preferredRole.toLowerCase() == 'ppds'
                ? const ['PPDS', 'Konsulen']
                : const ['Konsulen', 'PPDS']);

    dynamic lastErr;

    for (final role in tryOrder) {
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
            dob: m.tanggalLahir ?? '',
            hospital: '',
            email: result.data.email,
            phone: m.noTelp ?? '',
            gender: m.jenisKelamin ?? '',
            address: m.alamat ?? '',
          );
          _lastRole = 'PPDS';
          lastErr = null;
          break;
        }

        if (result is KonsulenProfileResponseModel) {
          final k = result.data?.konsulen;
          final raw = (k?.avatar ?? '').trim();
          final buster = DateTime.now().millisecondsSinceEpoch;
          final avatarUrl = raw.isEmpty ? '' : '$raw?ts=$buster';

          _profile = ProfileModel(
            name: k?.nama ?? '',
            avatar: avatarUrl,
            role: "Konsulen",
            university: k?.universitas?.nama ?? '',
            major: k?.spesialisasi ?? '',
            semester: '',
            hospital: '',

            email: result.data?.email ?? '',
            phone: k?.noTelp?.toString() ?? '',
            gender: '',
            address: k?.alamat?.toString() ?? '',
            spesialisasi: k?.spesialisasi,
          );
          _lastRole = 'Konsulen';
          lastErr = null;
          break;
        }

        // kalau tipe tidak cocok, simpan kesalahan ringan dan lanjut coba role lain
        lastErr = 'Tipe respons tidak dikenali untuk role $role';
      } catch (e) {
        // simpan error terakhir lalu lanjut ke role lain
        lastErr = e;
      }
    }

    if (_profile == null && lastErr != null) {
      _error = lastErr.toString();
    }

    _loading = false;
    notifyListeners();
  }

  Future<bool> editProfile(ProfileEditRequestModel request) async {
    _saving = true;
    _error = null;
    notifyListeners();
    try {
      final resp = await _editRx.call(request: request);
      // resp bisa kamu cek kalau butuh

      // Hapus cache URL lama (kalau ada)
      final oldUrl = _profile?.avatar ?? '';
      if (oldUrl.isNotEmpty) {
        final img = NetworkImage(oldUrl);
        await img.evict(); // buang dari cache
      }

      // re-fetch sesuai role terakhir / fallback auto
      if ((_lastRole ?? '').isNotEmpty) {
        await fetchProfileAuto(preferredRole: _lastRole);
      } else {
        await fetchProfileAuto();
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
