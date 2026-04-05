import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:masar/view/widget/home/custom_small_card_home.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:masar/controller/home/saves_controller.dart';
import 'package:masar/controller/home/store_controller.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/core/class/handling_data.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:flutter/material.dart';

class Saves extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SavesControllerImp savesController = Get.put(SavesControllerImp());
    StoreControllerImp storeController = Get.find<StoreControllerImp>();
    return HandlingRequest(
      statusRequest: savesController.statusRequest.value,
      widget: Obx(() {
        if (savesController.saveIds.isEmpty) {
          return Center(child: Text('Nothing saved yet'));
        }
        final savesCars = storeController.allCars
            .where((car) => savesController.saveIds.contains(car['id']))
            .toList();
        return GridView.builder(
          padding: EdgeInsets.symmetric(horizontal: 16.wp, vertical: 20.hp),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.85,
          ),
          itemCount: savesCars.length,
          itemBuilder: (context, index) {
            final car = savesCars[index];
            return CustomSmallCardHome(
              carImage: car['image'] ?? '',
              carName: '${car['brand'] ?? ''} ${car['name'] ?? ''}',
              carPrice: (car['pricePerDay'] ?? 0).toString(),
              carUseCount: "+${car['totalBookings'] ?? 0}",
              isSave: true,
              onSwitchSave: () => storeController.switchSave(car['id']),
              onTap: () => Get.toNamed(AppRoutes.carDetails, arguments: car),
            );
          },
        );
      }),
    );
  }
}
