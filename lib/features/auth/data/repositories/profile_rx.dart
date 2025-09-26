import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import 'package:urolog/features/auth/data/services/profile_api.dart';
import 'package:urolog/features/auth/model/mahasiswa_profile_response_model.dart';
import 'package:urolog/features/auth/model/konsulen_profile_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class ProfileRx extends RxResponseInt<dynamic> {
  final api = ProfileApi.instance;

  ProfileRx({required super.empty, required super.dataFetcher});

  ValueStream<dynamic> get stream => dataFetcher.stream;

  /// Fetch profile dari BE, role bisa 'PPDS' atau 'Konsulen'
  Future<dynamic> fetchProfile({required String role}) async {
    try {
      final Response response = await api.profile(role: role);

      if (role.toLowerCase() == "ppds") {
        final prof = MahasiswaProfileResponseModel.fromJson(response.data);
        return await handleSuccessWithReturn(prof);
      } else if (role.toLowerCase() == "konsulen") {
        final prof = KonsulenProfileResponseModel.fromJson(response.data);
        return await handleSuccessWithReturn(prof);
      } else {
        throw Exception("Unknown role: $role");
      }
    } catch (e) {
      return handleErrorWithReturn(e);
    }
  }

  @override
  Future<dynamic> handleSuccessWithReturn(dynamic data) async {
    log("[ProfileRx] Success fetch profile");
    // ToastUtil.showShortToast("✔ Profile fetched successfully");
    dataFetcher.sink.add(data);
    return data;
  }

  @override
  dynamic handleErrorWithReturn(dynamic error) {
    log("[ProfileRx] Error: $error");
    ToastUtil.showShortToast("❌ Failed to fetch profile");
    dataFetcher.sink.addError(error);
    return null;
  }
}
