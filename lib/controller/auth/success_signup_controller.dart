import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/constants/app_routes.dart';

abstract class SuccessSignupController extends GetxController {

  goToLogin();

}

class SuccessSignupControllerImp extends SuccessSignupController {

  StatusRequest statusRequest = StatusRequest.none;

  @override
  goToLogin() {
    Get.offAllNamed(AppRoutes.login);
  }

}