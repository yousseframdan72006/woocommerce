import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_project/core/theming/color.dart';
import 'package:new_project/core/theming/texts.dart';
import 'package:new_project/features/authentication/verify_otp/widget/pin_code_widget.dart';
import 'package:new_project/features/authentication/verify_otp/widget/text_and_resend_time.dart'
    show TextAndResendTime;
import 'package:new_project/features/authentication/widgets/button_widgit.dart';
import 'package:new_project/features/authentication/widgets/title_and_sub_title.dart';

class VerifyOtpScreen extends StatelessWidget {
  VerifyOtpScreen({super.key});
  TextEditingController pincode_controller = TextEditingController();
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
                  title: "Verify OTP",
                  subtitle:
                      "Enter your OTP which has been sent to your email and complete verify your account.",
                ),
                SizedBox(height: 40.h),
                PinCodeWidget(controller: pincode_controller),
                SizedBox(height: 55.h),
                TextAndResendTime(),

                SizedBox(height: 80.h),

                ButtonWidget(
                  backgroundColor: ColorManger.primary,
                  onPressed: () {},
                  textButton: "Continue",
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
