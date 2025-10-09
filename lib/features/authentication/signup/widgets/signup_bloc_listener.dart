import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_project/core/helpers/extensions.dart';
import 'package:new_project/core/routing/routes.dart';
import 'package:new_project/core/theming/color.dart';
import 'package:new_project/features/authentication/signup/cubit/signup_cubit.dart';
import 'package:new_project/features/authentication/signup/cubit/signup_state.dart';

class SignupBlocListener extends StatelessWidget {
  final Widget child;

  const SignupBlocListener({super.key, required this.child});

  Widget build(BuildContext context) {
    return BlocListener<SignupCubit, SignupState>(
      listener: (context, state) {
        state.whenOrNull(
          loading: () {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) {
                return Center(
                  child: CircularProgressIndicator(color: ColorManger.primary),
                );
              },
            );
          },
          success: (data) {
            context.pop();
            context.pushReplacementNamed(Routes.homeScreen);
          },
          error: (error) {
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
