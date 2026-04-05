import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:masar/controller/on_boarding_controller.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/view/widget/on_boarding/custom_page_view.dart';
import 'package:masar/view/widget/on_boarding/custom_dot_indicator.dart';
import 'package:masar/view/widget/on_boarding/custom_material_button.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OnBoardingControllerImp());
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 4,
              child: CustomPageView(),
            ),
            Expanded(
              flex: 1,
              child: Column(
                children: [
                  CustomDotIndicator(),
                  SizedBox(height: 50.hp,),
                  CustomMaterialButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
