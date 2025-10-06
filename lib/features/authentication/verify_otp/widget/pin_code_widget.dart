import 'package:flutter/material.dart';
import 'package:new_project/core/theming/color.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class PinCodeWidget extends StatelessWidget {
  final TextEditingController controller;
  const PinCodeWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      keyboardType: TextInputType.number,
      controller: controller,
      appContext: context,
      length: 6,
      pinTheme: PinTheme(
        activeColor: ColorManger.primary,
        selectedColor: ColorManger.veryLightGray,
        inactiveColor: ColorManger.veryLightGray,
      ),
    );
  }
}
