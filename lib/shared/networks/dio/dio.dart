import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/shared/networks/dio/log.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/utils/di.dart';

import '../../../auth_stripper_interceptor.dart';

final class DioSingleton {
  static final DioSingleton _singleton = DioSingleton._internal();
  static CancelToken cancelToken = CancelToken();
  DioSingleton._internal();

  static DioSingleton get instance => _singleton;

  late Dio dio;

  void create() {
    BaseOptions options = BaseOptions(
      baseUrl: url,
      connectTimeout: const Duration(milliseconds: 100000),
      receiveTimeout: const Duration(milliseconds: 100000),
      headers: {
        NetworkConstants.ACCEPT: NetworkConstants.ACCEPT_TYPE,
        NetworkConstants.ACCEPT_LANGUAGE: appData.read(kKeyCountryCode) ?? "pt",
        NetworkConstants.APP_KEY: NetworkConstants.APP_KEY_VALUE,
      },
      // (opsional) supaya 3xx tidak dilempar sebagai exception:
      followRedirects: false,
      validateStatus: (status) => status != null && status < 500,
    );
    dio =
        Dio(options)
          ..interceptors.add(Logger())
          ..interceptors.add(AuthStripperInterceptor()); // <<<<<<
  }

  void update(String auth) {
    final headers = {
      NetworkConstants.ACCEPT: NetworkConstants.ACCEPT_TYPE,
      NetworkConstants.ACCEPT_LANGUAGE: appData.read(kKeyLanguage) ?? "pt",
      NetworkConstants.APP_KEY: NetworkConstants.APP_KEY_VALUE,
    };

    // hanya set Authorization kalau token-nya ada & tidak kosong
    if (auth.isNotEmpty) {
      headers[NetworkConstants.AUTHORIZATION] = "Bearer $auth";
    }

    dio =
        Dio(
            BaseOptions(
              baseUrl: url,
              responseType: ResponseType.json,
              headers: headers,
              connectTimeout: const Duration(milliseconds: 100000),
              receiveTimeout: const Duration(milliseconds: 100000),
              followRedirects: false,
              validateStatus: (status) => status != null && status < 500,
            ),
          )
          ..interceptors.add(Logger())
          ..interceptors.add(AuthStripperInterceptor()); // <<<<<<
  }

  void updateLanguage(String countryCode) {
    if (kDebugMode) {
      print("Dio update $countryCode");
    }
    BaseOptions options = BaseOptions(
      baseUrl: url,
      responseType: ResponseType.json,
      headers: {
        NetworkConstants.ACCEPT: NetworkConstants.ACCEPT_TYPE,
        NetworkConstants.ACCEPT_LANGUAGE: countryCode,
        NetworkConstants.APP_KEY: NetworkConstants.APP_KEY_VALUE,
        NetworkConstants.AUTHORIZATION:
            "Bearer ${appData.read(kKeyAccessToken)} ",
      },
      connectTimeout: const Duration(milliseconds: 100000),
      receiveTimeout: const Duration(milliseconds: 100000),
    );
    dio = Dio(options)..interceptors.add(Logger());
  }

  /// Removes the AUTHORIZATION header from the Dio instance
  void removeAuthorizationHeader() {
    dio.options.headers.remove(NetworkConstants.AUTHORIZATION);
  }
}

Future<Response> postHttp(String path, [dynamic data, Options? options]) =>
    DioSingleton.instance.dio.post(
      path,
      data: data,
      options: options,
      cancelToken: DioSingleton.cancelToken,
    );

Future<Response> putHttp(String path, [dynamic data, Options? options]) =>
    DioSingleton.instance.dio.put(
      path,
      data: data,
      options: options,
      cancelToken: DioSingleton.cancelToken,
    );

Future<Response> getHttp(String path, [dynamic data, Options? options]) =>
    DioSingleton.instance.dio.get(
      path,
      queryParameters: data,
      options: options,
      cancelToken: DioSingleton.cancelToken,
    );

Future<Response> deleteHttp(String path, [dynamic data, Options? options]) =>
    DioSingleton.instance.dio.delete(
      path,
      data: data,
      options: options,
      cancelToken: DioSingleton.cancelToken,
    );
