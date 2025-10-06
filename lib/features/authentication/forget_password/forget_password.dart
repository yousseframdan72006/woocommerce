import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_project/core/theming/color.dart';
import 'package:new_project/core/theming/texts.dart';
import 'package:new_project/features/authentication/widgets/button_widgit.dart';
import 'package:new_project/features/authentication/widgets/form_widget.dart';
import 'package:new_project/features/authentication/widgets/title_and_sub_title.dart';

class ForgetPassword extends StatelessWidget {
  ForgetPassword({super.key});
  TextEditingController email_controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 120.h, horizontal: 30.w),
          child: SingleChildScrollView(
            child: Column(
              children: [
                TitleAndSubTitle(
                  title: "Confirm your email",
                  subtitle:
                      "Enter the email associated with your account and we’ll send an email with code to reset your password",
                ),

                SizedBox(height: 60.h),

                FormWidget(hintText: "Email", controller: email_controller),

                SizedBox(height: 40.h),

                ButtonWidget(
                  backgroundColor: ColorManger.primary,
                  onPressed: () {},
                  textButton: "Send Code",
                  textStyle: TextStyles.font16WhiteSemiBold,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
