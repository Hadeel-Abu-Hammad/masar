import 'package:get/get.dart';
import 'package:masar/controller/home/booking-success_controller.dart';

class BookingSuccessBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BookingSuccessControllerImp>(() => BookingSuccessControllerImp());
  }
}