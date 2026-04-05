import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/controller/on_boarding_controller.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/data/data_sourse/static/on_boarding_static.dart';

class CustomDotIndicator extends StatelessWidget {
  const CustomDotIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnBoardingControllerImp>(builder: (controller) => Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ...List.generate(
          onBoardingList.length,
              (index) => AnimatedContainer(
            duration: Duration(milliseconds: 200),
            height: 10.hp ,
            width: controller.currentPage == index ? 20.wp : 10.wp,
            margin: EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: controller.currentPage == index ? AppColors.orange : AppColors.gray,
              borderRadius: BorderRadius.all(Radius.circular(5)),
            ),
          ),
        ),
      ],
     ),
    );
  }
}
