import 'dart:developer';

import 'package:urolog/features/konsulen/home/model/dashboard_konsulen_response.dart';
import 'package:urolog/shared/networks/rx_base.dart';

final class DashboardKonsulenRx
    extends RxResponseInt<DashboardKonsulenResponse> {
  DashboardKonsulenRx({required super.empty, required super.dataFetcher});
}
