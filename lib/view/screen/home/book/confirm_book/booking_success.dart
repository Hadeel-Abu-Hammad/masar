import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/class/handling_data.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_image_assets.dart';
import 'package:masar/controller/home/booking-success_controller.dart';

class BookingSuccess extends StatelessWidget {
  const BookingSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    BookingSuccessControllerImp controller =
        Get.find<BookingSuccessControllerImp>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Booking Confirmed'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.home_outlined),
          onPressed: () => controller.goToHome(),
        ),
      ),
      body: GetBuilder<BookingSuccessControllerImp>(
        builder: (controller) => HandlingRequest(
          statusRequest: controller.statusRequest,
          widget: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Lottie.asset(
                  AppImageAssets.success,
                  fit: BoxFit.cover,
                  height: 80.wp,
                  width: 80.wp,
                  repeat: false,
                ),
                SizedBox(height: 16.hp),
                Text(
                  'Payment ${controller.paymentOption == 'Pay at pick-up' ? 'Successful' : 'Pending'}!',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                SizedBox(height: 8.hp),
                Text(
                  'Thank you ${controller.title} ${controller.firstName} for choosing Masar! \nYour booking has been confirmed. We\'ve sent your booking summary and voucher to ${controller.email}.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey.shade600),
                ),
                SizedBox(height: 24.hp),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.gray.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Order number:'),
                          Text(
                            controller.bookingId,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.hp),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total amount:'),
                          Text(
                            '\$${controller.totalPrice.toStringAsFixed(2)}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      if (controller.paymentOption == 'Pay at pick-up')
                        Container(
                          margin: EdgeInsets.only(top: 15),
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.amber.shade50,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: Colors.amber.shade700),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                size: 16.wp,
                                color: Colors.amber.shade700,
                              ),
                              SizedBox(width: 8.wp),
                              Expanded(
                                child: Text(
                                  'You can pay when you pick-up the car.',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: Colors.amber.shade700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                SizedBox(height: 24.hp),
                SizedBox(
                  width: double.infinity,
                  height: 50.hp,
                  child: ElevatedButton(
                    onPressed: () {
                      controller.goToMyBooking();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.white,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: AppColors.black),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'See Bookings',
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: AppColors.black,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
