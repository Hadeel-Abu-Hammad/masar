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
    if (myServices.sharPref.getString("seeOnBoarding") == "1") {
      return RouteSettings (name: AppRoutes.login);
    }
    return null;
  }

}
