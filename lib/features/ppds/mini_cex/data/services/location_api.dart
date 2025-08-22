import 'package:dio/dio.dart';

import 'package:urolog/features/ppds/mini_cex/model/focus_exam_response_model.dart';
import 'package:urolog/features/ppds/mini_cex/model/location_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class LocationApi {
  LocationApi._internal();
  static final LocationApi _singleton = LocationApi._internal();
  static LocationApi get instance => _singleton;

  Future<LocationResponseModel> call() async {
    try {
      Response response = await postHttp(Endpoints.location());

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = LocationResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
