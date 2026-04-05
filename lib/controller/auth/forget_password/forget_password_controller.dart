import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/constants/app_routes.dart';

abstract class ForgetPasswordController extends GetxController {
  checkPhone();

  goBack();

}

class ForgetPasswordControllerImp extends ForgetPasswordController {


  late int? myResendToken;
  late String myVerificationId;
  String numberForgetPass = "";
  late PhoneNumber initCountryForgetPass;
  late TextEditingController phoneController;
  StatusRequest statusRequest = StatusRequest.none;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();


  @override
  checkPhone()async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      numberForgetPass = normalizePhoneNumber(numberForgetPass, initCountryForgetPass.dialCode!);
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection("users")
          .where("user_phoneNumber", isEqualTo: numberForgetPass)
          .get();
      if (snapshot.docs.isNotEmpty) {
        await FirebaseAuth.instance.verifyPhoneNumber(
          phoneNumber: numberForgetPass,
          verificationCompleted: (PhoneAuthCredential credential) async {
            statusRequest = StatusRequest.none;
            update();
            // print("تحقق تلقائيا من الرقم");
            // Get.toNamed(AppRoutes.resetPassword, arguments: {
            //   "phoneNumber": numberForgetPass,
            // });
            // await FirebaseAuth.instance.signInWithCredential(credential);
          },
          verificationFailed: (FirebaseAuthException e) {
            statusRequest = StatusRequest.none;
            update();
            if (e.code == 'invalid-phone-number') {
              // isLoading = false;
              // update();
              // print(" ما زبط التحقق ${e.message}");
              Get.snackbar("Error", "Some thing went rong");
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
            Get.toNamed(AppRoutes.VerfiyCode, arguments: {
              "myVerificationId" : verificationId,
              "phoneNumber"    : numberForgetPass,
              "initCountry" : initCountryForgetPass.dialCode,
            });
          },
          // forceResendingToken: myResendToken ?? 0, // كانت عاملة مشاكل اخت الشلن
          timeout: const Duration(seconds: 60),
          codeAutoRetrievalTimeout: (String verificationId) {
            myVerificationId = verificationId;
            // print("خلصت مدة الرمز");
          },
        );
      } else {
        Get.snackbar("Error", "This phone number is not registered");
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
  goBack() {
    Get.back();
  }

  @override
  void onInit() {
    phoneController = TextEditingController();
    initCountryForgetPass = PhoneNumber(isoCode: 'JO', dialCode: '+962');
    super.onInit();
  }

}