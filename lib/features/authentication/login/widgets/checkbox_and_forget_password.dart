import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_project/core/theming/color.dart';
import 'package:new_project/core/theming/texts.dart';

class CheckboxAndForgetPassword extends StatefulWidget {
  const CheckboxAndForgetPassword({super.key});

  @override
  State<CheckboxAndForgetPassword> createState() =>
      _CheckboxAndForgetPasswordState();
}

class _CheckboxAndForgetPasswordState extends State<CheckboxAndForgetPassword> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          child: Row(
            children: [
              Checkbox(
                activeColor: ColorManger.primary,
                value: isChecked,
                onChanged: (bool? newValue) {
                  setState(() {
                    isChecked = newValue!;
                  });
                },
              ),
              Text("Remember me", style: TextStyles.font14BlackMedium),
            ],
          ),
        ),
        Text("Forgot password?", style: TextStyles.font14BlackMedium),
      ],
    );
  }
}
