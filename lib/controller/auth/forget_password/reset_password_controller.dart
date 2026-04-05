import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/constants/app_routes.dart';

abstract class ResetPasswordController extends GetxController {
  resetPassword();

  goBack();

}

class ResetPasswordControllerImp extends ResetPasswordController {



  late String phoneNumber;
  bool isShowPassword = true;
  bool isShowConfirmPassword = true;
  late TextEditingController passwordController;
  StatusRequest statusRequest = StatusRequest.none;
  late TextEditingController resetPasswordController;


  showPassword() {
    isShowPassword = !isShowPassword;
    update();
  }


  showConfirmPassword() {
    isShowConfirmPassword = !isShowConfirmPassword;
    update();
  }


  @override
  resetPassword()async {
    statusRequest = StatusRequest.loading;
    update();
    if (passwordController.text.trim() != resetPasswordController.text.trim()) {
      statusRequest = StatusRequest.none;
      update();
      Get.snackbar("Error", "Passwords do not match");
      return;
    }
    try {
      // isLoading = true;
      // update();
      String newPassword = passwordController.text.trim();
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection("users")
          .where("user_phoneNumber", isEqualTo: phoneNumber)
          .get();
      if (snapshot.docs.isNotEmpty) {
        await FirebaseFirestore.instance
            .collection("users")
            .doc(snapshot.docs.first.id)
            .update({"user_password": newPassword});
        statusRequest = StatusRequest.none;
        update();
        Get.offAllNamed(AppRoutes.successResetPass);
      } else {
        statusRequest = StatusRequest.none;
        update();
        Get.snackbar("Error", "User not found");
      }
    } catch (e) {
      statusRequest = StatusRequest.none;
      update();
      print(e);
      Get.snackbar("Error", "Something went wrong: $e");
    }

  }


  @override
  goBack() {
    Get.back();
  }


  @override
  void onInit() {
    // print(Get.arguments);
    passwordController = TextEditingController();
    resetPasswordController = TextEditingController();
    phoneNumber = Get.arguments["phoneNumber"];
    super.onInit();
  }


}