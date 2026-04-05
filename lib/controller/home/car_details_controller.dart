import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:masar/core/services/services.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/constants/app_routes.dart';

class CarDetailsController extends GetxController {



  late Map<String, dynamic> car;
  late Map<String, dynamic> pickupBranch;
  late Map<String, dynamic> returnBranch;
  late DateTime pickupDate;
  late DateTime returnDate;
  late String pickupTime;
  late String returnTime;
  late int days;
  late int driverAge;
  late String driverCategory;
  var planToCrossBorders = false.obs;
  var isLoggedIn = false.obs;
  var isLoading = false.obs;
  var totalPrice = 0.0.obs;
  var basePrice = 0.0.obs;
  var youngDriverFee = 0.0.obs;
  var seniorDriverFee = 0.0.obs;
  var discountAmount = 0.0.obs;
  StatusRequest statusRequest = StatusRequest.none;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final MyServices myServices = Get.find();



  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>;
    if (args.containsKey('pickupBranch') && args['pickupBranch'] != null) {
      car = args['car'] as Map<String, dynamic>;
      pickupBranch = args['pickupBranch'] as Map<String, dynamic>;
      returnBranch = args['returnBranch'] as Map<String, dynamic>;
      pickupDate = DateTime.parse(args['pickupDate'] as String);
      returnDate = DateTime.parse(args['returnDate'] as String);
      pickupTime = args['pickupTime'] as String;
      returnTime = args['returnTime'] as String;
      days = args['days'] as int;
      driverAge = args['driverAge'] as int;
      driverCategory = args['driverCategory'] as String;
      totalPrice.value = (args['totalPrice'] as num?)?.toDouble() ?? 0.0;
      basePrice.value = (args['basePrice'] as num?)?.toDouble() ?? 0.0;
      youngDriverFee.value = (args['youngDriverFee'] as num?)?.toDouble() ?? 0.0;
      seniorDriverFee.value = (args['seniorDriverFee'] as num?)?.toDouble() ?? 0.0;
      planToCrossBorders.value = args['planToCrossBorders'] as bool? ?? false;
    }
    else {
      car = args as Map<String, dynamic>;
      final pickupLocations = car['pickupLocations'];
      Map<String, dynamic> defaultLocation = {
        'name': 'Main Branch',
        'city': 'Amman',
        'vendorId': car['vendorId'] ?? '',
        'vendorName': car['vendorName'] ?? '',
      };
      if (pickupLocations != null && pickupLocations is List && pickupLocations.isNotEmpty) {
        final first = pickupLocations[0];
        if (first is Map<String, dynamic>) {
          defaultLocation = {
            'name': first['name'] ?? 'Main Branch',
            'city': first['city'] ?? 'Amman',
            'vendorId': car['vendorId'] ?? '',
            'vendorName': car['vendorName'] ?? '',
          };
        } else if (first is String) {
          defaultLocation['name'] = first;
        }
      }
      pickupBranch = defaultLocation;
      returnBranch = Map.from(defaultLocation);
      pickupDate = DateTime.now();
      returnDate = DateTime.now().add(const Duration(days: 3));
      pickupTime = '10:00';
      returnTime = '10:00';
      days = 3;
      driverAge = 30;
      driverCategory = '25-64';
      final dailyPrice = (car['pricePerDay'] as num?)?.toDouble() ?? 0.0;
      basePrice.value = dailyPrice * days;
      youngDriverFee.value = 0.0;
      seniorDriverFee.value = 0.0;
      totalPrice.value = basePrice.value;
      planToCrossBorders.value = false;
    }
    calculatePrices();
    checkLoginStatus();
  }


  void checkLoginStatus() {
    isLoggedIn.value = _auth.currentUser != null;
  }


  void calculatePrices() {
    final dailyPrice = (car['discountedPrice'] ?? car['pricePerDay']).toDouble();
    basePrice.value = dailyPrice * days;
    if (car['discountPercentage'] > 0) {
      discountAmount.value = (car['pricePerDay'] - dailyPrice) * days;
    }
    if (driverCategory == '18-24') {
      youngDriverFee.value = basePrice.value * 0.25;
    }
    if (driverCategory == '65+') {
      seniorDriverFee.value = basePrice.value * 0.15;
    }
    totalPrice.value = basePrice.value + youngDriverFee.value + seniorDriverFee.value;
  }


  void updateTotalPriceWithExtras(double extrasPrice) {
    totalPrice.value = basePrice.value + youngDriverFee.value + seniorDriverFee.value + extrasPrice;
  }


  void goToBooking()async {
    try{
      statusRequest = StatusRequest.loading;
      update();
      final userId = myServices.sharPref.getString("user_id");
      if (userId == null || userId.isEmpty) {
        statusRequest = StatusRequest.none;
        update();
        Get.toNamed(
          AppRoutes.login,
          arguments: {
            'redirect': AppRoutes.ConfirmBook,
            'bookingData': {
              'car': car,
              'pickupBranch': pickupBranch,
              'returnBranch': returnBranch,
              'pickupDate': pickupDate.toIso8601String(),
              'returnDate': returnDate.toIso8601String(),
              'pickupTime': pickupTime,
              'returnTime': returnTime,
              'days': days,
              'driverAge': driverAge,
              'driverCategory': driverCategory,
              'totalPrice': totalPrice.value,
              'basePrice': basePrice.value,
              'youngDriverFee': youngDriverFee.value,
              'seniorDriverFee': seniorDriverFee.value,
              'planToCrossBorders': planToCrossBorders.value,
            },
          },
        );
        return;
      }
      statusRequest = StatusRequest.none;
      update();
      Get.toNamed(AppRoutes.ConfirmBook, arguments: {
        'car': car,
        'pickupBranch': pickupBranch,
        'returnBranch': returnBranch,
        'pickupDate': pickupDate.toIso8601String(),
        'returnDate': returnDate.toIso8601String(),
        'pickupTime': pickupTime,
        'returnTime': returnTime,
        'days': days,
        'driverAge': driverAge,
        'driverCategory': driverCategory,
        'totalPrice': totalPrice.value,
        'basePrice': basePrice.value,
        'youngDriverFee': youngDriverFee.value,
        'seniorDriverFee': seniorDriverFee.value,
        'planToCrossBorders': planToCrossBorders.value,
      });
    }catch(e) {
      print(e);
      statusRequest = StatusRequest.none;
      update();
    }
  }


}