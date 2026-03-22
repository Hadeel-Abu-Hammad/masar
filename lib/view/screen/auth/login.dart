import 'dart:ui';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/function/valid_input.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/function/alert_exit_app.dart';
import 'package:masar/controller/auth/login_controller.dart';
import 'package:masar/controller/auth/signup_controller.dart';
import 'package:masar/view/widget/auth/custom_text_field.dart';
import 'package:masar/view/widget/auth/custom_title_auth.dart';
import 'package:masar/view/widget/auth/custom_phone_field.dart';
import 'package:masar/view/widget/auth/custom_text_button.dart';
import 'package:masar/view/widget/auth/custom_have_an_account.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:masar/view/widget/auth/custom_material_button_auth.dart';

class Login extends StatelessWidget {
  Login({super.key});


  @override
  Widget build(BuildContext context) {
    LoginControllerImp controller = Get.put(LoginControllerImp());
    SignupControllerImp controller2 = Get.put(SignupControllerImp());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        animateColor: false,
        centerTitle: true,
        foregroundColor: Colors.white,
        backgroundColor: Colors.white,
        title: Padding(
          padding: const EdgeInsets.only(top: 28),
          child: Text(
            "Sign In",
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ),
      body: WillPopScope(
        onWillPop: AlertExitApp,
        child: GetBuilder<LoginControllerImp>(builder: (control) => control.isLoading
        ? Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(20),
              child: Form(
                key: controller.formstate,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 50),
                      CustomTitleAuth(
                        title: "Welcome Back",
                        subtitle1: "Sign in with your phone and password",
                        subtitle2: "to continue using the App",
                      ),
                      SizedBox(height: 50),
                      CustomPhoneField(
                        valid: (val) {
                          return validInput(val!, "Phone number");
                        },
                        initCountry: controller2.initCountry,
                        onInputChanged: (PhoneNumber numberWithCountryCode) {
                          controller.fullPhoneNumber =
                              numberWithCountryCode.phoneNumber ??
                                  "";
                        },
                        textController: controller.phoneController,
                        icon: (Icons.phone_android_outlined),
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
                      //   onTapIcon: () {
                      //
                      //   },
                      // ),
                      SizedBox(height: 30),
                      GetBuilder<LoginControllerImp>(
                        builder: (controller) => CustomTextField(
                          textFormControl: controller.passwordController,
                          valid: (val) {
                            return validInput(val! , "Password" , 10 , 25 );
                          },
                          label: "Password",
                          hint: "Enter your password",
                          icon: controller.isShowPassword ? (Icons.key) : (Icons.key_off),
                          obscure: controller.isShowPassword,
                          onTapIcon: () {
                            controller.showPassword();
                          },
                          isNumber: false,
                        ),),
                      SizedBox(height: 10),
                      CustomTextButton(
                        onpressed: () {
                          controller.goToForgetPassword();
                        },
                        textLabel: "Forgot Password?",
                      ),
                      SizedBox(height: 30),
                      CustomMaterialButtonAuth(
                        onPressed: (){
                          controller.login();
                        },
                        label: "Continue",),
                      SizedBox(height: 100),
                      CustomHaveAnAccount(
                        text1: "Don't have an account? ",
                        text2: "Sign Up",
                        onTap: (){
                          controller.goToSignup();
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
              child: Container(color: AppColors.white.withOpacity(0.6)),
            ),
            Center(child: CircularProgressIndicator(color: AppColors.blue,)),
          ],
        )
        :Padding(
          padding: EdgeInsets.all(20),
          child: Form(
            key: controller.formstate,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 50),
                  CustomTitleAuth(
                    title: "Welcome Back",
                    subtitle1: "Sign in with your phone and password",
                    subtitle2: "to continue using the App",
                  ),
                  SizedBox(height: 50),
                  CustomPhoneField(
                    valid: (val) {
                      return validInput(val!, "Phone number");
                    },
                    initCountry: controller2.initCountry,
                    onInputChanged: (PhoneNumber numberWithCountryCode) {
                      controller.fullPhoneNumber =
                          numberWithCountryCode.phoneNumber ??
                              "";
                    },
                    textController: controller.phoneController,
                    icon: (Icons.phone_android_outlined),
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
                  //   onTapIcon: () {
                  //
                  //   },
                  // ),
                  SizedBox(height: 30),
                  GetBuilder<LoginControllerImp>(
                    builder: (controller) => CustomTextField(
                      textFormControl: controller.passwordController,
                      valid: (val) {
                        return validInput(val! , "Password" , 10 , 25 );
                      },
                      label: "Password",
                      hint: "Enter your password",
                      icon: controller.isShowPassword ? (Icons.key) : (Icons.key_off),
                      obscure: controller.isShowPassword,
                      onTapIcon: () {
                        controller.showPassword();
                      },
                      isNumber: false,
                    ),),
                  SizedBox(height: 10),
                  CustomTextButton(
                    onpressed: () {
                      controller.goToForgetPassword();
                    },
                    textLabel: "Forgot Password?",
                  ),
                  SizedBox(height: 30),
                  CustomMaterialButtonAuth(
                    onPressed: (){
                      controller.login();
                    },
                    label: "Continue",),
                  SizedBox(height: 100),
                  CustomHaveAnAccount(
                    text1: "Don't have an account? ",
                    text2: "Sign Up",
                    onTap: (){
                      controller.goToSignup();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        )
      )
    );
  }
}
