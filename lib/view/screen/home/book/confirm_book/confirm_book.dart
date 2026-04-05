import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/class/handling_data.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/controller/home/confirm_book_controller.dart';
import 'package:masar/view/widget/auth/custom_material_button_auth.dart';
import 'package:masar/view/screen/home/book/confirm_book/car_info_card.dart';
import 'package:masar/view/screen/home/book/confirm_book/contact_info_card.dart';
import 'package:masar/view/screen/home/book/confirm_book/driver_info_card.dart';
import 'package:masar/view/screen/home/book/confirm_book/flight_number_card.dart';
import 'package:masar/view/screen/home/book/confirm_book/payment_details_card.dart';
import 'package:masar/view/screen/home/book/confirm_book/terms_and_conditions.dart';

class ConfirmBook extends StatelessWidget {
  const ConfirmBook({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Checkout'),
        elevation: 0,
        toolbarHeight: 60.hp,
        centerTitle: true,
        surfaceTintColor: AppColors.white,
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.black,
      ),
      body: GetBuilder<ConfirmBookControllerImp>(
        builder: (controller) => HandlingRequest(
          statusRequest: controller.statusRequest,
          widget: SingleChildScrollView(
            padding: const EdgeInsets.all(11),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CarInfoCard(controller: controller),

                SizedBox(height: 24.hp),

                DriverInfoCard(controller: controller),

                SizedBox(height: 24.hp),

                ContactInfoCard(controller: controller),

                SizedBox(height: 24.hp),

                FlightNumberCard(controller: controller),

                SizedBox(height: 24.hp),

                PaymentDetailsCard(controller: controller),

                SizedBox(height: 24.hp),

                TermsAndConditions(controller: controller),

                SizedBox(height: 24.hp),

                CustomMaterialButtonAuth(
                  color: AppColors.black,
                  label: "Continue",
                  onPressed: () {
                    controller.confirmBooking();
                  },
                ),

                SizedBox(height: 50.hp),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
