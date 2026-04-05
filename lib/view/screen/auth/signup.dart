import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/class/handling_data.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/function/valid_input.dart';
import 'package:masar/core/function/alert_exit_app.dart';
import 'package:masar/view/widget/auth/custom_confirm.dart';
import 'package:masar/controller/auth/signup_controller.dart';
import 'package:masar/view/widget/auth/custom_text_field.dart';
import 'package:masar/view/widget/auth/custom_title_auth.dart';
import 'package:masar/view/widget/auth/custom_phone_field.dart';
import 'package:masar/view/widget/auth/custom_have_an_account.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:masar/view/widget/auth/custom_material_button_auth.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    SignupControllerImp controller = Get.put(SignupControllerImp());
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
              Get.back();
            },
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        title: Padding(
          padding: const EdgeInsets.only(top: 28),
          child: Text(
            "Sign Up",
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ),
      body: GetBuilder<SignupControllerImp>(
        builder: (controller) => HandlingRequest(statusRequest: controller.statusRequest, widget: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Form(
            key: controller.formstate,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 2,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(height: 15),
                        CustomTitleAuth(
                          title: "Complete Profile",
                          subtitle1: "Complete your details to",
                          subtitle2: "continue using the App",
                        ),
                        SizedBox(height: 35),
                        CustomTextField(
                          textFormControl: controller.fullNameController,
                          label: "Full Name",
                          hint: "Enter your full name",

                          obscure: false,
                          isNumber: false,
                          valid: (val) {
                            return validInput(val!, "Full name", 5, 50);
                          },
                          icon: (Icons.person_2_outlined),
                        ),
                        SizedBox(height: 20),
                        CustomPhoneField(
                          valid: (val) {
                            return validInput(val!, "Phone number");
                          },
                          initCountry: controller.initCountry,
                          onInputChanged: (PhoneNumber numberWithCountryCode) {
                            controller.fullPhoneNumber = numberWithCountryCode.phoneNumber ?? "";
                            print(" الرقم الدولي النهائي: ${controller.fullPhoneNumber}");
                          },
                          textController: controller.phoneController,
                          icon: (Icons.phone_android_outlined),
                        ),
                        SizedBox(height: 20),
                        GetBuilder<SignupControllerImp>(
                          builder: (controller) => CustomTextField(
                            textFormControl:
                            controller.passwordController,
                            label: "Password",
                            valid: (val) {
                              return validInput(val!, "Password", 10, 50);
                            },
                            hint: "Enter your password",
                            icon: controller.isShowPassword
                                ? (Icons.key)
                                : (Icons.key_off),
                            onTapIcon: () {
                              controller.showPassword();
                            },
                            obscure: controller.isShowPassword,
                            isNumber: false,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(height: 35),
                        CustomMaterialButtonAuth(
                          onPressed: () {
                            // controller.statusRequest == StatusRequest.loading
                            //     ? null
                            //     :
                                controller.sendVerificationCode();
                          },
                          label: "Continue",
                          color: AppColors.BGBlack,
                          textColor: AppColors.white,
                        ),
                        SizedBox(height: 20),
                        CustomHaveAnAccount(
                          text1: "Have an account? ",
                          text2: "Log In",
                          onTap: () {
                            controller.goBackToLogin();
                          },
                        ),
                        SizedBox(height: 10),
                        CustomConfirm(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),)
      ),
    );
  }
}
