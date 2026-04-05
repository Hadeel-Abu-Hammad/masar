import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:masar/controller/auth/success_signup_controller.dart';
import 'package:masar/core/class/handling_data.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/view/widget/auth/custom_title_auth.dart';
import 'package:masar/view/widget/auth/custom_material_button_auth.dart';

class SuccessSignup extends StatelessWidget {
  const SuccessSignup({super.key});

  @override
  Widget build(BuildContext context) {
    SuccessSignupControllerImp controller = Get.put(SuccessSignupControllerImp());
    return Scaffold(
      backgroundColor: AppColors.white,
      body: HandlingRequest(statusRequest: controller.statusRequest, widget: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            Card(
              shape: Border.all(color: AppColors.black),
              shadowColor: AppColors.blue,
              elevation: 7,
              color: AppColors.white,
              child: Container(
                margin: EdgeInsets.all(40),
                child: CustomTitleAuth(
                  title: "Welcome!",
                  subtitle1: "Account created successfully",
                  subtitle2: "You can now log in to\n       "
                      "your account",
                ),
              ),
            ),
            Spacer(),
            CustomMaterialButtonAuth(
                label: " Log in ",
                onPressed: (){
                  controller.goToLogin();
                }
            ),
            SizedBox(height: 70,),
          ],
        ),
      ),)
    );
  }
}

