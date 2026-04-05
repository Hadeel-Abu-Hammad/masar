// bindings/car_results_binding.dart
import 'package:get/get.dart';
import '../controller/home/car_results_controller.dart';

class CarResultsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CarResultsController>(() => CarResultsController());
  }
}