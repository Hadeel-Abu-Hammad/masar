import 'dart:ui';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:masar/view/widget/auth/custom_title_auth.dart';
import 'package:masar/view/widget/auth/Custom_verify_code.dart';
import 'package:masar/controller/auth/forget_password/verify_code_controller.dart';

class VerfiyCode extends StatelessWidget {
  VerfiyCode({super.key});

  GlobalKey<FormState> formstate = GlobalKey();


  @override
  Widget build(BuildContext context) {
    VerifyCodeControllerImp controller = Get.put(VerifyCodeControllerImp());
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
            "Verification Code",
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formstate,
          child: GetBuilder<VerifyCodeControllerImp>(
            builder: (control) => controller.isLoading ?
            Stack(children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 50),
                  CustomTitleAuth(
                    title: "Phone Verification",
                    subtitle1: "Enter the code sent to",
                    subtitle2: controller.phoneNumber,
                  ),
                  SizedBox(height: 35),
                  CustomVerifyCode(
                    onCodeChanged: (code){
                      controller.smsUserCode = code;
                    },
                    onSubmit: (inputCode) {
                      controller.smsUserCode = inputCode;
                      controller.checkCode();
                    },
                  ),
                  SizedBox(height: 30),
                ],
              ),
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                child: Container(color: AppColors.white.withOpacity(0.6)),
              ),
              Center(child: CircularProgressIndicator(color: AppColors.blue,)),
            ],)
            :Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 50),
              CustomTitleAuth(
                title: "Phone Verification",
                subtitle1: "Enter the code sent to",
                subtitle2: controller.phoneNumber,
              ),
              SizedBox(height: 35),
              CustomVerifyCode(
                onCodeChanged: (code){
                  controller.smsUserCode = code;
                },
                onSubmit: (inputCode) {
                  controller.smsUserCode = inputCode;
                  controller.checkCode();
                },
              ),
              SizedBox(height: 30),
            ],
          ),)
        ),
      ),
    );
  }
}
