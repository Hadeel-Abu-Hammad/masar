import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class OffersController extends GetxController{

  void fetchOffersFromCars(){}

  void goToDetails(){}

  Future<void> refresh()async {}


}


class OffersControllerImp extends OffersController {


  var offers = <Map<String, dynamic>>[].obs;
  final searchController = TextEditingController();
  Rx<StatusRequest> statusRequest = StatusRequest.none.obs;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;



  @override
  void onInit() {
    super.onInit();
    fetchOffersFromCars();
  }


  Future<void> refresh()async {
    return await fetchOffersFromCars();
  }


  @override
  Future<void> fetchOffersFromCars() async {
    statusRequest.value = StatusRequest.loading;
    try {
      final vendorsSnapshot = await _firestore.collection('vendors').get();
      List<Map<String, dynamic>> allOffers = [];

      for (var vendorDoc in vendorsSnapshot.docs) {
        final vendorId = vendorDoc.id;
        final carsSnapshot = await _firestore
            .collection('vendors')
            .doc(vendorId)
            .collection('cars')
            .where('discountPercentage', isGreaterThan: 0)
            .get();

        for (var carDoc in carsSnapshot.docs) {
          final data = carDoc.data();
          allOffers.add({
            'id': carDoc.id,
            'carImage': data['image'] ?? '',
            'title': 'Up to ${data['discountPercentage']}% OFF',
            'subtitle': '${data['brand']} ${data['name']} - was \$${data['pricePerDay']}, now \$${data['discountedPrice']}',
            'offerNumber': data['discountPercentage'],
            // 'offerEndDate': DateTime.now().add(Duration(days: 30)),
          });
        }
      }
      offers.value = allOffers;
      statusRequest.value = StatusRequest.none;
    } catch (e) {
      print("Error fetching offers: $e");
    } finally {
      statusRequest.value = StatusRequest.none;
    }
  }


  @override
  void goToDetails() {
    Get.toNamed(AppRoutes.carDetails);
  }

}
