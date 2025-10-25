import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_auth/core/routes/app_routes.dart';
import 'package:simple_auth/core/utils/secure_storage_service.dart';
import 'package:simple_auth/core/config/dio_client.dart';
import 'package:simple_auth/features/auth/application/auth_cubit.dart';

void main() {
  final secureStorageService = SecureStorageService();
  final authCubit = AuthCubit(secureStorageService);
  final dioClient = DioClient(authCubit, secureStorageService);
  authCubit.setDioClient(dioClient);

  runApp(
    BlocProvider<AuthCubit>(
      create: (context) => authCubit,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
    );
  }
}
