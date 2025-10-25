import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_auth/core/base_response/api_response.dart';

import 'package:simple_auth/features/auth/application/auth_cubit.dart';

import '../infrastructure/entities/request/login_request.dart';
import '../infrastructure/entities/response/login_response.dart';
import '../infrastructure/repository/login_repository.dart';

class LoginCubit extends Cubit<ApiResponse<LoginResponse>> {
  final LoginRepository _loginRepository;
  final AuthCubit _authCubit;

  LoginCubit(this._loginRepository, this._authCubit) : super(const Initial());

  Future<void> login(LoginRequest loginRequest) async {
    emit(const Loading());

    final result = await _loginRepository.login(loginRequest);

    if (result is Success<LoginResponse>) {
      await _authCubit.onLoginSuccess(result.data);
      emit(Success(result.data));
    } else if (result is Error<LoginResponse>) {
      emit(Error(result.message));
    } else {
      emit(Error("Unexpected error"));
    }
  }
}
