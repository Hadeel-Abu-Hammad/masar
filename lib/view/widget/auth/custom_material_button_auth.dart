import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';

class CustomMaterialButtonAuth extends StatelessWidget {
  final String label;
  final void Function()? onPressed;

  const CustomMaterialButtonAuth({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 55,
      disabledTextColor: AppColors.black,
      disabledColor: AppColors.gray,

      animationDuration: Duration(milliseconds: 900),
      onPressed: onPressed,
      color: AppColors.blue,
      textColor: AppColors.white,
      padding: EdgeInsets.symmetric(horizontal: 135),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(20),
      ),
      child: Text(label, style: Theme.of(context).textTheme.labelLarge),
    );
  }
}
