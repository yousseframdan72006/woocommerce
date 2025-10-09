import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_project/core/theming/color.dart';
import 'package:new_project/core/theming/texts.dart';
import 'package:new_project/features/authentication/widgets/button_widgit.dart';

class GoogleButtonAndText extends StatelessWidget {
  final VoidCallback onTap;
  final String accountText;
  final String login_or_register;

  const GoogleButtonAndText({
    super.key,
    required this.login_or_register,
    required this.accountText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20.h),
        Row(
          children: [
            Expanded(child: Divider(color: ColorManger.line, thickness: 1)),
            Text(' Or ', style: TextStyles.font16GrayRegular),
            Expanded(child: Divider(color: ColorManger.line, thickness: 1)),
          ],
        ),

        ButtonWidget(
          pathIcon: "assets/icons/google-icon.svg",
          textStyle: TextStyles.font16BlackSemiBold,
          borderColor: ColorManger.line,
          backgroundColor: ColorManger.white,
          onPressed: () {},
          textButton: "Continue with Google",
        ),

        SizedBox(height: 20.h),

        GestureDetector(
          onTap: onTap,
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: accountText,
                  style: TextStyles.font16GrayRegular,
                ),
                TextSpan(
                  text: login_or_register,
                  style: TextStyles.font16BlackSemiBold,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
