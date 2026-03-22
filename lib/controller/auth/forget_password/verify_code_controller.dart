import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:masar/core/constants/app_routes.dart';

abstract class VerifyCodeController extends GetxController {
  checkCode();

  goBack();

}

class VerifyCodeControllerImp extends VerifyCodeController {

  bool isLoading = false;
  late String smsUserCode;
  late String phoneNumber;
  late String myVerificationId;


  @override
  void onInit() {
    myVerificationId = Get.arguments["myVerificationId"];
    phoneNumber = Get.arguments["phoneNumber"];
    super.onInit();
  }


  @override
  checkCode()async {
    isLoading = true;
    update();
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: myVerificationId,
        smsCode: smsUserCode.trim(),
      );
      UserCredential userCredential =
      await FirebaseAuth.instance.signInWithCredential(credential);
      if (userCredential.user != null) {
        isLoading = false;
        update();
        Get.toNamed(AppRoutes.resetPassword, arguments: {
          "phoneNumber": phoneNumber,
        });
      } else {
        isLoading = false;
        update();
        Get.snackbar("Error", "Verification failed");
      }
    } catch (e) {
      isLoading = false;
      update();
      Get.snackbar("Error", "Invalid verification code");
    }


  }


  @override
  goBack() {
    Get.back();
  }


}

