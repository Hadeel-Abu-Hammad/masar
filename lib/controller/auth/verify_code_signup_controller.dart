import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/controller/auth/signup_controller.dart';

abstract class VerifyCodeSignupController extends SignupControllerImp {

  checkCode();

  addUserDataToFirebase(String uid);

  goBack();

}

class VerifyCodeSignupControllerImp extends VerifyCodeSignupController {


  late String smsUserCode;
  StatusRequest statusRequest = StatusRequest.none;



  @override
  void onInit() {
    myVerificationId = Get.arguments["myVerificationId"];
    fullName = Get.arguments["fullName"];
    phoneNumber = Get.arguments["phoneNumber"];
    password = Get.arguments["password"];
    super.onInit();
  }


  @override
  checkCode()async {

      try {
        // Get.snackbar((myVerificationId), (fullPhoneNumber));
        // print(myVerificationId+fullPhoneNumber);
        PhoneAuthCredential credential = PhoneAuthProvider.credential(
          verificationId: myVerificationId,
          smsCode: smsUserCode.trim(),
        );

        UserCredential userCredential =
        await FirebaseAuth.instance.signInWithCredential(credential);

        await addUserDataToFirebase(userCredential.user!.uid);
        Get.offAllNamed(AppRoutes.Home);
      }catch (e) {
        // Get.snackbar("Error", "Invalid verification code");
        // print(" خطأ في التحقق$e");
      }

  }


  @override
  addUserDataToFirebase(String uid) async {
    await FirebaseFirestore.instance.collection("users").doc(uid).set({
      "user_id": uid,
      "user_fullName" : fullName,
      "user_phoneNumber" : phoneNumber,
      "user_password" : password,
      "createdAt": DateTime.now(),
    });
    // print(" تم حفظ بيانات المستخدم في Firestore");

  }


  @override
  goBack() {
    Get.back();
  }



}