import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/constants/app_routes.dart';

abstract class VerifyCodeController extends GetxController {
  checkCode();

  goBack();

}

class VerifyCodeControllerImp extends VerifyCodeController {

  late String smsUserCode;
  late String phoneNumber;
  late String myVerificationId;
  StatusRequest statusRequest = StatusRequest.none;



  @override
  void onInit() {
    myVerificationId = Get.arguments["myVerificationId"];
    phoneNumber = Get.arguments["phoneNumber"];
    super.onInit();
  }


  @override
  checkCode()async {
    statusRequest = StatusRequest.loading;
    update();
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: myVerificationId,
        smsCode: smsUserCode.trim(),
      );
      UserCredential userCredential =
      await FirebaseAuth.instance.signInWithCredential(credential);
      if (userCredential.user != null) {
        statusRequest = StatusRequest.none;
        update();
        Get.toNamed(AppRoutes.resetPassword, arguments: {
          "phoneNumber": phoneNumber,
        });
      } else {
        statusRequest = StatusRequest.none;
        update();
        Get.snackbar("Error", "Verification failed");
      }
    } catch (e) {
      statusRequest = StatusRequest.none;
      update();
      Get.snackbar("Error", "Invalid verification code");
    }


  }


  @override
  goBack() {
    Get.back();
  }


}

