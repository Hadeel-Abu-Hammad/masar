import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:masar/controller/home/home_controller.dart';
import 'package:masar/controller/home/saves_controller.dart';
import 'package:masar/core/class/crud.dart';
import 'package:masar/core/services/location_services.dart';

class InitBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(LocationService());
    Get.put(HomeControllerImp(), permanent: true);
  }
}