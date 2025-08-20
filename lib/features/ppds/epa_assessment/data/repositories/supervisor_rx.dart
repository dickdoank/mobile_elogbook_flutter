import 'dart:developer';

import 'package:rxdart/streams.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/database/model/konsulen/supervisor_request_model.dart';

import 'package:urolog/features/ppds/epa_assessment/data/services/Supervisor_api.dart';
import 'package:urolog/features/ppds/epa_assessment/model/Supervisor_response_model.dart';

import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/di.dart';
import 'package:urolog/utils/toast.dart';

final class SupervisorRx extends RxResponseInt<SupervisorResponseModel> {
  final api = SupervisorApi.instance;

  SupervisorRx({required super.empty, required super.dataFetcher});
  ValueStream get getFileData => dataFetcher.stream;

  Future<SupervisorResponseModel> call() async {
    try {
      final req = SupervisorRequestModel();
      // req.usePaginator = true;
      // req.orderBy = "someField";

      final data = await SupervisorApi.instance.call(req);
      // SupervisorResponseModel data = await api.call();
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(data) async {
    log('message');
    SupervisorResponseModel response = data;
    // String? accessToken = data.accessToken;
    // await appData.write(kKeyAccessToken, accessToken);
    // await appData.write(kKeyUserID, data.user?.username);
    // await appData.write(kKeyIsLoggedIn, true);
    // await appData.write(kKeyName, data.user?.name);
    //
    // final item = LoginLocalModel(
    //   id: response.user!.roles![0].details!.userId!,
    //   image: "",
    //   userEmail: response.user!.email.toString(),
    //   userName: response.user!.username.toString(),
    //   userPhone: "",
    // );
    //
    // await LoginLocalService.addToLogin(item: item);

    // DioSingleton.instance.update(accessToken!);
    ToastUtil.showShortToast('Supervisor Success ✔');
    return response;
  }

  @override
  handleErrorWithReturn(error) {
    ToastUtil.showShortToast('Supervisor Failed ❌');

    // LoginResponseModel errorResponse = LoginResponseModel();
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

    // dataFetcher.sink.addError(error);
    // return errorResponse;
  }
}
