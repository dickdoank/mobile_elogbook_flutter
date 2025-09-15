// resident_api.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/repository/model/resident/resident_request_konsulen.dart';
import 'package:urolog/features/konsulen/repository/model/resident/resident_response_model_konsulen.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class ResidentKonsulenApi {
  ResidentKonsulenApi._internal();
  static final ResidentKonsulenApi _singleton = ResidentKonsulenApi._internal();
  static ResidentKonsulenApi get instance => _singleton;

  Future<ResidentResponseModelKonsulen> fetchResidents(
    ResidentRequestKonsulen request,
  ) async {
    try {
      final data = request.toJson();

      final response = await postHttp(Endpoints.residentKonsulen(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var model = ResidentResponseModelKonsulen.fromJson(response.data);
        if (kDebugMode) {
          debugPrint("✅ ResidentApi success: ${model.dataCount} items");
        }
        return model;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
