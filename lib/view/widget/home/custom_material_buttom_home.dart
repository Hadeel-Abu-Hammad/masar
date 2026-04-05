import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';

class CustomMaterialButtomHome extends StatelessWidget {

  final  Function()? onPressed;
  final  String? label;

  const CustomMaterialButtomHome({super.key, this.onPressed, this.label});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 70,
      onPressed: onPressed,
      color: Colors.white,
      textColor: AppColors.black,
      disabledColor: AppColors.gray,
      disabledTextColor: AppColors.black,
      animationDuration: Duration(milliseconds: 900),
      padding: EdgeInsets.symmetric(horizontal: 70),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(20),
      ),
      child: Text(label!, style: Theme.of(context).textTheme.labelLarge!.copyWith(color: AppColors.black, fontSize: 20)),
    );
  }
}
