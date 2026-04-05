import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:masar/core/class/handling_data.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:masar/controller/auth/signup_controller.dart';
import 'package:masar/view/widget/auth/custom_title_auth.dart';
import 'package:masar/view/widget/auth/Custom_verify_code.dart';
import 'package:masar/controller/auth/verify_code_signup_controller.dart';

class VerifyCodeSignup extends StatelessWidget {
  VerifyCodeSignup({super.key});

  GlobalKey<FormState> formstate = GlobalKey();

  @override
  Widget build(BuildContext context) {
    VerifyCodeSignupControllerImp controller = Get.put(VerifyCodeSignupControllerImp());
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
            "Verification Code",
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ),
      body: HandlingRequest(statusRequest: controller.statusRequest, widget: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formstate,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 50),
              CustomTitleAuth(
                title: "Phone Verification",
                subtitle1: "Enter the code sent to",
                subtitle2: controller2.phoneNumber,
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
        ),
      ),)
    );
  }
}
