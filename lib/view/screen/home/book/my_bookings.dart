import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/core/class/handling_data.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/controller/home/my_bookings_controller.dart';
import 'package:masar/view/screen/home/book/build_booking_card.dart';

class MyBookings extends StatelessWidget {
  const MyBookings({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MyBookingsController());

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('My Bookings'),
        centerTitle: true,
        elevation: 0,
        animateColor: false,
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() =>
        HandlingRequest(statusRequest: controller.statusRequest.value,
            widget: RefreshIndicator(
                backgroundColor: AppColors.white,
                color: AppColors.black,
              onRefresh: controller.refresh,
              child:
          (controller.bookings.isEmpty) ?
             Center(
             child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.book_online_outlined, size: 80.wp, color: Colors.grey.shade400),
              SizedBox(height: 16.hp),
              Text(
                'No bookings yet',
                style: TextStyle(color: Colors.grey.shade600),
              ),
              SizedBox(height: 8.hp),
            ],
          ),
        ):


       ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.bookings.length,
        itemBuilder: (context, index) {
          final booking = controller.bookings[index];
          return Column(
            children: [
              BuildBookingCard(controller: controller,booking: booking),
              // booking == controller.bookings.length - 1 ?
              //   SizedBox(height: 50)
              //     : SizedBox.shrink()
            ],
          );
        },
      ))
      ),
    ));
  }
}

// ElevatedButton(
// onPressed: () async {
// final pending = await NotificationService.instance.notifications
//     .pendingNotificationRequests();
// print(" Pending notifications: ${pending.length}");
// for (var req in pending) {
// print("ID: ${req.id}, Title: ${req.title},");
// }
// },
// child: Text('Show Pending Notifications'),
// )