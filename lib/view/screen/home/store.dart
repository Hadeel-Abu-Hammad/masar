import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/core/class/handling_data.dart';
import 'package:masar/controller/home/store_controller.dart';
import 'package:masar/view/widget/home/custom_card_home.dart';
import 'package:masar/view/widget/auth/custom_text_field.dart';
import 'package:masar/view/widget/home/custom_listtile_home.dart';
import 'package:masar/view/widget/home/custom_small_card_home.dart';

class Store extends StatelessWidget {
  const Store({super.key});

  @override
  Widget build(BuildContext context) {
    StoreControllerImp controller = Get.put(StoreControllerImp());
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
              child: ListView(
                physics: const ClampingScrollPhysics(),
                children: [
                  CustomTextField(
                    textFormControl: controller.searchController,
                    valid: (val) {},
                    label: null,
                    hint: "What would you like to drive?",
                    icon: (Icons.search),
                    obscure: false,
                    isNumber: false,
                  ),
                  SizedBox(height: 10.hp),
                  CustomListtileHome(
                    title: "Top trends",
                    subtitle: "Planning Your Break?",
                    trailing: "View All",
                  ),
                  SizedBox(
                    width: 280.wp,
                    height: 280.hp,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      physics: const ClampingScrollPhysics(),
                      itemCount: controller.topRatedCars.length,
                      itemBuilder: (context, index) {
                        final car = controller.topRatedCars[index];
                        return CustomCardHome(
                          onTap: (){
                            Get.toNamed(AppRoutes.carDetails, arguments: car);
                          },
                          carImage: car['image'] ?? '',
                          carName: '${car['brand'] ?? ''} ${car['name'] ?? ''}',
                          carRate: (car['rating'] ?? 0).toString(),
                          carPrice: (car['pricePerDay'] ?? 0).toString(),
                          carLocation: car['location'] ?? '',
                          companyLogo: car['vendorLogo'] ?? '',
                          isSave: car['isSave'] ?? false,
                          onSwitchSave: () => controller.switchSave(car['id']),
                        );
                      },
                    ),
                  ),
                  CustomListtileHome(
                    title: "Popular vehicles",
                    subtitle: "The perfect car for your trip!",
                    trailing: "View All",
                  ),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.85,
                        ),
                    itemCount: controller.mostUsedCars.length,
                    itemBuilder: (context, index) {
                      final car = controller.mostUsedCars[index];
                      return CustomSmallCardHome(
                        onTap: (){
                          Get.toNamed(AppRoutes.carDetails, arguments: car);
                        },
                        carImage: car['image'] ?? "",
                        carName: "${car['brand'] ?? ""} ${car['name'] ?? ""}",
                        carPrice: (car['pricePerDay'] ?? 0).toString(),
                        carUseCount:
                            "+${(car['totalBookings'] ?? 0).toString()}",
                        isSave: car['isSave'] ?? false,
                        onSwitchSave: () => controller.switchSave(car['id']),
                      );
                    },
                  ),
                  SizedBox(height: 50.hp),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
