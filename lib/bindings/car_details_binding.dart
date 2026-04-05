import 'package:get/get.dart';
import '../controller/home/car_details_controller.dart';

class CarDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CarDetailsController>(() => CarDetailsController());
  }
}