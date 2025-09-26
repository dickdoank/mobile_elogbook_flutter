import 'dart:developer';
import 'package:rxdart/rxdart.dart';
import 'package:urolog/features/auth/data/services/profile_edit_api.dart';

import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import '../../../../database/model/profile/edit_profile_request.dart';
import '../../model/edit_profile_response_model.dart';

final class ProfileEditRx extends RxResponseInt<EditProfileResponseModel> {
  final api = ProfileEditApi.instance;

  ProfileEditRx({required super.empty, required super.dataFetcher});

  ValueStream<EditProfileResponseModel> get stream => dataFetcher.stream;

  Future<EditProfileResponseModel> call({
    required ProfileEditRequestModel request,
  }) async {
    try {
      final resp = await api.call(request);
      return await handleSuccessWithReturn(resp);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<EditProfileResponseModel> handleSuccessWithReturn(data) async {
    log('Edit Profile success');
    // ToastUtil.showShortToast('Berhasil memproses ✔');
    return data;
  }

  @override
  Future<EditProfileResponseModel> handleErrorWithReturn(error) async {
    log('Edit Profile failed: $error');
    // ToastUtil.showShortToast('Gagal memproses ❌');
    return empty;
  }
}
