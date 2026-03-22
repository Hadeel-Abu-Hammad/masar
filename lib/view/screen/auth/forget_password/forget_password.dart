import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:masar/controller/auth/signup_controller.dart';
import 'package:masar/core/function/valid_input.dart';
import 'package:masar/view/widget/auth/custom_title_auth.dart';
import 'package:masar/view/widget/auth/custom_phone_field.dart';
import 'package:masar/view/widget/auth/custom_material_button_auth.dart';
import 'package:masar/controller/auth/forget_password/forget_password_controller.dart';

class ForgetPassword extends StatelessWidget {
  ForgetPassword({super.key});


  @override
  Widget build(BuildContext context) {
    ForgetPasswordControllerImp controller = Get.put(ForgetPasswordControllerImp());
    SignupControllerImp controller2 = Get.put(SignupControllerImp());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(top: 22),
          child: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: AppColors.gray,
              size: 30,
            ),
            onPressed: () {
              controller.goBack();
            },
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        title: Padding(
          padding: const EdgeInsets.only(top: 28),
          child: Text(
            "Forgot Password",
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: controller.formstate,
          child: GetBuilder<ForgetPasswordControllerImp>(
            builder: (control) => controller.isLoading ?
            Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 50),
                      CustomTitleAuth(
                        title: "Forgot Password?",
                        subtitle1: "Enter your phone number to",
                        subtitle2: "receive a verification code",
                      ),
                      SizedBox(height: 35),
                      CustomPhoneField(
                          valid: (val) {
                            return validInput(val!, "Phone number");
                          },
                          onInputChanged: (PhoneNumber numberFogretPass) {
                            controller.numberForgetPass = numberFogretPass.phoneNumber ?? "";
                          },
                          initCountry: controller2.initCountry,
                          textController: controller.phoneController,
                          icon: (Icons.phone_android_outlined)
                      ),
                      // CustomTextField(
                      //   textFormControl: controller.phoneController,
                      //   valid: (val) {
                      //     return validInput(val!, "Phone Number");
                      //   },
                      //   label: "Phone Number",
                      //   hint: "Enter your phone number",
                      //   icon: (Icons.phone_android_outlined),
                      //   obscure: false,
                      //   isNumber: true,
                      // ),
                      SizedBox(height: 30),
                      CustomMaterialButtonAuth(
                        onPressed: (){
                          controller.checkPhone();
                        },
                        label: "Continue",),
                      SizedBox(height: 55),
                    ],
                  ),
                ),
                BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                  child: Container(color: AppColors.white.withOpacity(0.6)),
                ),
                Center(child: CircularProgressIndicator(color: AppColors.blue,)),
              ],
            )
            :SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 50),
                CustomTitleAuth(
                  title: "Forgot Password?",
                  subtitle1: "Enter your phone number to",
                  subtitle2: "receive a verification code",
                ),
                SizedBox(height: 35),
                CustomPhoneField(
                    valid: (val) {
                      return validInput(val!, "Phone number");
                    },
                    onInputChanged: (PhoneNumber numberFogretPass) {
                      controller.numberForgetPass = numberFogretPass.phoneNumber ?? "";
                    },
                    initCountry: controller2.initCountry,
                    textController: controller.phoneController,
                    icon: (Icons.phone_android_outlined)
                ),
                // CustomTextField(
                //   textFormControl: controller.phoneController,
                //   valid: (val) {
                //     return validInput(val!, "Phone Number");
                //   },
                //   label: "Phone Number",
                //   hint: "Enter your phone number",
                //   icon: (Icons.phone_android_outlined),
                //   obscure: false,
                //   isNumber: true,
                // ),
                SizedBox(height: 30),
                CustomMaterialButtonAuth(
                  onPressed: (){
                    controller.checkPhone();
                  },
                  label: "Continue",),
                SizedBox(height: 55),
              ],
            ),
          ),
          )
        ),
      ),
    );
  }
}
