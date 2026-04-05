import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:masar/controller/home/saves_controller.dart';


abstract class StoreController extends GetxController {

  void fetchAllCars(){}

  Future<void> refresh()async {}

  void searchCars(String query) {}

  void switchSave(String carId){}

}


class StoreControllerImp extends StoreController {


  var isLoading = true.obs;
  final int minPopularBookings = 50;
  var allCars = <Map<String, dynamic>>[].obs;
  var topRatedCars = <Map<String, dynamic>>[].obs;
  var mostUsedCars = <Map<String, dynamic>>[].obs;
  final searchController = TextEditingController();
  Rx<StatusRequest> statusRequest = StatusRequest.none.obs;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final SavesController savesController = Get.put(SavesControllerImp());



  @override
  void onInit() {
    super.onInit();
    fetchAllCars();
  }


  @override
  Future<void> refresh() async {
    return await fetchAllCars();
  }


  @override
  Future<void> fetchAllCars() async {
    isLoading.value = true;
    statusRequest.value = StatusRequest.loading;
    try {
      final vendorsSnapshot = await _firestore.collection('vendors').get();
      List<Map<String, dynamic>> allCars = [];
      for (var vendorDoc in vendorsSnapshot.docs) {
        final vendorId = vendorDoc.id;
        final vendorName = vendorDoc.data()['companyInfo']?['companyName'] ?? '';
        final vendorLogo = vendorDoc.data()['documents']?['companyLogoUrl'] ?? '';

        final carsSnapshot = await _firestore
            .collection('vendors')
            .doc(vendorId)
            .collection('cars')
            .where('availability', isEqualTo: true)
            .get();

        for (var carDoc in carsSnapshot.docs) {
          final data = carDoc.data();
          String location = '';
          final pickupLocations = data['pickupLocations'];
          if (pickupLocations != null && pickupLocations.isNotEmpty) {
            final firstLocation = pickupLocations[0];
            if (firstLocation is Map) {
              location = firstLocation['name'] ?? firstLocation['city'] ?? '';
            } else if (firstLocation is String) {
              if (firstLocation.contains(',')) {
                final parts = firstLocation.split(',');
                location = parts.length > 1 ? parts.last.trim() : firstLocation;
              } else {
                location = firstLocation;
              }
            }
          }

          allCars.add({
            'id': carDoc.id,
            'vendorId': vendorId,
            'vendorName': vendorName,
            'vendorLogo': vendorLogo,
            'name': data['name'] ?? '',
            'brand': data['brand'] ?? '',
            'model': data['model'] ?? '',
            'year': data['year'] ?? 2020,
            'image': data['image'] ?? '',
            'rating': (data['rating'] ?? 0).toDouble(),
            'totalReviews': (data['totalReviews'] ?? 0).toInt(),
            'totalBookings': (data['totalBookings'] ?? 0).toInt(),
            'location': location,
            'pricePerDay': (data['pricePerDay'] ?? 0).toDouble(),
            'originalPrice': (data['pricePerDay'] ?? 0).toDouble(),
            'discountPercentage': (data['discountPercentage'] ?? 0).toDouble(),
            'isSave': savesController.isSave(carDoc.id),
          });
        }
      }

      this.allCars.value = List.from(allCars);

      topRatedCars.value = List.from(allCars)
        ..sort((a, b) => (b['rating'] as double).compareTo(a['rating'] as double));

      const double minRatingThreshold = 3;
      topRatedCars.value = topRatedCars
          .where((car) => (car['rating'] as double) >= minRatingThreshold)
          .toList();

      mostUsedCars.value = List.from(allCars)
        ..sort((a, b) => (b['totalBookings'] as int).compareTo(a['totalBookings'] as int));

      mostUsedCars.value = mostUsedCars
          .where((car) => (car['totalBookings'] as int) >= minPopularBookings)
          .toList();

    } catch (e) {
      print("Error fetching cars: $e");
    } finally {
      statusRequest.value = StatusRequest.none;
    }
  }


  @override
  void searchCars(String query) {}


  @override
  Future<void> switchSave(String carId) async {
    final newSaveState = !savesController.isSave(carId);
    for (var car in topRatedCars) {
      if (car['id'] == carId) car['isSave'] = newSaveState;
    }
    for (var car in mostUsedCars) {
      if (car['id'] == carId) car['isSave'] = newSaveState;
    }
    topRatedCars.refresh();
    mostUsedCars.refresh();

    try {
      await savesController.switchSave(carId);
      final actualState = savesController.isSave(carId);
      if (actualState != newSaveState) {
        for (var car in topRatedCars) {
          if (car['id'] == carId) car['isSave'] = actualState;
        }
        for (var car in mostUsedCars) {
          if (car['id'] == carId) car['isSave'] = actualState;
        }
        topRatedCars.refresh();
        mostUsedCars.refresh();
      }
    } catch (e) {
      final oldState = !newSaveState;
      for (var car in topRatedCars) {
        if (car['id'] == carId) car['isSave'] = oldState;
      }
      for (var car in mostUsedCars) {
        if (car['id'] == carId) car['isSave'] = oldState;
      }
      topRatedCars.refresh();
      mostUsedCars.refresh();
      Get.snackbar('Error', 'Failed to save car');
    }
  }


}