// dio_auth_stripper.dart
import 'package:dio/dio.dart';

import 'shared/networks/endpoints.dart';

class AuthStripperInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // `options.path` = path relatif (mis. "auth/loginToken")
    // `options.uri.path` = path absolut (mis. "/api/auth/loginToken")
    final p = options.path.toLowerCase();
    if (p.endsWith(Endpoints.login().toLowerCase()) ||
        p.contains('auth/logintoken')) {
      options.headers.remove('Authorization');
    }
    handler.next(options);
  }
}
