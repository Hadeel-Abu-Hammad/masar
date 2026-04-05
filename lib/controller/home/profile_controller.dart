import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/core/services/services.dart';

abstract class ProfileController extends GetxController{

  logout(){}

  goToAuthPages(){}

}



class ProfileControllerImp extends ProfileController{

  late bool isLoggedIn;
  late String userName;
  late String userPhone;
  MyServices myServices = Get.find();
  StatusRequest statusRequest = StatusRequest.none;

  @override
  void onInit() {
    isLoggedIn  = myServices.sharPref.getString("user_step") == "2";
    userName  = myServices.sharPref.getString("user_fullName") ?? "";
    userPhone = myServices.sharPref.getString("user_phoneNumber") ?? "";
    super.onInit();
  }

  logout(){
     statusRequest = StatusRequest.loading;
     update();
     try{
       cleanUserData();
       Get.offAllNamed(AppRoutes.Home);
     }catch(e){
       statusRequest = StatusRequest.none;
       update();
       Get.snackbar(
           "Error",
           "An error occurred while logging out: ${e.toString()}",
           snackPosition: SnackPosition.BOTTOM,
           backgroundColor: Colors.red,
           colorText: Colors.white,
           duration: const Duration(seconds: 3),
       );
       print(e);
     }



   }

  cleanUserData() {
     myServices.sharPref.remove("user_id");
     myServices.sharPref.remove("user_fullName");
     myServices.sharPref.remove("user_phoneNumber");
     myServices.sharPref.remove("user_password");
     myServices.sharPref.setString("user_step", "1");
     isLoggedIn = false;
     userName = "";
     userPhone = "";
     update();
   }

  goBack(){
     Get.back();
  }

  goToAuthPages(){
     Get.toNamed(AppRoutes.login);
  }

  //  void deleteAccount() async {
//   try {
//     statusRequest = StatusRequest.loading;
//     update();
//     await cleanUserData();
//     statusRequest = StatusRequest.none;
//     update();
//     Get.snackbar(
//       "Account Deleted",
//       "Your account has been permanently deleted",
//       snackPosition: SnackPosition.BOTTOM,
//       backgroundColor: Colors.red,
//       colorText: Colors.white,
//     );
//     Get.offAllNamed(AppRoutes.login);
//   } catch (e) {
//     statusRequest = StatusRequest.none;
//     update();
//     Get.snackbar("Error", "Failed to delete account");
//   }
// }


}

