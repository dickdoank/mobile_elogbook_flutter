import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/features/auth/data/services/login_api.dart';
import 'package:urolog/features/auth/data/services/login_local_service.dart';
import 'package:urolog/features/auth/data/services/profile_api.dart';
import 'package:urolog/features/auth/model/local/login_local_model.dart';
import 'package:urolog/features/auth/model/login_response_model.dart';
import 'package:urolog/features/auth/model/mahasiswa_profile_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/di.dart';
import 'package:urolog/utils/toast.dart';

import '../../../../firebase/fcm_service.dart';

final class LoginRx extends RxResponseInt<LoginResponseModel> {
  final api = LoginApi.instance;
  final profileApi = ProfileApi.instance;

  LoginRx({required super.empty, required super.dataFetcher});

  ValueStream<LoginResponseModel> get getFileData => dataFetcher.stream;

  Future<LoginResponseModel> login({
    required String studentID,
    required String password,
  }) async {
    try {
      final fcmToken = await FcmService.instance.requestFcmToken();

      final LoginResponseModel data = await api.login(
        studentID: studentID,
        password: password,
        fcmToken: fcmToken,
      );

      return await handleSuccessWithReturn(data);
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  Future<Response?> getProfile({required String role}) async {
    try {
      final dynamic data = await profileApi.profile(role: role);
      return data;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<LoginResponseModel> handleSuccessWithReturn(dynamic data) async {
    final LoginResponseModel response = data as LoginResponseModel;

    // simpan token
    final String? accessToken = response.accessToken;
    await appData.write(kKeyAccessToken, accessToken);
    if (accessToken != null && accessToken.isNotEmpty) {
      DioSingleton.instance.update(accessToken);
    }

    if (response.user is MahasiswaUser) {
      // =======================
      // USER: PPDS (Mahasiswa)
      final user = response.user as MahasiswaUser;

      await appData.write(kKeyIsLoggedIn, true);
      await appData.write(kKeyUserID, user.id);
      await appData.write(kKeyAvatar, user.mahasiswa.avatar);
      await hiveBox.put(kKeyUserID, user.id);

      await appData.write(kKeyName, user.name);
      await appData.write(kKeyAvatar, user.mahasiswa.avatar);
      await appData.write(kKeyRoleName, "PPDS");
      await appData.write(kKeyMajorName, "Urologi");

      final int? mahasiswaId = user.mahasiswa.id;

      final String? hospitalId =
          (user.mahasiswa.pelatihans?.isNotEmpty ?? false)
              ? user
                  .mahasiswa
                  .pelatihans!
                  .first
                  .pelatihanMahasiswa
                  ?.rumahSakitId
                  ?.toString()
              : null;

      await appData.write('kKeyMahasiswaID', mahasiswaId);
      await hiveBox.put('kKeyMahasiswaID', mahasiswaId);

      await appData.write(kKeyRumahSakitID, hospitalId);
      await hiveBox.put(kKeyRumahSakitID, hospitalId);

      await appData.write(kKeyUniversityID, user.mahasiswa.universitasId);
      await hiveBox.put('kKeyUnivesityID', user.mahasiswa.universitasId);

      log(
        '[LoginRx] Saved hospitalId=$hospitalId '
        '(const:$kKeyRumahSakitID & literal:kKeyRumahSakitID)',
      );

      // --- (Opsional) Ambil profil tambahan
      final profileResp = await getProfile(role: "PPDS");
      if (profileResp != null) {
        try {
          final prof = MahasiswaProfileResponseModel.fromJson(profileResp.data);
          await appData.write(
            kKeySemesterName,
            prof.data.mahasiswa.tahunAngkatan,
          );
          await appData.write(
            kKeyUniversityName,
            prof.data.mahasiswa.universitas?.nama,
          );
        } catch (e) {
          await appData.write(kKeyIsLoggedIn, false);
          DioSingleton.instance.update("");
          log('Error parsing/saving profile: $e');
        }
      } else {
        log('Failed to fetch profile (PPDS)');
      }

      // --- Simpan untuk LoginLocalService
      final item = LoginLocalModel(
        id: user.id?.toString() ?? '',
        image: "",
        userEmail: user.email?.toString() ?? "",
        userName: user.username?.toString() ?? "",
        userPhone: "",
        semesterName: user.mahasiswa.tahunAngkatan,
        majorName: user.mahasiswa.jurusan,
        universityName: user.mahasiswa.universitas?.nama,
      );
      await LoginLocalService.addToLogin(item: item);
    } else if (response.user is KonsulenUser) {
      // ===================
      // USER: Konsulen
      // ===================
      final user = response.user as KonsulenUser;

      await appData.write(kKeyIsLoggedIn, true);
      await appData.write(kKeyUserID, user.id);
      await appData.write(kKeyName, user.name);
      await appData.write(kKeyRoleName, "Konsulen");
      await appData.write(kKeyKonsulenId, user.konsulen.id);

      // 🔧 FIX: gunakan properti avatar yang benar (bukan cascade ..)
      await appData.write(kKeyUrlProfile, user.konsulen.avatar);

      final rumahSakits = user.konsulen.rumah_sakits;
      if (rumahSakits != null && rumahSakits.isNotEmpty) {
        await appData.write(kKeyKonsulenRsId, rumahSakits[0].id);
        print("ID RS Konsulen: ${rumahSakits[0].id}");
      } else {
        await appData.write(kKeyKonsulenRsId, null);
        print("Tidak ada rumah sakit tersedia untuk konsulen ini");
      }

      print("ID Konsulen: ${user.konsulen.id}");

      // (opsional) ambil profil tambahan
      await getProfile(role: "Konsulen").then((value) async {
        if (value != null) {
          try {
            await appData.write(kKeyMajorName, '');
            await appData.write(kKeyUniversityName, "");
            // parse KonsulenProfileResponseModel jika dibutuhkan
          } catch (e) {
            DioSingleton.instance.update("");
            log('Error saving profile image or phone: $e');
          }
        } else {
          log('Failed to fetch profile');
        }
      });

      // (opsional) simpan ke LoginLocalService seperti PPDS
      final item = LoginLocalModel(
        id: user.id?.toString() ?? '',
        image: user.konsulen.avatar ?? "",
        userEmail: user.email ?? "",
        userName: user.username ?? "",
        userPhone: "",
        semesterName: "",
        majorName: "",
        universityName: "",
      );
      await LoginLocalService.addToLogin(item: item);
    } else {
      ToastUtil.showShortToast(
        '❌ You Don\'t Have Any Permission To Access Mobile Application',
      );
      return LoginResponseModel();
    }

    if (accessToken != null && accessToken.isNotEmpty) {
      DioSingleton.instance.update(accessToken);
    }
    ToastUtil.showShortToast('✔ Login Success');
    return response;
  }

  @override
  LoginResponseModel handleErrorWithReturn(dynamic error) {
    ToastUtil.showShortToast('Login Failure ❌');

    // Kamu bisa buka blok di bawah kalau mau parsing error Dio.
    // if (error is DioException) {
    //   final code = error.response?.statusCode;
    //   final msg = error.response?.data?['message'] ?? 'Unknown error';
    //   log('Login error: $code $msg');
    // }

    final LoginResponseModel errorResponse = LoginResponseModel();
    dataFetcher.sink.addError(error);
    return errorResponse;
  }
}
