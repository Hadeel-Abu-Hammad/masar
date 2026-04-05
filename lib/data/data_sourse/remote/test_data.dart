import 'package:masar/app_api_links.dart';
import 'package:masar/core/class/crud.dart';

class TestData {
  Crud crud;
  TestData(this.crud);
  getData() async {
    var response = await crud.postData(AppApiLinks.test, {});
    return response.fold((l) => l, (r) => r);
  }
}