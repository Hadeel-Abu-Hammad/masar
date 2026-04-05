import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shared_preferences/shared_preferences.dart';


class MyServices extends GetxService {
  late SharedPreferences sharPref;

  Future<MyServices> init()async {
    await Firebase.initializeApp();
    sharPref = await SharedPreferences.getInstance();
    return this;
  }

}

Future<void> initialServices()async {
  await Get.putAsync(() => MyServices().init());
  NotificationSettings settings = await FirebaseMessaging.instance.requestPermission( //
    alert: true,
    badge: true,
    sound: true,
  );
  print('User granted permission: ${settings.authorizationStatus}'); //

}