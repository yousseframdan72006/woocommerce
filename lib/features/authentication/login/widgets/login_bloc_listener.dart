import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_project/core/helpers/extensions.dart';
import 'package:new_project/core/routing/routes.dart';
import 'package:new_project/core/theming/color.dart';
import 'package:new_project/features/authentication/login/cubit/login_cubit.dart';
import 'package:new_project/features/authentication/login/cubit/login_state.dart';
import 'package:new_project/core/networking/api_error_model.dart';

class LoginBlocListener extends StatelessWidget {
  final Widget child;

  const LoginBlocListener({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listenWhen:
          (previous, current) =>
              current is Loading || current is Success || current is Error,
      listener: (context, state) {
        state.whenOrNull(
          loading: () {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) {
                return const Center(
                  child: CircularProgressIndicator(color: ColorManger.primary),
                );
              },
            );
          },
          success: (loginResponse) {
            context.pop(); // close loading
            context.pushReplacementNamed(Routes.homeScreen);
          },
          error: (ApiErrorModel error) {
            context.pop(); // close loading if open
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(error.message ?? "unknown error occurred"),
                backgroundColor: ColorManger.critical,
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
        );
      },
      child: child,
    );
  }
}
