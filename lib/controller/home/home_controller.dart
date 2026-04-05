import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/services/services.dart';
import 'package:masar/view/screen/home/saves.dart';
import 'package:masar/view/screen/home/store.dart';
import 'package:masar/view/screen/home/offers.dart';
import 'package:masar/view/screen/home/profile/profile.dart';

abstract class HomeController extends GetxController{

  changePage(int i);

}


class HomeControllerImp extends HomeController{
  
  int currentPage = 0;
  MyServices myServices = Get.find();

  final List<Widget> pages = [
    Store(),
    Offers(),
    Saves(),
    Profile(),
  ];

  final List  titleBottomBar = [
    "store" ,
    "offers" ,
    "saves" ,
    "profile"
  ] ;

  @override
  changePage(int i) {
    currentPage = i;
    update();
  }


}