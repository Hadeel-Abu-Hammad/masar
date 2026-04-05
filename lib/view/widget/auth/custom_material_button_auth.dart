import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';

class CustomMaterialButtonAuth extends StatelessWidget {
  final String label;
  final Color? color;
  final Color? textColor;
  final void Function()? onPressed;

  const CustomMaterialButtonAuth({
    super.key,
    this.color,
    this.textColor,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 55.hp,
      onPressed: onPressed,
      color: color,
      textColor: textColor,
      disabledColor: AppColors.gray,
      disabledTextColor: AppColors.black,
      animationDuration: Duration(milliseconds: 900),
      padding: EdgeInsets.symmetric(horizontal: 144.wp),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(10),
      ),
      child: Text(label, style: Theme.of(context).textTheme.labelLarge),
    );
  }
}
