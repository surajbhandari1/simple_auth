import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:simple_auth/features/dashboard/presentation/screen/dashboard_screen.dart';
import 'package:simple_auth/features/auth/login/presentation/screen/login_screen.dart';
import 'package:simple_auth/features/auth/signup/presentation/screen/signup_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        redirect: (context, state) => Routes.login,
      ),
      GoRoute(
        path: Routes.login,
        builder: (BuildContext context, GoRouterState state) {
          return const LoginScreen();
        },
      ),
      GoRoute(
        path: Routes.signup,
        builder: (BuildContext context, GoRouterState state) {
          return const SignupScreen();
        },
      ),
      GoRoute(
        path: Routes.dashboard,
        builder: (BuildContext context, GoRouterState state) {
          final String email = state.extra as String;
          return DashboardScreen(email: email);
        },
      ),
    ],
  );
}

class Routes {
  static const String login = "/login";
  static const String signup = "/signup";
  static const String dashboard = "/dashboard";
}
