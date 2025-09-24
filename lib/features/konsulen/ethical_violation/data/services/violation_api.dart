import 'package:dio/dio.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/violation_request_model.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/violation_response_model.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class ViolationApi {
  ViolationApi._internal();
  static final ViolationApi _singleton = ViolationApi._internal();
  static ViolationApi get instance => _singleton;

  Future<ViolationResponseModel> call(ViolationRequestModel request) async {
    try {
      final file = await MultipartFile.fromFile(
        request.audioPath,
        filename: request.audioPath.split('/').last,
      );

      final formData = FormData.fromMap({
        "mahasiswa_id": request.mahasiswaId,
        "recorder_date": request.recorderDate.toIso8601String(),
        "notes": request.notes,
        "feedback_file": file,
      });

      print("===== FORM DATA =====");
      print(formData.fields);
      print(formData.files);
      print("===== END FORM DATA =====");

      final response = await postHttp(
        Endpoints.ViolationKonsulenPenilaianEtika(),
        formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ViolationResponseModel.fromJson(response.data);
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
