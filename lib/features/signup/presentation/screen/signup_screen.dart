import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:simple_auth/core/routes/app_routes.dart';
import 'package:simple_auth/core/widgets/custom_snackbar.dart';
import 'package:simple_auth/core/base_response/api_response.dart';

import 'package:simple_auth/features/auth/application/auth_cubit.dart';

import '../../application/signup_cubit.dart';
import '../../infrastructure/entities/response/signup_response.dart';
import '../../infrastructure/repository/signup_repository.dart';
import '../widget/signup_form.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = BlocProvider.of<AuthCubit>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: BlocProvider<SignupCubit>(
        create: (context) => SignupCubit(SignupRepository(authCubit.dio)),
        child: BlocConsumer<SignupCubit, ApiResponse<SignupResponse>>(
          listener: (context, state) {
            if (state is Success<SignupResponse>) {
              CustomSnackbar.show(
                context, 'Signup successful for ${state.data.name}');
              context.go(Routes.login);
            } else if (state is Error<SignupResponse>) {
              CustomSnackbar.show(
                context, 'Signup failed: ${state.message}', isError: true);
            }
          },
          builder: (context, state) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: SignupForm(),
            );
          },
        ),
      ),
    );
  }
}
