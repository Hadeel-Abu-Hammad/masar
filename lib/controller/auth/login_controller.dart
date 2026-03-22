import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class LoginController extends GetxController {
  login();

  goToSignup();

  goToForgetPassword();

}

class LoginControllerImp extends LoginController {

  bool isLoading = false;
  bool isShowPassword = true;
  String? initCountryDialcode;
  String fullPhoneNumber = "";
  late TextEditingController phoneController;
  late TextEditingController passwordController;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  showPassword() {
    isShowPassword = !isShowPassword;
    update();
  }


  @override
  login()async {

    if (formstate.currentState!.validate()) {
      try {
        isLoading = true;
        update();
        fullPhoneNumber = normalizePhoneNumber(fullPhoneNumber, initCountryDialcode ?? "");
        QuerySnapshot snapshot = await FirebaseFirestore.instance
            .collection("users")
            .where("user_phoneNumber", isEqualTo: fullPhoneNumber)
            .get();
        if (snapshot.docs.isEmpty) {
          Get.snackbar("Error", "phone number doesn't exist");
        } else {
          var userData = snapshot.docs.first.data() as Map<String, dynamic>;
          if (userData["user_password"] == passwordController.text) {
            Get.offAllNamed(AppRoutes.Home);
          } else {
            Get.snackbar("Error", "rong password");
          }
        }
        isLoading = false;
        update();
      } catch (e) {
        isLoading = false;
        update();
        Get.snackbar("Error", "$e");
        print("$e");
      }
    }

  }


  String normalizePhoneNumber(String val, String dialCode) {
    if (val.startsWith(dialCode + "0")) {
      return val.replaceFirst(dialCode + "0", dialCode);
    }
    return val;
  }


  @override
  goToSignup() {
    Get.offNamed(AppRoutes.signup);
  }


  @override
  void onInit() {
    phoneController = TextEditingController();
    passwordController = TextEditingController();

    if (Get.arguments != null && Get.arguments["initCountry"] != null) {
      initCountryDialcode = Get.arguments["initCountry"];
    } else {initCountryDialcode = "+962";}

    super.onInit();
  }


  @override
  goToForgetPassword() {
    Get.toNamed(AppRoutes.ForgetPassword);
  }

}