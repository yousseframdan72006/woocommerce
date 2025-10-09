import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_project/core/helpers/extensions.dart';
import 'package:new_project/core/routing/routes.dart';
import 'package:new_project/core/theming/color.dart';
import 'package:new_project/core/theming/texts.dart';
import 'package:new_project/features/authentication/login/cubit/login_cubit.dart';
import 'package:new_project/features/authentication/login/data/models/login_request_body.dart';
import 'package:new_project/features/authentication/login/widgets/checkbox_and_forget_password.dart';
import 'package:new_project/features/authentication/login/widgets/login_bloc_listener.dart';
import 'package:new_project/features/authentication/widgets/google-button-and-text.dart';
import 'package:new_project/features/authentication/widgets/button_widgit.dart';
import 'package:new_project/features/authentication/widgets/form_widget.dart';
import 'package:new_project/features/authentication/widgets/title_and_sub_title.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController email_controller = TextEditingController();
  final TextEditingController password_controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: LoginBlocListener(
          child: Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 140.h),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    TitleAndSubTitle(
                      title: "Welcome Back, Olivia",
                      subtitle: "Welcome back! Please enter your details.",
                    ),

                    SizedBox(height: 60.h),

                    FormWidget(hintText: "Email", controller: email_controller),

                    SizedBox(height: 30.h),

                    FormWidget(
                      hintText: "Password",
                      controller: password_controller,
                    ),

                    SizedBox(height: 15.h),

                    const CheckboxAndForgetPassword(),

                    SizedBox(height: 25.h),

                    ButtonWidget(
                      textStyle: TextStyles.font16WhiteSemiBold,
                      backgroundColor: ColorManger.primary,
                      onPressed: () {
                        context.read<LoginCubit>().emitLoginState(
                          LoginRequestBody(
                            username: email_controller.text,
                            password: password_controller.text,
                          ),
                        );
                      },
                      textButton: "Login",
                    ),

                    SizedBox(height: 25.h),

                    GoogleButtonAndText(
                      onTap: () => context.pushNamed(Routes.signupScreen),
                      login_or_register: ' Register',
                      accountText: 'Have an account?',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
