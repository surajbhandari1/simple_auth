import 'package:dio/dio.dart';
import 'package:simple_auth/core/constants/api_constants.dart';
import 'package:simple_auth/core/base_response/api_response.dart';

import '../entities/request/signup_request.dart';
import '../entities/response/signup_response.dart';

class SignupRepository {
  final Dio _dio;

  SignupRepository(this._dio);

  Future<ApiResponse<SignupResponse>> signup(SignupRequest request) async {
    try {
      final response = await _dio.post(
        ApiConstants.signup,
        data: request.toJson(),
      );
      return Success(SignupResponse.fromJson(response.data));
    } on DioException catch (e) {
      return Error(e.message ?? 'Unknown Dio error');
    } catch (e) {
      return Error(e.toString());
    }
  }
}
