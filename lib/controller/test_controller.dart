import 'package:get/get_core/src/get_main.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:masar/data/data_sourse/remote/test_data.dart';
import 'package:masar/core/function/handling_data_controller.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class TestController extends GetxController {

  TestData testData = TestData(Get.find());

  List data = [];
  late StatusRequest statusRequest;

  getData()async {
    statusRequest = StatusRequest.loading;
    var response = await testData.getData();
    print("=============================== Controller $response ") ;
    statusRequest = handlingDataController(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        data.addAll(response['data']);
      }else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    getData();
    super.onInit();
  }


}
