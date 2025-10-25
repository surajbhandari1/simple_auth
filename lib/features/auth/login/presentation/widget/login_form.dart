import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_auth/core/widgets/custom_button.dart';
import 'package:simple_auth/core/widgets/custom_text_field.dart';
import 'package:simple_auth/features/auth/login/presentation/widget/login_validation_mixin.dart';

import '../../application/login_cubit.dart';
import '../../infrastructure/entities/request/login_request.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> with LoginValidationMixin {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<LoginCubit>().login(
        LoginRequest(
          email: _emailController.text,
          password: _passwordController.text,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          CustomTextField(
            controller: _emailController,
            labelText: 'Email',
            validator: validateEmail,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16.0),
          CustomTextField(
            controller: _passwordController,
            labelText: 'Password',
            validator: validatePassword,
            obscureText: true,
          ),
          const SizedBox(height: 24.0),
          CustomButton(
            onPressed: _onLoginPressed,
            text: 'Login',
          ),
        ],
      ),
    );
  }
}
