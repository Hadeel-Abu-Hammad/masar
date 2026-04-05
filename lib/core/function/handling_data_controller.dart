import 'package:masar/core/class/status_request.dart';

handlingDataController (response) {
  if (response is StatusRequest) {
    return response;
  }else {
    return StatusRequest.success;
  }
}