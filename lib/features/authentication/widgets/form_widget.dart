import 'package:flutter/material.dart';
import 'package:new_project/core/theming/color.dart';
import 'package:new_project/core/theming/texts.dart';

class FormWidget extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  const FormWidget({
    super.key,
    required this.hintText,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      cursorColor: ColorManger.black,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyles.font16GrayRegular,
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: ColorManger.lightGray),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: ColorManger.line),
        ),
      ),
    );
  }
}
