import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_project/core/di/dependency_injection.dart';
import 'package:new_project/core/routing/routes.dart';
import 'package:new_project/features/authentication/forget_password/forget_password.dart';
import 'package:new_project/features/authentication/login/cubit/login_cubit.dart';
import 'package:new_project/features/authentication/login/login_screen.dart';
import 'package:new_project/features/authentication/signup/cubit/signup_cubit.dart';
import 'package:new_project/features/authentication/signup/signup_screen.dart';
import 'package:new_project/features/authentication/verify_otp/verify_otp_screen.dart';
import 'package:new_project/features/home/home_screen.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.loginScreen:
        return MaterialPageRoute(
          builder:
              (context) => BlocProvider(
                create: (context) => getIt<LoginCubit>(),
                child: LoginScreen(),
              ),
        );
      case Routes.signupScreen:
        return MaterialPageRoute(
          builder:
              (context) => BlocProvider(
                create: (context) => getIt<SignupCubit>(),
                child: SignupScreen(),
              ),
        );
      case Routes.forgetPasswordScreen:
        return MaterialPageRoute(builder: (context) => ForgetPassword());
      case Routes.verifyOtpScreen:
        return MaterialPageRoute(builder: (context) => VerifyOtpScreen());
      case Routes.homeScreen:
        return MaterialPageRoute(builder: (context) => HomeScreen());
      default:
        return MaterialPageRoute(
          builder:
              (context) => Scaffold(
                body: Center(
                  child: Text("No route defind for ${settings.name}"),
                ),
              ),
        );
    }
  }
}
