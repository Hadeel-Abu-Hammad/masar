import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_theme.dart';
import 'package:masar/core/services/services.dart';

class ChangeLocalController extends GetxController {

  late Locale language;
  static const String LangKEY = "lang";
  static const String Arabic = "ar";
  static const String English = "en";

  MyServices myServices = Get.find();

  ThemeData appTheme = themeEnglish;

  void changeLang(String langCode) {
    Locale locale = Locale(langCode);
    myServices.sharPref.setString(LangKEY, langCode);
    appTheme = langCode == Arabic ? themeArabic : themeEnglish;
    Get.changeTheme(appTheme);
    Get.updateLocale(locale);
  }

  @override
  void onInit() {
    String? currentLang = myServices.sharPref.getString(LangKEY);
    if (currentLang == Arabic) {
      language = Locale(Arabic);
      appTheme = themeArabic;
    }else if (currentLang == English) {
      language = Locale(English);
      appTheme = themeEnglish;
    }else {
      language = Locale(Get.deviceLocale?.languageCode ?? English);
    }
    super.onInit();
  }

}