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
    await appData.write(kKeyUserID, data.user?.id);
    await appData.write(kKeyIsLoggedIn, true);
    await appData.write(kKeyName, data.user?.name);
    // await appData.write(kKeyRoleName, data.user!.roles?[0].roleName);
    await appData.write(
      kKeyRoleName,
      data.user!.mahasiswa != null ? "PPDS" : "Konsulen",
    );
    await appData.write(kKeySemesterName, data.user!.mahasiswa?.tahunAngkatan);
    await appData.write(kKeyMajorName, data.user!.mahasiswa?.jurusan);
    await appData.write(
      kKeyUniversityName,
      data.user!.mahasiswa?.universitas?.nama,
    );

    final item = LoginLocalModel(
      id: response.user!.roles![0].details!.userId!,
      image: "",
      userEmail: response.user!.email.toString(),
      userName: response.user!.username.toString(),
      userPhone: "",
      semesterName: response.user!.mahasiswa?.tahunAngkatan,
      majorName: response.user!.mahasiswa?.jurusan,
      universityName: response.user!.mahasiswa?.universitas?.nama,
    );

    await LoginLocalService.addToLogin(item: item);

    DioSingleton.instance.update(accessToken!);
    ToastUtil.showShortToast('Login Success ✔');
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
