import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:masar/core/services/services.dart';

abstract class LoginController extends GetxController {
  login();

  goToSignup();

  goToForgetPassword();

}

class LoginControllerImp extends LoginController {



  String? redirectRoute;
  bool isShowPassword = true;
  String? initCountryDialcode;
  String fullPhoneNumber = "";
  Map<String, dynamic>? bookingData;
  MyServices myServices = Get.find();
  late TextEditingController phoneController;
  late TextEditingController passwordController;
  StatusRequest statusRequest = StatusRequest.none;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();



  showPassword() {
    isShowPassword = !isShowPassword;
    update();
  }


  @override
  login()async {
    if (formstate.currentState!.validate()) {
      try {
        statusRequest = StatusRequest.loading;
        update();
        fullPhoneNumber = normalizePhoneNumber(fullPhoneNumber, initCountryDialcode ?? "");
        print("========== DEBUG INFO ==========");
        print("Original phone: $fullPhoneNumber");
        print("Dial code: ${initCountryDialcode}");
        print("Normalized phone: $fullPhoneNumber");

        QuerySnapshot snapshot = await FirebaseFirestore.instance
            .collection("users")
            .where("user_phoneNumber", isEqualTo: fullPhoneNumber)
            .get();
        if (snapshot.docs.isEmpty) {
          Get.snackbar("Error", "phone number doesn't exist");
          statusRequest = StatusRequest.none;
          update();
        } else {
          String user_id = snapshot.docs.first.id;
          var userData = snapshot.docs.first.data() as Map<String, dynamic>;
          String user_fullName = userData["user_fullName"] ?? "";
          if (userData["user_password"] == passwordController.text) {
            myServices.sharPref.setString("user_id", user_id);
            myServices.sharPref.setString("user_fullName", user_fullName);
            myServices.sharPref.setString("user_phoneNumber", fullPhoneNumber);
            myServices.sharPref.setString("user_password", passwordController.text);
            myServices.sharPref.setString("user_step", "2");

            if (redirectRoute != null && bookingData != null) {
              Get.offAllNamed(redirectRoute!, arguments: bookingData);
            } else {
              Get.offAllNamed(AppRoutes.Home);
            }

          } else {
            Get.snackbar("Error", "rong password");
          }
        }
        statusRequest = StatusRequest.none;
        update();
      } catch (e) {
        statusRequest = StatusRequest.none;
        update();
        Get.snackbar("Error", "$e");
        print("$e");
      }
    }

  }


  String normalizePhoneNumber(String val, String dialCode) {
    val = val.replaceAll(RegExp(r'[\s\-]'), '');
    if (val.startsWith(dialCode + "0")) {
      val = val.replaceFirst(dialCode + "0", dialCode);
    }
    if (!val.startsWith(dialCode)) {
      val = dialCode + val.replaceFirst(RegExp(r'^0+'), '');
    }
    return val;
  }


  @override
  goToSignup() {
    Get.offNamed(AppRoutes.signup);
  }


  @override
  void onInit() {
    FirebaseMessaging.instance.getToken().then((value) {
      print("================$value================");
      String? token = value;
    });
    phoneController = TextEditingController();
    passwordController = TextEditingController();

    final args = Get.arguments;
    if (args != null) {
      redirectRoute = args['redirect'];
      bookingData = args['bookingData'];
    }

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