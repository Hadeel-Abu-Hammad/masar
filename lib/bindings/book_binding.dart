import 'package:get/get.dart';
import 'package:masar/controller/home/book_controller.dart';

class BookBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BookControllerImp>(() => BookControllerImp());
  }
}