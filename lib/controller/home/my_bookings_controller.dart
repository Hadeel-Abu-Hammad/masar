import 'package:get/get.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/core/services/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';


class MyBookingsController extends GetxController {

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  var bookings = <Map<String, dynamic>>[].obs;
  final MyServices myServices = Get.find();
  Rx<StatusRequest> statusRequest = StatusRequest.none.obs;
  var isLoading = true.obs;

  final FlutterLocalNotificationsPlugin localNotifications = FlutterLocalNotificationsPlugin();

  @override
  void onInit() {
    super.onInit();
    // initNotifications();
    fetchBookings();
  }

  Future<void> initNotifications() async {
    const AndroidInitializationSettings android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings ios = DarwinInitializationSettings();
    const settings = InitializationSettings(android: android, iOS: ios);
    await localNotifications.initialize(settings: settings);
  }

  Future<void> fetchBookings() async {
    isLoading.value = true;
    statusRequest.value = StatusRequest.loading;
    final userId = myServices.sharPref.getString("user_id");
    if (userId == null) return;

    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('bookings')
          .orderBy('createdAt', descending: true)
          .get();

      bookings.value = snapshot.docs.map((doc) {
        final data = doc.data();
        return {
          'id': doc.id,
          ...data,
          'pickupDate': (data['pickupDate'] as Timestamp).toDate(),
          'returnDate': (data['returnDate'] as Timestamp).toDate(),
        };
      }).toList();
      statusRequest.value = StatusRequest.none;
      // bookings.value.forEach(scheduleReminder);
    } catch (e) {
      print("Error fetching bookings: $e");
    } finally {
      isLoading.value = false;
      statusRequest.value = StatusRequest.none;
    }
  }

  Future<void> refresh() async{
    return await fetchBookings();
  }


  // void scheduleReminder(Map<String, dynamic> booking) {
  //   final pickupDate = booking['pickupDate'] as DateTime;
  //   final reminderDate = pickupDate.subtract(const Duration(days: 1));
  //   final scheduledTime = DateTime(reminderDate.year, reminderDate.month, reminderDate.day, 9, 0);
  //   if (scheduledTime.isAfter(DateTime.now()) && booking['status'] != 'cancelled') {
  //     NotificationService().scheduleReminder(
  //       id: booking['id'].hashCode,
  //       title: 'Upcoming Pick-up Reminder',
  //       body: 'Your car at ${booking['pickupBranch']} will be ready tomorrow at ${booking['pickupTime']}.',
  //       scheduledDate: scheduledTime,
  //     );
  //   }
  // }

  bool canRate1(Map<String, dynamic> booking) {
    return booking['status'] == 'completed' && !(booking['rated'] ?? false);
  }


  bool canRate2(Map<String, dynamic> booking) {
    return booking['status'] == 'completed' && !(booking['rated'] == true);
  }


  void rateBooking(Map<String, dynamic> booking) {
    Get.toNamed(AppRoutes.Rating, arguments: {
      'bookingId': booking['id'],
      'carId': booking['carId'],
      'vendorId': booking['vendorId'],
      'carName': booking['carName'],
      'vendorName': booking['vendorName'],
    });
  }


  Future<void> cancelBooking(String bookingId) async {
    final userId = myServices.sharPref.getString("user_id");
    if (userId == null) return;

    await _firestore
        .collection('users')
        .doc(userId)
        .collection('bookings')
        .doc(bookingId)
        .update({'status': 'cancelled'});

    fetchBookings();
    Get.snackbar('Cancelled', 'Your booking has been cancelled');
  }
}