import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:urolog/features/konsulen/home/data/services/dashboard_card_konsulen_api.dart';
import 'package:urolog/features/konsulen/home/model/DashboardCardKonsulenResponse.dart';
import 'package:urolog/features/ppds/home/data/services/dashboard_card_ppds_api.dart';
import 'package:urolog/features/ppds/home/model/dashboard_card_ppds_response.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class DashboardCardKonsulenRx
    extends RxResponseInt<DashboardCardKonsulenResponse> {
  final api = DashboardCardKonsulenApi.instance;
  DashboardCardKonsulenRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<DashboardCardKonsulenResponse> fetchDashboardData() async {
    try {
      DashboardCardKonsulenResponse data = await api.call();
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  Future<DashboardCardKonsulenResponse> handleSuccessWithReturn(data) async {
    DashboardCardKonsulenResponse response = data;
    ToastUtil.showShortToast('Data Fetched ✔');
    return response;
  }

  @override
  DashboardCardKonsulenResponse handleErrorWithReturn(error) {
    ToastUtil.showShortToast('Login Failuar ❌');

    DashboardCardKonsulenResponse errorResponse = DashboardCardKonsulenResponse();
    if (error is DioException) {
      if (error.response != null && error.response!.statusCode == 422) {
        final errorData = error.response!.data;
        final errorMessage =
            errorData['message'] ?? "An unknown error occurred";
        ToastUtil.showLongToast(errorMessage);
      } else if (error.response!.statusCode == 404) {
        final errorData = error.response!.data;
        final errorMessage =
            errorData['message'] ?? "An unknown error occurred";

        ToastUtil.showLongToast(errorMessage);
      } else {
        final errorData = error.response!.data;
        final errorMessage =
            errorData['message'] ?? "An unknown error occurred";
        ToastUtil.showLongToast(errorMessage);
      }
    } else {
      // log("Error ====> $error");
    }

    dataFetcher.sink.addError(error);
    return errorResponse;
  }
}
