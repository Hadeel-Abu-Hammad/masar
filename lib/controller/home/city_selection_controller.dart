import 'package:get/get.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/data/model/city_model.dart';

abstract class CitySelectionController extends GetxController{



}


class CitySelectionControllerImp extends CitySelectionController{


  late final Function(CityModel)? CitySelected;
  StatusRequest statusRequest = StatusRequest.none;

  void onCitySelected(CityModel city) async {
    if (CitySelected != null) {
      CitySelected!(city);
    } else {
      Get.back(result: city);
    }
  }

}