import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:masar/controller/home/offers_controller.dart';
import 'package:masar/core/class/handling_data.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/view/widget/auth/custom_text_field.dart';
import 'package:masar/view/widget/home/custom_card_offers.dart';

class Offers extends StatelessWidget {
  const Offers({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OffersControllerImp());
    if (controller.offers.isEmpty) {
      return const Center(child: Text('No offers available'));
    }
    return Obx(
      () => HandlingRequest(
        statusRequest: controller.statusRequest.value,
        widget: RefreshIndicator(
          backgroundColor: AppColors.white,
          color: AppColors.black,
          onRefresh: controller.refresh,
          child: Form(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.wp),
                  child: ListView.builder(
                    itemCount: controller.offers.length,
                    itemBuilder: (context, index) {
                      final offer = controller.offers[index];
                      return CustomCardOffers(
                        carImage: offer['carImage'] ?? "",
                        title: offer['title'] ?? "",
                        subtitle: offer['subtitle'] ?? "",
                        offerNumber: offer['offerNumber'] ?? 0,
                        // offerEndDate: offer['offerEndDate'],
                        onPressed: () {},
                      );
                    },
                  ),
                ),
              ),
        ),
      ),
    );
  }
}
