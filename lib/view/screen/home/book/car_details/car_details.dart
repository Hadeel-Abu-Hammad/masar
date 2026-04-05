import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/core/class/handling_data.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/bindings/car_details_binding.dart';
import 'package:masar/controller/home/car_details_controller.dart';
import 'package:masar/view/widget/auth/custom_material_button_auth.dart';
import 'package:masar/view/screen/home/book/car_details/build_image.dart';
import 'package:masar/view/screen/home/book/car_details/build_header.dart';
import 'package:masar/view/screen/home/book/car_details/build_features.dart';
import 'package:masar/view/screen/home/book/car_details/build_description.dart';
import 'package:masar/view/screen/home/book/car_details/build_price_details.dart';
import 'package:masar/view/screen/home/book/car_details/build_specifications.dart';
import 'package:masar/view/screen/home/book/car_details/build_insurance_info.dart';
import 'package:masar/view/screen/home/book/car_details/build_policies_section.dart';
import 'package:masar/view/screen/home/book/car_details/build_traveling_section.dart';
import 'package:masar/view/screen/home/book/car_details/build_pickup_return_info.dart';
import 'package:masar/view/screen/home/book/car_details/build_important_info_section.dart';

class CarDetails extends StatelessWidget {
  const CarDetails({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<CarDetailsController>()) {
      CarDetailsBinding().dependencies();
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: GetBuilder<CarDetailsController>(
        builder: (controller) => HandlingRequest(
          statusRequest: controller.statusRequest,
          widget: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 250.hp,
                pinned: true,
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Get.back(),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: BuildImage(imageUrl: controller.car['image']),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(11),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BuildHeader(controller: controller),

                      SizedBox(height: 16.hp),

                      BuildDescription(controller: controller),

                      SizedBox(height: 24.hp),

                      BuildSpecifications(controller: controller),

                      // const SizedBox(height: 24),
                      BuildFeatures(controller: controller),

                      SizedBox(height: 24.hp),

                      BuildPickupReturnInfo(controller: controller),

                      SizedBox(height: 24.hp),

                      BuildPriceDetails(controller: controller),

                      SizedBox(height: 24.hp),

                      BuildInsuranceInfo(),

                      SizedBox(height: 24.hp),

                      BuildPoliciesSection(controller: controller),

                      SizedBox(height: 16.hp),

                      BuildTravelingSection(controller: controller),

                      SizedBox(height: 16.hp),

                      BuildImportantInfoSection(controller: controller),

                      SizedBox(height: 3.hp),

                      CustomMaterialButtonAuth(
                        color: AppColors.black,
                        label: "Continue",
                        onPressed: controller.goToBooking,
                      ),

                      SizedBox(height: 50.hp),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
