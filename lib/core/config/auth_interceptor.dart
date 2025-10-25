import 'package:dio/dio.dart';
import 'package:simple_auth/core/utils/secure_storage_service.dart';
import 'package:simple_auth/features/auth/application/auth_cubit.dart';

import '../../features/login/infrastructure/entities/response/login_response.dart';

class AuthInterceptor extends Interceptor {
  final Dio dio;
  final SecureStorageService secureStorageService;
  final AuthCubit authCubit;

  AuthInterceptor(this.dio, this.secureStorageService, this.authCubit);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final loginResponse = await secureStorageService.getLoginResponse();
    if (loginResponse != null && loginResponse.accessToken.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer ${loginResponse.accessToken}';
    }
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      final currentLoginResponse = await secureStorageService.getLoginResponse();
      if (currentLoginResponse != null && currentLoginResponse.refreshToken.isNotEmpty) {
        try {
          final response = await dio.post(
            '/auth/refresh-token', //  refresh token endpoint
            data: {'refreshToken': currentLoginResponse.refreshToken},
            options: Options(headers: {'Authorization': 'Bearer ${currentLoginResponse.refreshToken}'}),
          );

          if (response.statusCode == 200) {
            final newLoginResponse = LoginResponse.fromJson(response.data);
            await secureStorageService.saveLoginResponse(newLoginResponse);

            // Retry the original request with the new access token
            err.requestOptions.headers['Authorization'] = 'Bearer ${newLoginResponse.accessToken}';
            return handler.resolve(await dio.fetch(err.requestOptions));
          }
        } on DioException catch (e) {
          // Refresh token failed, log out user
          await authCubit.logout();
          return handler.next(e);
        }
      }
      // No refresh token or refresh token was empty, log out user
      await authCubit.logout();
    }
    super.onError(err, handler);
  }
}
