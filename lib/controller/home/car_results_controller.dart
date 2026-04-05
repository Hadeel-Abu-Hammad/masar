import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/data/model/branch_model.dart';

class CarResultsController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  late BranchModel pickupBranch;
  late BranchModel returnBranch;
  late DateTime pickupDate;
  late DateTime returnDate;
  late String pickupTime;
  late String returnTime;
  late int days;
  late int driverAge;
  var isLoading = true.obs;
  late String driverCategory;
  StatusRequest statusRequest = StatusRequest.none;
  var cars = <Map<String, dynamic>>[].obs;
  var filteredCars = <Map<String, dynamic>>[].obs;
  var selectedTransmission = ''.obs;
  var selectedFuelType = ''.obs;
  var selectedCarType = ''.obs;
  var minPrice = 0.obs;
  var maxPrice = 500.obs;
  var showOnlyAvailable = true.obs;
  var transmissionTypes = ['Automatic', 'Manual'];
  var fuelTypes = ['Petrol', 'Diesel', 'Electric', 'Hybrid'];
  var carTypes = ['Economy', 'Compact', 'SUV', 'Luxury', 'Sports', 'Van'];

  @override
  void onInit() {
    super.onInit();

    // استلام المعاملات
    final args = Get.arguments as Map<String, dynamic>;
    pickupBranch = BranchModel.fromJson(args['pickupBranch']);
    returnBranch = BranchModel.fromJson(args['returnBranch']);
    pickupDate = DateTime.parse(args['pickupDate']);
    returnDate = DateTime.parse(args['returnDate']);
    pickupTime = args['pickupTime'];
    returnTime = args['returnTime'];
    days = args['days'];
    driverAge = args['driverAge'];
    driverCategory = args['driverCategory'];

    fetchAvailableCars();
  }

  Future<void> fetchAvailableCars() async {
    isLoading.value = true;
    try {
    statusRequest = StatusRequest.loading;
    update();
      final vendorDoc = await _firestore
          .collection('vendors')
          .doc(pickupBranch.vendorId)
          .get();
      final vendorData = vendorDoc.data();
      final vendorLogo = vendorData?['documents']?['companyLogoUrl'] ?? '';
      final vendorName = vendorData?['companyInfo']?['companyName'] ?? '';

      print('Vendor Logo: $vendorLogo');
      print('Vendor Name: $vendorName');

      final carsSnapshot = await _firestore
          .collection('vendors')
          .doc(pickupBranch.vendorId)
          .collection('cars')
          .where('availability', isEqualTo: true)
          .get();

      final List<Map<String, dynamic>> availableCars = [];

      for (var doc in carsSnapshot.docs) {
        final data = doc.data();

        final isAvailable = await _checkCarAvailability(
          doc.id,
          pickupBranch.vendorId,
          pickupDate,
          returnDate,
        );

        if (isAvailable) {
          availableCars.add({
            'id': doc.id,
            'name': data['name'] ?? '',
            'brand': data['brand'] ?? '',
            'model': data['model'] ?? '',
            'year': data['year'] ?? 2024,
            'pricePerDay': data['pricePerDay'] ?? 0,
            'image': data['image'] ?? '',
            'transmission': data['transmission'] ?? '',
            'fuelType': data['fuelType'] ?? '',
            'seats': data['seats'] ?? 4,
            'airConditioning': data['airConditioning'] ?? true,
            'features': data['features'] ?? [],
            'rating': data['rating'] ?? 0.0,
            'totalReviews': data['totalReviews'] ?? 0,
            'category': data['category'] ?? 'Economy',
            'discountPercentage': data['discountPercentage'] ?? 0,
            'discountedPrice': data['discountedPrice'] ?? data['pricePerDay'],
            'vendorLogo': vendorLogo,
            'vendorName': vendorName,
          });
        }
      }

      cars.value = availableCars;
      filteredCars.value = availableCars;
      statusRequest = StatusRequest.none;
      update();

    } catch (e) {
      print('Error fetching cars: $e');
    } finally {
      statusRequest = StatusRequest.none;
      update();
      isLoading.value = false;
    }
  }

  Future<bool> _checkCarAvailability(
      String carId,
      String vendorId,
      DateTime startDate,
      DateTime endDate,
      ) async {
    try {
      final bookingsSnapshot = await _firestore
          .collection('vendors')
          .doc(vendorId)
          .collection('bookings')
          .where('carId', isEqualTo: carId)
          .where('status', whereIn: ['confirmed', 'active', 'pending'])
          .get();

      for (var doc in bookingsSnapshot.docs) {
        final data = doc.data();
        final bookingStart = (data['startDate'] as Timestamp).toDate();
        final bookingEnd = (data['endDate'] as Timestamp).toDate();

        if (startDate.isBefore(bookingEnd) && endDate.isAfter(bookingStart)) {
          return false;
        }
      }

      return true;
    } catch (e) {
      print('Error checking availability: $e');
      return false;
    }
  }

  void applyFilters() {
    var filtered = List<Map<String, dynamic>>.from(cars);

    if (selectedTransmission.value.isNotEmpty) {
      filtered = filtered.where((car) {
        return car['transmission'].toLowerCase() == selectedTransmission.value.toLowerCase();
      }).toList();
    }


    if (selectedFuelType.value.isNotEmpty) {
      filtered = filtered.where((car) {
        return car['fuelType'].toLowerCase() == selectedFuelType.value.toLowerCase();
      }).toList();
    }


    if (selectedCarType.value.isNotEmpty) {
      filtered = filtered.where((car) {
        return car['category'].toLowerCase() == selectedCarType.value.toLowerCase();
      }).toList();
    }


    filtered = filtered.where((car) {
      final price = car['discountedPrice'] ?? car['pricePerDay'];
      return price >= minPrice.value && price <= maxPrice.value;
    }).toList();

    filteredCars.value = filtered;
  }


  void resetFilters() {
    selectedTransmission.value = '';
    selectedFuelType.value = '';
    selectedCarType.value = '';
    minPrice.value = 0;
    maxPrice.value = 500;
    filteredCars.value = cars;
  }

  double calculateTotalPrice(double pricePerDay) {
    double total = pricePerDay * days;

    if (driverCategory == '18-24') {
      total = total * 1.25; // +25%
    } else if (driverCategory == '65+') {
      total = total * 1.15; // +15%
    }

    return total;
  }

  // void goToBooking(Map<String, dynamic> car) {
  //   Get.toNamed('/user/booking', arguments: {
  //     'car': car,
  //     'pickupBranch': pickupBranch,
  //     'returnBranch': returnBranch,
  //     'pickupDate': pickupDate.toIso8601String(),
  //     'returnDate': returnDate.toIso8601String(),
  //     'pickupTime': pickupTime,
  //     'returnTime': returnTime,
  //     'days': days,
  //     'driverAge': driverAge,
  //     'driverCategory': driverCategory,
  //   });
  // }

  void goToCarDetails(Map<String, dynamic> car) {
    Get.toNamed(AppRoutes.carDetails, arguments: {
      'car': car,
      'pickupBranch': pickupBranch.toJson(),
      'returnBranch': returnBranch.toJson(),
      'pickupDate': pickupDate.toIso8601String(),
      'returnDate': returnDate.toIso8601String(),
      'pickupTime': pickupTime,
      'returnTime': returnTime,
      'days': days,
      'driverAge': driverAge,
      'driverCategory': driverCategory,
    });
  }

}