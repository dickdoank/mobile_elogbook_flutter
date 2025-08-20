import 'dart:developer';

import 'package:rxdart/streams.dart';
import 'package:urolog/database/model/konsulen/konsulen_reqyest_model.dart';
import 'package:urolog/database/model/procedure/level_of_complexity_request_model.dart';

import 'package:urolog/database/model/procedure/procedure_group_action_request_model.dart';
import 'package:urolog/features/ppds/epa_assessment/data/services/konsulen_api.dart';
import 'package:urolog/features/ppds/epa_assessment/model/konsulen_response_model.dart';
import 'package:urolog/features/ppds/epa_assessment/model/level_of_complexity_response_model.dart';

import 'package:urolog/shared/networks/rx_base.dart';

import 'package:urolog/utils/toast.dart';

import '../services/level_of_complexity_api.dart';

final class KonsulenRx extends RxResponseInt<KonsulenResponseModel> {
  final api = KonsulenApi.instance;

  KonsulenRx({required super.empty, required super.dataFetcher});
  ValueStream get getFileData => dataFetcher.stream;

  Future<KonsulenResponseModel> call({required String keyValue}) async {
    try {
      final req = KonsulenRequestModel(
        showRelatedData: false,
        filterData: true,
        keyName: "rumahSakits.id",
        keyOperator: "=",
        keyValue: keyValue,
        orderBy: "id",
        orderType: "asc",
      );
      // req.usePaginator = true;
      // req.orderBy = "someField";

      final data = await KonsulenApi.instance.call(req);
      // ProcedureResponseModel data = await api.call();
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(data) async {
    log('message');
    KonsulenResponseModel response = data;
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
    ToastUtil.showShortToast('Procedure Success ✔');
    return response;
  }

  @override
  handleErrorWithReturn(error) {
    ToastUtil.showShortToast('Procedure Failed ❌');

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
