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
    ToastUtil.showShortToast('Login Failure ❌');

    return error;
  }
}
