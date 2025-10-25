import 'package:dio/dio.dart';
import 'package:simple_auth/core/constants/api_constants.dart';


import '../../../../../core/base_response/api_response.dart';
import '../entities/request/login_request.dart';
import '../entities/response/login_response.dart';


class LoginRepository {
  final Dio _dio;

  LoginRepository(this._dio);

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
