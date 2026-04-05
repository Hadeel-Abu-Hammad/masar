import 'package:masar/controller/home/car_results_controller.dart';
import 'package:masar/view/screen/home/book/show_filter_dialog.dart';
import 'package:masar/view/screen/home/book/build_search_info.dart';
import 'package:masar/view/screen/home/book/car_card.dart';
import 'package:masar/bindings/car_results_binding.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/class/handling_data.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CarResultsView extends StatelessWidget {
  const CarResultsView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<CarResultsController>()) {
      CarResultsBinding().dependencies();
    }

    final controller = Get.find<CarResultsController>();

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Available Cars'),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              icon: const Icon(Icons.filter_list),
              onPressed: () => ShowFilterDialog(controller: controller),
            ),
          ),
        ],
      ),
      body: GetBuilder<CarResultsController>(
        builder: (controller) => HandlingRequest(
          statusRequest: controller.statusRequest,
          widget: Column(
            children: [
              BuildSearchInfo(controller: controller),

              const SizedBox(height: 3),

              Obx(
                () => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Text(
                        '${controller.filteredCars.length} cars found',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      if (controller.filteredCars.length !=
                          controller.cars.length)
                        TextButton(
                          onPressed: controller.resetFilters,
                          child: Text(
                            'Clear filters',
                            style: Theme.of(context).textTheme.bodySmall!
                                .copyWith(color: AppColors.orange),
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 15.hp),

              Expanded(
                child: Obx(() {
                  if (controller.filteredCars.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.directions_car_filled_outlined,
                            size: 64,
                            color: Colors.grey.shade400,
                          ),
                          SizedBox(height: 16.hp),
                          Text(
                            'No cars available',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade600,
                            ),
                          ),
                          SizedBox(height: 8.hp),
                          Text(
                            'Try adjusting your filters',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    itemCount: controller.filteredCars.length,
                    itemBuilder: (context, index) {
                      final car = controller.filteredCars[index];
                      final totalPrice = controller.calculateTotalPrice(
                        car['discountedPrice'] ?? car['pricePerDay'],
                      );

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: CarCard(
                          car: car,
                          days: controller.days,
                          totalPrice: totalPrice,
                          pickupBranch: controller.pickupBranch,
                          returnBranch: controller.returnBranch,
                          pickupDate: controller.pickupDate,
                          returnDate: controller.returnDate,
                          pickupTime: controller.pickupTime,
                          returnTime: controller.returnTime,
                          driverAge: controller.driverAge,
                          driverCategory: controller.driverCategory,
                          onTap: () => controller.goToCarDetails(car),
                        ),
                      );
                    },
                  );
                }),
              ),

              SizedBox(height: 50.hp),
            ],
          ),
        ),
      ),
    );
  }
}
