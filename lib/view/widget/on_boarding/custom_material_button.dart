import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/controller/on_boarding_controller.dart';
import 'package:masar/core/constants/app_size.dart';

class CustomMaterialButton extends GetView<OnBoardingControllerImp> {
  const CustomMaterialButton({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: () {
        controller.next();
      },
      color: AppColors.BGBlack,
      height: 60.hp,
      textColor: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20)),
      padding: EdgeInsets.symmetric(horizontal: 135.wp),
      child: Text("Button_Continue".tr,style: Theme.of(context).textTheme.labelLarge!.copyWith(color: AppColors.white)),
    );
  }
}
