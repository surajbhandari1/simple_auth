import 'package:dio/dio.dart';
import 'package:simple_auth/core/config/dio_client.dart';
import 'package:simple_auth/core/constants/api_constants.dart';
import 'package:simple_auth/features/auth/login/infrastructure/entities/request/login_request.dart';
import 'package:simple_auth/features/auth/login/infrastructure/entities/response/login_response.dart';

import '../../../../../core/base_response/api_response.dart';


class LoginRepository {
  final Dio _dio = DioClient.instance;

  Future<ApiResponse<LoginResponse>> login(LoginRequest loginRequest) async {
    try {
      final response = await _dio.post(
        ApiConstants.login,
        data: loginRequest.toJson(),
      );
      return Success(LoginResponse.fromJson(response.data));
    } on DioException catch (e) {
      return Error(e.message ?? 'Unknown Dio error');
    } catch (e) {
      return Error(e.toString());
    }
  }
}
