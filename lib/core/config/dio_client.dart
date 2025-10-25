import 'package:dio/dio.dart';
import 'package:simple_auth/core/constants/api_constants.dart';
import 'package:simple_auth/core/config/auth_interceptor.dart';
import 'package:simple_auth/core/utils/secure_storage_service.dart';
import 'package:simple_auth/features/auth/application/auth_cubit.dart';

class DioClient {
  final Dio _dio;
  final AuthCubit _authCubit;
  final SecureStorageService _secureStorageService;

  DioClient(this._authCubit, this._secureStorageService) : _dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      responseType: ResponseType.json,
    ),
  ) {
    _dio.interceptors.add(AuthInterceptor(_dio, _secureStorageService, _authCubit));
    _dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestBody: true,
        responseBody: true,
      ),
    );
  }

  Dio get dio => _dio;
}

