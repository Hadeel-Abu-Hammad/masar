import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:masar/core/constants/app_routes.dart';

abstract class SuccessResetPassController extends GetxController {

  goToLogin();

}

class SuccessResetPassControllerImp extends SuccessResetPassController {


  bool isLoading = false;


  @override
  goToLogin() {
    isLoading = true;
    update();
    Get.offAllNamed(AppRoutes.login);
  }

}