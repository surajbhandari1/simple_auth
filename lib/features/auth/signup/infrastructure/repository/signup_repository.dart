import 'package:dio/dio.dart';
import 'package:simple_auth/core/config/dio_client.dart';
import 'package:simple_auth/core/constants/api_constants.dart';
import 'package:simple_auth/core/base_response/api_response.dart';
import 'package:simple_auth/features/auth/signup/infrastructure/entities/request/signup_request.dart';
import 'package:simple_auth/features/auth/signup/infrastructure/entities/response/signup_response.dart';

class SignupRepository {
  final Dio _dio = DioClient.instance;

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
