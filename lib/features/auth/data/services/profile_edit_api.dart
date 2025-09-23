import 'package:dio/dio.dart';

import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

import '../../../../database/model/profile/edit_profile_request.dart';
import '../../model/edit_profile_response_model.dart';

final class ProfileEditApi {
  ProfileEditApi._internal();
  static final ProfileEditApi _singleton = ProfileEditApi._internal();
  static ProfileEditApi get instance => _singleton;

  Future<EditProfileResponseModel> call(
    ProfileEditRequestModel requestData,
  ) async {
    try {
      final formData = await requestData.toFormData();

      Response response = await postHttp(
        Endpoints.profileEdit(),
        formData,
        Options(contentType: 'multipart/form-data'),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = EditProfileResponseModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
