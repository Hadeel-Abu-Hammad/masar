import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:masar/core/constants/app_colors.dart';

class CustomVerifyCode extends StatelessWidget {

  final Function(String)? onCodeChanged;
  final Function(String)? onSubmit;

  const CustomVerifyCode({super.key, this.onCodeChanged, this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return OtpTextField(
      textStyle: Theme.of(context).textTheme.bodyLarge,
      keyboardType: TextInputType.number,
      cursorColor: AppColors.gray,
      fieldWidth: 49.0,
      borderRadius: BorderRadius.circular (10),
      numberOfFields: 6,
      borderColor: AppColors.gray,
      showFieldAsBox: true,
      onCodeChanged: onCodeChanged,
      onSubmit: onSubmit,
    );
  }
}
