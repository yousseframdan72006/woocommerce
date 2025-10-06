import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_project/core/theming/texts.dart';

class TextAndResendTime extends StatefulWidget {
  const TextAndResendTime({super.key});

  @override
  State<TextAndResendTime> createState() => _TextAndResendTimeState();
}

class _TextAndResendTimeState extends State<TextAndResendTime> {
  int _secondsRemaining = 60;
  Timer? _timer;
  String resendText = "";

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _secondsRemaining = 60;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          resendText = "Resend in ${_secondsRemaining}";
          _secondsRemaining--;
        });
      } else {
        setState(() {
          resendText = "Resend Code";
          timer.cancel();
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "A code has been sent to your phone",
          style: TextStyles.font14GrayRegular,
        ),
        SizedBox(height: 15.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text(resendText, style: TextStyles.font14BlackBold)],
        ),
      ],
    );
  }
}
