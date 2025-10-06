import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_project/core/theming/color.dart';
import 'package:new_project/core/theming/texts.dart';
import 'package:new_project/features/authentication/widgets/button_widgit.dart';
import 'package:new_project/features/authentication/widgets/form_widget.dart';
import 'package:new_project/features/authentication/widgets/title_and_sub_title.dart';

class CreateNewPasswordScreen extends StatelessWidget {
  CreateNewPasswordScreen({super.key});

  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 120.h),
          child: Column(
            children: [
              TitleAndSubTitle(
                title: "Create new password",
                subtitle: "Welcome back! Please enter your details.",
              ),

              SizedBox(height: 60.h),

              FormWidget(
                hintText: "Create new password",
                controller: newPasswordController,
              ),

              FormWidget(
                hintText: "Confirm password",
                controller: confirmPasswordController,
              ),
              SizedBox(height: 70.h),
              ButtonWidget(
                backgroundColor: ColorManger.primary,
                onPressed: () {},
                textButton: "Register",
                textStyle: TextStyles.font16WhiteSemiBold,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
