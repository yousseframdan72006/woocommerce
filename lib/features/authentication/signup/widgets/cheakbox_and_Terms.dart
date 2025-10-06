import 'package:flutter/material.dart';
import 'package:new_project/core/theming/color.dart';
import 'package:new_project/core/theming/texts.dart';

class CheakboxAndTerms extends StatefulWidget {
  const CheakboxAndTerms({super.key});

  @override
  State<CheakboxAndTerms> createState() => _CheakboxAndTermsState();
}

class _CheakboxAndTermsState extends State<CheakboxAndTerms> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Row(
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

        Text(
          "I agree to Terms and condition",
          style: TextStyles.font14BlackMedium,
        ),
      ],
    );
  }
}
