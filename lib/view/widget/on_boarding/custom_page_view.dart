import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/controller/on_boarding_controller.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/data/data_sourse/static/on_boarding_static.dart';

class CustomPageView extends GetView<OnBoardingControllerImp> {
  const CustomPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller.pageController,
      onPageChanged: (val) {
        controller.onPageChanged(val);
      },
      itemCount: onBoardingList.length,
      itemBuilder: (context, i) {
        return Column(
          children: [
            SizedBox(height: 80.hp),
            Image.asset(
              onBoardingList[i].image!,
              height: Get.width / 1.2,
              // width: double.infinity,
              // fit: BoxFit.cover,
            ),
            SizedBox(height: 30.hp),
            Text(
              onBoardingList[i].title!.tr,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(height: 20.hp),
            Text(
              onBoardingList[i].subTitle!.tr,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            // SizedBox(height: 15,)
          ],
        );
      },
    );
  }
}
