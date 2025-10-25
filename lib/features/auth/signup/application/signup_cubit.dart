import 'package:bloc/bloc.dart';
import 'package:simple_auth/core/base_response/api_response.dart';
import 'package:simple_auth/features/auth/signup/infrastructure/entities/request/signup_request.dart';
import 'package:simple_auth/features/auth/signup/infrastructure/entities/response/signup_response.dart';
import 'package:simple_auth/features/auth/signup/infrastructure/repository/signup_repository.dart';

class SignupCubit extends Cubit<ApiResponse<SignupResponse>> {
  final SignupRepository _signupRepository;

  SignupCubit(this._signupRepository) : super(const Initial());

  Future<void> signup({
    required String email,
    required String password,
    required String name,
  }) async {
    emit(const Loading());

    final request = SignupRequest(
      email: email,
      password: password,
      name: name,
    );

    final result = await _signupRepository.signup(request);
    if (result is Success<SignupResponse>) {
      emit(Success(result.data));
    } else if (result is Error<SignupResponse>) {
      emit(Error(result.message));
    } else {
      emit(const Error("Unexpected error"));
    }
  }
}
