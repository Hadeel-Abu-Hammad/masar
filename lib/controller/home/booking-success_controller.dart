import 'package:get/get.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/constants/app_routes.dart';

abstract class BookingSuccessController extends GetxController {

  goToMyBooking(){}

  goToHome() {}

}

class BookingSuccessControllerImp extends BookingSuccessController {



  late final args;
  late final bookingId;
  late final totalPrice;
  late final paymentOption;
  late final title;
  late final firstName;
  late final email;
  StatusRequest statusRequest = StatusRequest.none;


  @override
  void onInit() {
    super.onInit();
    args = Get.arguments as Map<String, dynamic>;
    bookingId = args['bookingId'];
    title = args['title'];
    firstName = args['firstName'];
    email = args['email'];
    totalPrice = args['totalPrice'];
    paymentOption = args['paymentOption'];
  }

  goToHome() {
    statusRequest = StatusRequest.loading;
    update();
    Get.offAllNamed(AppRoutes.Home);
  }
  
  goToMyBooking() {
    statusRequest = StatusRequest.loading;
    update();
    Get.toNamed(AppRoutes.MyBookings);
    statusRequest = StatusRequest.none;
    update();
  }



}
