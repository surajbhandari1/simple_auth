import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:simple_auth/core/base_response/api_response.dart';
import 'package:simple_auth/core/routes/app_routes.dart';
import 'package:simple_auth/core/widgets/custom_snackbar.dart';
import 'package:simple_auth/core/widgets/custom_text_button.dart';

import 'package:simple_auth/features/auth/application/auth_cubit.dart';

import '../../application/login_cubit.dart';
import '../../infrastructure/entities/response/login_response.dart';
import '../../infrastructure/repository/login_repository.dart';
import '../widget/login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = BlocProvider.of<AuthCubit>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: BlocProvider(
        create: (context) => LoginCubit(LoginRepository(authCubit.dio), authCubit),
        child: BlocConsumer<LoginCubit, ApiResponse<LoginResponse>>(
          listener: (context, state) {
            if (state is Success<LoginResponse>) {
              CustomSnackbar.show(
                context, 'Login Successful: ${state.data.email}');
              GoRouter.of(context).go(
                Routes.dashboard,
                extra: state.data.email,
              );
            } else if (state is Error<LoginResponse>) {
              CustomSnackbar.show(
                context, 'Login Failed: ${state.message}', isError: true);
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const LoginForm(),
                  CustomTextButton(
                    onPressed: () {
                      context.go(Routes.signup);
                    },
                    text: 'Don\'t have an account? Sign Up',
                  ),
                  if (state is Loading)
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(),
                    ),
                ],
              ),
            );
          },      ),
      ),
    );
  }
}
