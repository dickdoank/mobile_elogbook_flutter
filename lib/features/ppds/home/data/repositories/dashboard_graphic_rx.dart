import 'package:rxdart/rxdart.dart';
import 'package:urolog/features/ppds/home/data/services/dashboard_ppds_api.dart';
import 'package:urolog/features/ppds/home/model/dashboard_chart_ppds_response.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class DashboardGraphicRx
    extends RxResponseInt<DashboardChartPPPDSResponseModel> {
  final api = DashboardPpdsApi.instance;
  DashboardGraphicRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<DashboardChartPPPDSResponseModel> fetchDashboardData({
    required String periodicFilter,
    required String showUpChart,
  }) async {
    try {
      DashboardChartPPPDSResponseModel data = await api.getProcedureLogChart(
        periodicFilter: periodicFilter,
        showUpChart: showUpChart,
      );
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<DashboardChartPPPDSResponseModel> handleSuccessWithReturn(data) async {
    DashboardChartPPPDSResponseModel response = data;
    ToastUtil.showShortToast('Data Fetched ✔');
    return response;
  }

  @override
  dynamic handleErrorWithReturn(error) {
    ToastUtil.showShortToast('Login Failuar ❌');

    // DashboardChartPPPDSResponseModel errorResponse = DashboardChartPPPDSResponseModel();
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
    //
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
    return error;
  }
}
