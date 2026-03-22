import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:masar/controller/auth/check_phone_signup_controller.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/view/widget/auth/custom_title_auth.dart';

class CheckPhoneSignup extends StatelessWidget {
  CheckPhoneSignup({super.key});

  GlobalKey<FormState> formstate = GlobalKey();

  @override
  Widget build(BuildContext context) {
    CheckPhoneSignupControllerImp controller = Get.put(CheckPhoneSignupControllerImp());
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 50),
              CustomTitleAuth(
                title: "Phone Verification",
                subtitle1: "Enter the code sent to",
                subtitle2: "",
              ),
              SizedBox(height: 35),
              OtpTextField(
                fieldWidth: 50.0,
                borderRadius: BorderRadius.circular (20),
                numberOfFields: 5,
                borderColor: Color (0xFF512DA8),
                showFieldAsBox: true,
                onCodeChanged: (String code) {
                },
                onSubmit: (String verificationCode) {
                  controller.goToVerifyCodeSignup();
                },
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
