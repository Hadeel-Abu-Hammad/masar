import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';


class MyServices extends GetxService {
  late SharedPreferences sharPref;

  Future<MyServices> init()async {
    sharPref = await SharedPreferences.getInstance();
    return this;
  }

}

Future<void> initialServices()async {
  await Get.putAsync(() => MyServices().init());
}