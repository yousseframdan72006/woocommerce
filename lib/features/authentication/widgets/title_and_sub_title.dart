import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_project/core/theming/texts.dart';

class TitleAndSubTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  const TitleAndSubTitle({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style: TextStyles.font24BlackSemiBold),
        SizedBox(height: 10.h),
        Text(subtitle, style: TextStyles.font14GrayRegular),
      ],
    );
  }
}
