import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/core/services/services.dart';

class MyMiddleware extends GetMiddleware {

  MyServices myServices = Get.find();

  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    if (myServices.sharPref.getString("user_step") == "2") { // ال user عمل login
      return RouteSettings (name: AppRoutes.Home);
    }
    if (myServices.sharPref.getString("user_step") == "1") { // ال user شاف on-boarding كلها
      return RouteSettings (name: AppRoutes.Home);
    }
    return null;
  }

}
