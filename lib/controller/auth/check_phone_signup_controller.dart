import 'package:get/get.dart';
import 'package:masar/core/constants/app_routes.dart';

abstract class CheckPhoneSignupController extends GetxController {
  checkPhone();

  goToVerifyCodeSignup();

  goBack();

}

class CheckPhoneSignupControllerImp extends CheckPhoneSignupController {

  late String verifyCode;

  @override
  checkPhone() {}

  @override
  goToVerifyCodeSignup() {
    Get.offNamed(AppRoutes.VerifyCodeSignup);
  }

  @override
  goBack() {
    Get.back();
  }


}