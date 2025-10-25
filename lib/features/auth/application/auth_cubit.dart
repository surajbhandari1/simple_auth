import 'package:bloc/bloc.dart';
import 'package:simple_auth/core/config/dio_client.dart';
import 'package:simple_auth/core/utils/secure_storage_service.dart';
import 'package:dio/dio.dart';
import 'package:simple_auth/core/base_response/api_response.dart';

import '../../login/infrastructure/entities/response/login_response.dart';

class AuthCubit extends Cubit<ApiResponse<LoginResponse>> {
  final SecureStorageService _secureStorageService;
  late DioClient _dioClient;

  AuthCubit(this._secureStorageService) : super(const Initial()) {
    _checkAuthStatus();
  }

  void setDioClient(DioClient dioClient) {
    _dioClient = dioClient;
  }

  Dio get dio => _dioClient.dio;

  Future<void> _checkAuthStatus() async {
    emit(const Loading());
    final loginResponse = await _secureStorageService.getLoginResponse();

    if (loginResponse != null) {
      emit(Success(loginResponse));
    } else {
      emit(const Initial());
    }
  }

  Future<void> onLoginSuccess(LoginResponse loginResponse) async {
    await _secureStorageService.saveLoginResponse(loginResponse);
    emit(Success(loginResponse));
  }

  Future<void> logout() async {
    emit(const Loading());
    await _secureStorageService.deleteAllTokens();
    emit(const Initial());
  }
}
