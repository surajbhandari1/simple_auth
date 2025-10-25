import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_auth/core/base_response/api_response.dart';
import 'package:simple_auth/core/widgets/custom_button.dart';
import 'package:simple_auth/core/widgets/custom_text_field.dart';
import 'package:simple_auth/features/auth/signup/application/signup_cubit.dart';
import 'package:simple_auth/features/auth/signup/infrastructure/entities/request/signup_request.dart';
import 'package:simple_auth/features/auth/signup/presentation/widget/signup_validation_mixin.dart';

import '../../infrastructure/entities/response/signup_response.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> with SignupValidationMixin {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _onSignupPressed() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<SignupCubit>().signup(
        email: _emailController.text,
        password: _passwordController.text,
        name: _nameController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomTextField(
            controller: _nameController,
            labelText: 'Name',
            validator: validateName,
          ),
          const SizedBox(height: 16.0),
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
            onPressed: _onSignupPressed,
            text: 'Sign Up',
            isLoading: context.watch<SignupCubit>().state is Loading<SignupResponse>,
          ),
        ],
      ),
    );
  }
}
