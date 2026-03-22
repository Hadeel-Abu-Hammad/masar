import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:masar/controller/auth/forget_password/reset_password_controller.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/function/valid_input.dart';
import 'package:masar/view/widget/auth/custom_material_button_auth.dart';
import 'package:masar/view/widget/auth/custom_text_field.dart';
import 'package:masar/view/widget/auth/custom_title_auth.dart';

class ResetPassword extends StatelessWidget {
  ResetPassword({super.key});

  GlobalKey<FormState> formstate = GlobalKey();

  @override
  Widget build(BuildContext context) {
    ResetPasswordControllerImp controller = Get.put(ResetPasswordControllerImp());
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
            "Reset Password",
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formstate,
          child: GetBuilder<ResetPasswordControllerImp>(builder: (control) => controller.isLoading ?
          Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 50),
                    CustomTitleAuth(
                      title: "Reset Your Password",
                      subtitle1: "Enter your new Password",
                      subtitle2: "",
                    ),
                    SizedBox(height: 35),
                    CustomTextField(
                      textFormControl: controller.passwordController,
                      valid: (val) {
                        return validInput(val!, "Password", 10, 25);
                      },
                      label: "Password",
                      hint: "Enter your new password",
                      icon: controller.isShowPassword ? (Icons.key) : (Icons.key_off),
                      obscure: controller.isShowPassword,
                      onTapIcon: () {
                        controller.showPassword();
                      },
                      isNumber: false,
                    ),
                    SizedBox(height: 30),
                    CustomTextField(
                      textFormControl: controller.resetPasswordController,
                      valid: (val) {
                        return validInput(val!, "Password", 10, 10);
                      },
                      label: "Confirm Password",
                      hint: "Confirm your password",
                      icon: controller.isShowPassword ? (Icons.key) : (Icons.key_off),
                      obscure: controller.isShowPassword,
                      onTapIcon: () {
                        controller.showPassword();
                      },
                      isNumber: false,
                    ),
                    SizedBox(height: 30),
                    CustomMaterialButtonAuth(
                      onPressed: (){
                        controller.resetPassword();
                      },
                      label: "Save",),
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
                  title: "Reset Your Password",
                  subtitle1: "Enter your new Password",
                  subtitle2: "",
                ),
                SizedBox(height: 35),
                CustomTextField(
                  textFormControl: controller.passwordController,
                  valid: (val) {
                    return validInput(val!, "Password", 10, 25);
                  },
                  label: "Password",
                  hint: "Enter your new password",
                  icon: controller.isShowPassword ? (Icons.key) : (Icons.key_off),
                  obscure: controller.isShowPassword,
                  onTapIcon: () {
                    controller.showPassword();
                  },
                  isNumber: false,
                ),
                SizedBox(height: 30),
                CustomTextField(
                  textFormControl: controller.resetPasswordController,
                  valid: (val) {
                    return validInput(val!, "Password", 10, 25);
                  },
                  label: "Confirm Password",
                  hint: "Confirm your password",
                  icon: controller.isShowConfirmPassword ? (Icons.key) : (Icons.key_off),
                  obscure: controller.isShowConfirmPassword,
                  onTapIcon: () {
                    controller.showConfirmPassword();
                  },
                  isNumber: false,
                ),
                SizedBox(height: 30),
                CustomMaterialButtonAuth(
                  onPressed: (){
                    controller.resetPassword();
                  },
                  label: "Save",),
                SizedBox(height: 55),
              ],
            ),
          ))
        ),
      ),
    );
  }
}
