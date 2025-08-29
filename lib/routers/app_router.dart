import 'package:farm_guide/Pages/auth/forgot_password_page.dart';
import 'package:farm_guide/Pages/auth/signin_page.dart';
import 'package:farm_guide/Pages/auth/signup_page.dart';
import 'package:farm_guide/Pages/navigation/main_page.dart';
import 'package:farm_guide/Pages/navigation/wrapper_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class AppRouter {
  final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>();

  GoRouter get router => GoRouter(
        navigatorKey: _rootNavigatorKey,
        initialLocation: "/",
        errorPageBuilder: (context, state) {
          return MaterialPage(
            child: Scaffold(
              body: Center(
                child: LottieBuilder.asset("lib/assets/error.json"),
              ),
            ),
          );
        },
        routes: [
          GoRoute(
            path: "/",
            builder: (context, state) => WrapperPage(),
          ),
          GoRoute(
            path: "/signup",
            builder: (context, state) => SignupPage(),
          ),
          GoRoute(
            path: "/mainPage",
            builder: (context, state) => MainPage(),
          ),
          GoRoute(
            path: "/signin",
            builder: (context, state) => SigninPage(),
          ),
          GoRoute(
            path: "/forgotPassword",
            builder: (context, state) => ForgotPasswordPage(),
          ),
        ],
      );
}
