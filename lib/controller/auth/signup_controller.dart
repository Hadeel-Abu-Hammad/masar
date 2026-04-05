import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';

abstract class SignupController extends GetxController {

  sendVerificationCode();

  // saveUserData();

  goBackToLogin();

}


class SignupControllerImp extends SignupController {

  late bool isSignUp;
  late String fullName;
  late String password;
  late int? myResendToken;
  String fullPhoneNumber = "";
  late String phoneNumber = "";
  late PhoneNumber initCountry;
  late String myVerificationId;
  late bool isShowPassword = true;
  late TextEditingController phoneController;
  late TextEditingController passwordController;
  late TextEditingController fullNameController;
  StatusRequest statusRequest = StatusRequest.none;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();


  @override
  sendVerificationCode()async {

    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      // print("بسم الله نبدا");
      fullPhoneNumber = normalizePhoneNumber(fullPhoneNumber, initCountry.dialCode!);
      // Get.snackbar("Phone Number", "Final number: $fullPhoneNumber");
      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: fullPhoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          statusRequest = StatusRequest.none;
          update();
          // print("تحقق تلقائيا من الرقم");
          Get.offAllNamed(AppRoutes.successSignup);
          // await FirebaseAuth.instance.signInWithCredential(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          statusRequest = StatusRequest.none;
          update();
          if (e.code == 'invalid-phone-number') {
            // isLoading = false;
            // update();
            // print(" ما زبط التحقق ${e.message}");
            Get.snackbar("Error", "The provided phone number is not valid");
          }
            // }else if (e.code == '') {
          //
          // }
        },
        codeSent: (String verificationId, int? resendToken) {
          myVerificationId = verificationId;
          myResendToken = resendToken;
          statusRequest = StatusRequest.none;
          update();
          // saveUserData();
          // print(" لووووووولييييششش $fullPhoneNumber");
          Get.toNamed(AppRoutes.VerifyCodeSignup, arguments: {
            "myVerificationId" : verificationId,
            "fullName" : fullNameController.text,
            "phoneNumber"    : fullPhoneNumber,
            "password" : passwordController.text,
            "initCountry" : initCountry.dialCode,
          });
        },
        // forceResendingToken: myResendToken ?? 0, // كانت عاملة مشاكل اخت الشلن
        timeout: const Duration(seconds: 60),
        codeAutoRetrievalTimeout: (String verificationId) {
          myVerificationId = verificationId;
          // print("خلصت مدة الرمز");
        },
      );
    }else {
      // print("ليه يا دنيا تحطي على جرحي كولونيا!");
    }

  }


  String normalizePhoneNumber(String val, String dialCode) {
    if (val.startsWith(dialCode + "0")) {
      return val.replaceFirst(dialCode + "0", dialCode);
    }
    return val;
  }


  // saveUserData() {
  //   fullName = fullNameController.text;
  //   phoneNumber = fullPhoneNumber;
  //   password = passwordController.text;
  //   isSignUp = true;
  // }


  @override
  goBackToLogin() {
    Get.offNamed(AppRoutes.login);
  }


  void showPassword() {
    isShowPassword = !isShowPassword;
    update();
  }


  @override
  void onInit() {
    fullNameController = TextEditingController();
    phoneController    = TextEditingController();
    passwordController = TextEditingController();
    initCountry = PhoneNumber(isoCode: 'JO', dialCode: '+962');
    super.onInit();
  }

}