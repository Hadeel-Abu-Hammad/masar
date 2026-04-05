import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:masar/core/services/services.dart';
import 'package:masar/data/model/branch_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/core/services/notification_service.dart';

abstract class ConfirmBookController extends GetxController{

  Future<void> confirmBooking() async{}

}

class ConfirmBookControllerImp extends ConfirmBookController {



  late int days;
  late int driverAge;
  var isLoading = false.obs;
  late DateTime pickupDate;
  late DateTime returnDate;
  late String pickupTime;
  late String returnTime;
  late double totalPrice;
  late double basePrice;
  late String driverCategory;
  late double youngDriverFee;
  late double seniorDriverFee;
  late bool planToCrossBorders;
  late Map<String, dynamic> car;
  late BranchModel pickupBranch;
  late BranchModel returnBranch;
  final selectedExtras = <String>[].obs;
  final MyServices myServices = Get.find();
  final selectedPaymentOption = 'Pay now'.obs;
  final selectedFuelOption = 'Full to Full'.obs;
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  StatusRequest statusRequest = StatusRequest.none;
  final fullNameController = TextEditingController();
  final specialRequestsController = TextEditingController();
  final driverLicenseController = TextEditingController();
  final flightNumberController = TextEditingController();
  final titleController = TextEditingController(text: 'Mr');
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  GlobalKey<FormState> validFieldsKey1 = GlobalKey<FormState>();
  GlobalKey<FormState> validFieldsKey2 = GlobalKey<FormState>();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final countryCodeController = TextEditingController(text: '+966');
  final fuelOptions = ['Full to Full', 'Pre-purchase'];
  final paymentOptions = ['Pay now', 'Pay at pick-up'];
  final availableExtras = <Map<String, dynamic>>[
    {'name': 'GPS Navigation', 'price': 5.0},
    {'name': 'Child Seat', 'price': 3.0},
    {'name': 'Additional Driver', 'price': 10.0},
  ];

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>;
    car = args['car'];
    pickupBranch = BranchModel.fromJson(args['pickupBranch']);
    returnBranch = BranchModel.fromJson(args['returnBranch']);
    pickupDate = DateTime.parse(args['pickupDate']);
    returnDate = DateTime.parse(args['returnDate']);
    pickupTime = args['pickupTime'];
    returnTime = args['returnTime'];
    days = args['days'];
    driverAge = args['driverAge'];
    driverCategory = args['driverCategory'];
    totalPrice = args['totalPrice'];
    basePrice = args['basePrice'];
    youngDriverFee = args['youngDriverFee'];
    seniorDriverFee = args['seniorDriverFee'];
    planToCrossBorders = args['planToCrossBorders'] ?? false;
    final user = _auth.currentUser;
    if (user != null) {
      emailController.text = user.email ?? '';
    }
  }


  double getTotalWithExtras() {
    double extrasPrice = 0;
    for (var extra in selectedExtras) {
      final item = availableExtras.firstWhere((e) => e['name'] == extra);
      final price = (item['price'] as num).toDouble();
      extrasPrice += price * days;
    }
    return totalPrice + extrasPrice;
  }


  void toggleExtra(String extra) {
    if (selectedExtras.contains(extra)) {
      selectedExtras.remove(extra);
    } else {
      selectedExtras.add(extra);
    }
  }


  Future<void> confirmBooking() async {
    final userId = myServices.sharPref.getString("user_id");
    if (validFieldsKey1.currentState!.validate() &&
        validFieldsKey2.currentState!.validate()) {
      try {
        // statusRequest = StatusRequest.loading;
        // update();
        // statusRequest = StatusRequest.none;
        // update();
        final hasDiscount = (car['discountPercentage'] ?? 0) > 0;
        final paymentOption = hasDiscount ? 'Pay now' : 'Pay at pick-up';
        final bookingId = DateTime.now().millisecondsSinceEpoch.toString();
        final bookingData = {
          'bookingId': bookingId,
          'userId': userId,
          'userName': firstNameController.text.trim(),
          'userPhone': phoneController.text.trim(),
          'userEmail': emailController.text.trim(),
          'carId': car['id'],
          'carName': '${car['brand']} ${car['name']}',
          'carImage': car['image'],
          'vendorId': pickupBranch.vendorId,
          'vendorName': pickupBranch.vendorName,
          'pickupBranch': pickupBranch.name,
          'pickupCity': pickupBranch.city,
          'returnBranch': returnBranch.name,
          'returnCity': returnBranch.city,
          'pickupDate': Timestamp.fromDate(pickupDate),
          'returnDate': Timestamp.fromDate(returnDate),
          'pickupTime': pickupTime,
          'returnTime': returnTime,
          'days': days,
          'driverAge': driverAge,
          'driverCategory': driverCategory,
          'planToCrossBorders': planToCrossBorders,
          'fuelOption': selectedFuelOption.value,
          'paymentOption': paymentOption,
          'extras': selectedExtras,
          'driverLicense': driverLicenseController.text.trim(),
          'flightNumber': flightNumberController.text.trim(),
          'basePrice': basePrice,
          'youngDriverFee': youngDriverFee,
          'seniorDriverFee': seniorDriverFee,
          'extrasPrice': getTotalWithExtras() - totalPrice,
          'totalPrice': getTotalWithExtras(),
          'status': 'pending',
          'paymentStatus': paymentOption == 'Pay now'
              ? 'pending'
              : 'pending_at_pickup',
          'createdAt': FieldValue.serverTimestamp(),
        };

        if (paymentOption == 'Pay at pick-up') {
          await _firestore
              .collection('users')
              .doc(userId)
              .collection('bookings')
              .doc(bookingId)
              .set(bookingData);

          await _firestore
              .collection('vendors')
              .doc(pickupBranch.vendorId)
              .collection('bookings')
              .doc(bookingId)
              .set(bookingData);

          await _firestore
              .collection('vendors')
              .doc(pickupBranch.vendorId)
              .collection('cars')
              .doc(car['id'])
              .update({
            'totalBookings': FieldValue.increment(1),
          });

          final reminderDate = DateTime(pickupDate.year, pickupDate.month, pickupDate.day - 1, 21, 24);
          if (reminderDate.isAfter(DateTime.now())) {
            NotificationService.instance.scheduleReminder(
              id: bookingId.hashCode,
              title: 'Upcoming Pick-up Reminder',
              body: 'Your car at ${pickupBranch.name} will be ready tomorrow at $pickupTime.',
              scheduledDate: reminderDate,
            );
            print("================================================================================");
          } else {
            print("================================================================================");
          }
          statusRequest = StatusRequest.none;
          update();
          // Get.snackbar('Success', 'Booking confirmed!');
          Get.offAllNamed(
            AppRoutes.BookingSuccess,
            arguments: {
              'bookingId': bookingId,
              'title': titleController.text,
              'firstName': firstNameController.text,
              'email': emailController.text,
              'totalPrice': getTotalWithExtras(),
              'paymentOption': 'Pay at pick-up',
            },
          );
        } else {
          statusRequest = StatusRequest.none;
          update();
          Get.toNamed(
            AppRoutes.Payment,
            arguments: {
              'bookingData': bookingData,
              'totalPrice': getTotalWithExtras(),
            },
          );
        }
      } catch (e) {
        statusRequest = StatusRequest.none;
        update();
        Get.snackbar('Error', e.toString());
      } finally {
        statusRequest = StatusRequest.none;
        update();      }
    }
  }


}
