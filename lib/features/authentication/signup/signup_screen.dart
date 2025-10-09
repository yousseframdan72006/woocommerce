import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_project/core/helpers/extensions.dart';
import 'package:new_project/core/routing/routes.dart';
import 'package:new_project/core/theming/color.dart';
import 'package:new_project/core/theming/texts.dart';
import 'package:new_project/features/authentication/signup/cubit/signup_cubit.dart';
import 'package:new_project/features/authentication/signup/data/models/signup_request_body.dart';
import 'package:new_project/features/authentication/signup/widgets/cheakbox_and_Terms.dart';
import 'package:new_project/features/authentication/signup/widgets/signup_bloc_listener.dart';
import 'package:new_project/features/authentication/widgets/button_widgit.dart';
import 'package:new_project/features/authentication/widgets/form_widget.dart';
import 'package:new_project/features/authentication/widgets/google-button-and-text.dart';
import 'package:new_project/features/authentication/widgets/title_and_sub_title.dart';

class SignupScreen extends StatefulWidget {
  SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController user_name_controller = TextEditingController();

  TextEditingController email_controller = TextEditingController();

  TextEditingController password_controller = TextEditingController();

  TextEditingController confirm_password_controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(top: 120.w, left: 30.h, right: 30.h),
          child: SignupBlocListener(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TitleAndSubTitle(
                    title: "Register to join us",
                    subtitle: "Welcome back! Please enter your details.",
                  ),

                  SizedBox(height: 60.h),

                  FormWidget(hintText: "Email", controller: email_controller),

                  SizedBox(height: 15.h),

                  FormWidget(
                    hintText: "User Name",
                    controller: user_name_controller,
                  ),

                  SizedBox(height: 15.h),

                  FormWidget(
                    hintText: "Create Password",
                    controller: password_controller,
                  ),

                  SizedBox(height: 15.h),

                  FormWidget(
                    hintText: "Confirm Password",
                    controller: confirm_password_controller,
                  ),

                  CheakboxAndTerms(),

                  SizedBox(height: 25.h),

                  ButtonWidget(
                    backgroundColor: ColorManger.primary,
                    onPressed: () {
                      context.read<SignupCubit>().emitSignUpState(
                        SignupRequestBody(
                          email: email_controller.text,
                          userName: user_name_controller.text,
                          password: password_controller.text,
                        ),
                      );
                    },
                    textButton: "Register",
                    textStyle: TextStyles.font16WhiteSemiBold,
                  ),

                  SizedBox(height: 20.h),
                  GoogleButtonAndText(
                    onTap: () => context.pushNamed(Routes.loginScreen),
                    login_or_register: " Login",
                    accountText: "Have an account?",
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
