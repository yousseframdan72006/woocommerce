// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:new_project/core/theming/color.dart';

import 'package:new_project/core/theming/texts.dart';

class ButtonWidget extends StatelessWidget {
  final Color backgroundColor;
  final VoidCallback onPressed;
  final String textButton;
  final String? pathIcon;
  final Color? borderColor;
  final TextStyle textStyle;
  const ButtonWidget({
    Key? key,
    required this.backgroundColor,
    required this.onPressed,
    required this.textButton,
    this.pathIcon,
    this.borderColor,
    required this.textStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 53.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
            side: BorderSide(color: borderColor ?? ColorManger.primary),
          ),

          backgroundColor: backgroundColor,
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            pathIcon != null
                ? SvgPicture.asset(pathIcon!, height: 24.h, width: 24.w)
                : SizedBox(),
            SizedBox(width: 8.w),
            Text(textButton, style: textStyle),
          ],
        ),
      ),
    );
  }
}
