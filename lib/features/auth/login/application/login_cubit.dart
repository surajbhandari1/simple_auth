import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_auth/core/base_response/api_response.dart';
import 'package:simple_auth/features/auth/login/infrastructure/entities/request/login_request.dart';
import 'package:simple_auth/features/auth/login/infrastructure/repository/login_repository.dart';

import '../infrastructure/entities/response/login_response.dart';

class LoginCubit extends Cubit<ApiResponse<LoginResponse>> {
  final LoginRepository _loginRepository;

  LoginCubit(this._loginRepository) : super(const Initial());

  Future<void> login(LoginRequest loginRequest) async {
    emit(const Loading());

    final result = await _loginRepository.login(loginRequest);

    if (result is Success<LoginResponse>) {
      emit(Success(result.data));
    } else if (result is Error<LoginResponse>) {
      emit(Error(result.message));
    } else {
      emit(Error("Unexpected error"));
    }
  }
}
