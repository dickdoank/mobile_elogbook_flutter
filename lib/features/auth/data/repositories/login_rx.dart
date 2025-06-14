import 'dart:developer';

import 'package:rxdart/streams.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/features/auth/data/services/login_api.dart';
import 'package:urolog/features/auth/data/services/login_local_service.dart';
import 'package:urolog/features/auth/model/local/login_local_model.dart';
import 'package:urolog/features/auth/model/login_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/di.dart';
import 'package:urolog/utils/toast.dart';

final class LoginRx extends RxResponseInt<LoginResponseModel> {
  final api = LoginApi.instance;

  LoginRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<LoginResponseModel> login({
    required String studentID,
    required String password,
  }) async {
    try {
      LoginResponseModel data = await api.login(
        studentID: studentID,
        password: password,
      );
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(data) async {
    log('message');
    LoginResponseModel response = data;
    String? accessToken = data.accessToken;
    await appData.write(kKeyAccessToken, accessToken);

    if (data.user is MahasiswaUser) {
      final user = data.user as MahasiswaUser;
      await appData.write(kKeyUserID, user.id);
      await hiveBox.put(kKeyUserID, user.id);
      await appData.write(kKeyIsLoggedIn, true);
      await appData.write(kKeyName, user.name);
      await appData.write(kKeyRoleName, "PPDS");
      // await appData.write(kKeySemesterName, user.mahasiswa.tahunAngkatan);
      await appData.write(kKeySemesterName, '2025');
      // await appData.write(kKeyMajorName, user.mahasiswa.jurusan);
      await appData.write(kKeyMajorName, 'Urologi');
      // await appData.write(kKeyUniversityName, user.mahasiswa.universitas?.nama);
      await appData.write(kKeyUniversityName, 'Universitas Indonesia');

      final item = LoginLocalModel(
        id: user.id.toString(),
        image: "",
        userEmail: user.email.toString(),
        userName: user.username.toString(),
        userPhone: "",
        semesterName: user.mahasiswa.tahunAngkatan,
        majorName: user.mahasiswa.jurusan,
        universityName: user.mahasiswa.universitas?.nama,
      );
      await LoginLocalService.addToLogin(item: item);
    } else if (data.user is KonsulenUser) {
      final user = data.user as KonsulenUser;
      await appData.write(kKeyUserID, user.id);
      await appData.write(kKeyIsLoggedIn, true);
      await appData.write(kKeyName, user.name);
      await appData.write(kKeyRoleName, "Konsulen");
      await appData.write(kKeyMajorName, 'RS Bunda Margonda');
      // await appData.write(kKeyUniversityName, user.mahasiswa.universitas?.nama);
      await appData.write(kKeyUniversityName, 'Universitas Indonesia');
      // await appData.write(
      //   kKeyHospitalName,
      //   user.konsulen.rumahSakits != null &&
      //           user.konsulen.rumahSakits!.isNotEmpty
      //       ? user.konsulen.rumahSakits![0].nama
      //       : null,
      // );
      // await appData.write(kKeyUniversityName, user.konsulen.lulusan);

      // You can create a LoginLocalModel for Konsulen if needed
    } else {
      ToastUtil.showShortToast(
        '❌ You Don\'t Have Any Permission To Access Mobile Application',
      );
      LoginResponseModel errorResponse = LoginResponseModel();
      return errorResponse;
    }

    DioSingleton.instance.update(accessToken!);
    ToastUtil.showShortToast('✔ Login Success');
    return response;
  }

  @override
  handleErrorWithReturn(error) {
    ToastUtil.showShortToast('Login Failuar ❌');

    LoginResponseModel errorResponse = LoginResponseModel();
    // if (error is DioException) {
    //   if (error.response != null && error.response!.statusCode == 422) {
    //     final errorData = error.response!.data;
    //     final errorMessage =
    //         errorData['message'] ?? "An unknown error occurred";
    //     ToastUtil.showLongToast(errorMessage);
    //   } else if (error.response!.statusCode == 404) {
    //     final errorData = error.response!.data;
    //     final errorMessage =
    //         errorData['message'] ?? "An unknown error occurred";

    //     ToastUtil.showLongToast(errorMessage);
    //   } else {
    //     final errorData = error.response!.data;
    //     final errorMessage =
    //         errorData['message'] ?? "An unknown error occurred";
    //     ToastUtil.showLongToast(errorMessage);
    //   }
    // } else {
    //   // log("Error ====> $error");
    // }

    dataFetcher.sink.addError(error);
    return errorResponse;
  }
}
