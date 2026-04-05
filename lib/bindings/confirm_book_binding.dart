import 'package:get/get.dart';
import 'package:masar/controller/home/confirm_book_controller.dart';

class ConfirmBookBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ConfirmBookControllerImp>(() => ConfirmBookControllerImp());
  }
}