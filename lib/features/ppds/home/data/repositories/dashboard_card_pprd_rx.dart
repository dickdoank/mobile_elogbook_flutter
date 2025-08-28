import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:urolog/features/ppds/home/data/services/dashboard_card_ppds_api.dart';
import 'package:urolog/features/ppds/home/model/dashboard_card_ppds_response.dart';
import 'package:urolog/features/ppds/home/model/dashboard_ppds_response.dart';
import 'package:urolog/features/ppds/home/data/services/dashboard_ppds_api.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class DashboardCardPprdRx
    extends RxResponseInt<DashboardCardPpdsResponse> {
  final api = DashboardCardPpdsApi.instance;
  DashboardCardPprdRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<DashboardCardPpdsResponse> fetchDashboardData() async {
    try {
      DashboardCardPpdsResponse data = await api.call();
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  Future<DashboardCardPpdsResponse> handleSuccessWithReturn(data) async {
    DashboardCardPpdsResponse response = data;
    ToastUtil.showShortToast('Data Fetched ✔');
    return response;
  }

  @override
  DashboardCardPpdsResponse handleErrorWithReturn(error) {
    ToastUtil.showShortToast('Login Failuar ❌');

    DashboardCardPpdsResponse errorResponse = DashboardCardPpdsResponse();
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
