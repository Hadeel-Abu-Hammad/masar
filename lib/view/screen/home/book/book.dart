import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:masar/bindings/book_binding.dart';
import 'package:masar/controller/home/book_controller.dart';
import 'package:masar/controller/home/home_controller.dart';
import 'package:masar/core/class/handling_data.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/view/screen/home/book/build_location_card.dart';

class Book extends StatelessWidget {
  const Book({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<BookControllerImp>()) {
      BookBinding().dependencies();
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Find Your Car'),
        elevation: 0,
        toolbarHeight: 70.hp,
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: GetBuilder<BookControllerImp>(
        builder: (controller) => HandlingRequest(
          statusRequest: controller.statusRequest,
          widget: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [

                LocationCard(),

                SizedBox(height: 35.hp),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
