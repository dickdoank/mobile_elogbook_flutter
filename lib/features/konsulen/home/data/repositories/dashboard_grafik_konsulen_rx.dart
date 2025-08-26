import 'package:dio/dio.dart' show DioException;
import 'package:rxdart/streams.dart';
import 'package:urolog/features/konsulen/home/data/services/dashboard_konsulen_api.dart';
import 'package:urolog/features/konsulen/home/model/dasboard_grafik_konsulen_response.dart';
import 'package:urolog/features/konsulen/home/model/dashboard_konsulen_response.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart' show ToastUtil;

final class DashboarGrafikdKonsulenRx
    extends RxResponseInt<DasboardGrafikKonsulenResponse> {
  final api = DashboardKonsulenApi.instance;
  DashboarGrafikdKonsulenRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<DasboardGrafikKonsulenResponse> fetchDashboardData() async {
    try {
      DasboardGrafikKonsulenResponse data =
          await api.getProcedureLogChartKonsulen();
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<DasboardGrafikKonsulenResponse> handleSuccessWithReturn(data) async {
    DasboardGrafikKonsulenResponse response = data;
    ToastUtil.showShortToast('Data Fetched ✔');
    return response;
  }

  @override
  DasboardGrafikKonsulenResponse handleErrorWithReturn(error) {
    ToastUtil.showShortToast('Login Failuar ❌');

    // DasboardGrafikKonsulenResponse errorResponse =
    //     DasboardGrafikKonsulenResponse();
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
    return error;
  }
}
