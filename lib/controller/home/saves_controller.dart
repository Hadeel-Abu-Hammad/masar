import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/services/services.dart';


abstract class SavesController extends GetxController{

  Future<void> fetchSaves() async{}

  isSave(String carId){}

  Future<void> switchSave(String carId) async{}


}


class SavesControllerImp extends SavesController {


  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  Rx<StatusRequest> statusRequest = StatusRequest.none.obs;
  final MyServices myServices = Get.find();
  var saveIds = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchSaves();
  }


  Future<void> fetchSaves() async {
    statusRequest.value = StatusRequest.none;
    final userId = myServices.sharPref.getString("user_id");
    if (userId == null) return;
    final snapshot = await _firestore
        .collection('users')
        .doc(userId)
        .collection('saves')
        .get();
    saveIds.value = snapshot.docs.map((doc) => doc.id).toList();
    statusRequest.value = StatusRequest.none;
  }


  bool isSave(String carId) {
    return saveIds.contains(carId);
  }


  Future<void> switchSave(String carId) async {
    final userId = myServices.sharPref.getString("user_id");
    if (userId == null) {
      Get.snackbar('Login Required', 'Please login to save favorites cars', backgroundColor: AppColors.white, snackPosition: SnackPosition.BOTTOM);
      return;
    }

    final docRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('saves')
        .doc(carId);

    if (isSave(carId)) {
      await docRef.delete();
      saveIds.remove(carId);
      // Get.snackbar('Removed', 'Car removed from favorites');
    } else {
      await docRef.set({
        'carId': carId,
        'addedAt': FieldValue.serverTimestamp(),
      });
      saveIds.add(carId);
      // Get.snackbar('Added', 'Car added to favorites');
    }
  }


}