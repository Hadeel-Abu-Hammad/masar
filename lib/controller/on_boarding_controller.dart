import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/core/services/services.dart';
import 'package:masar/data/data_sourse/static/on_boarding_static.dart';

abstract class OnBoardingController extends GetxController {
  next();
  onPageChanged(int index);
}

class OnBoardingControllerImp extends OnBoardingController {

  int currentPage = 0;
  late PageController pageController;
  MyServices myServices = Get.find();

  @override
  next() {
    currentPage++;

    if (currentPage > onBoardingList.length - 1) {
      myServices.sharPref.setString("seeOnBoarding", "1");
      Get.offAllNamed(AppRoutes.login);
    }else {
      pageController.animateToPage(currentPage, duration: Duration(milliseconds: 600), curve: Curves.easeInOut);
    }

  }

  @override
  onPageChanged(int index) {
    currentPage = index;
    update();
  }

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }

}