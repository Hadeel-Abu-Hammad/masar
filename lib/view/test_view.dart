import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:masar/controller/test_controller.dart';
import 'package:masar/core/class/handling_data.dart';
import 'package:masar/core/constants/app_colors.dart';

class TestView extends StatelessWidget {
  const TestView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(TestController());
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
          animateColor: false,
          centerTitle: true,
          // foregroundColor: Colors.white,
          backgroundColor: Colors.white,
          title: Text("Test View")
      ),
      body: GetBuilder<TestController>(
        builder: (controller) {
          return HandlingData(
            statusRequest: controller.statusRequest,
            widget: ListView.builder(
              itemCount: controller.data.length,
              itemBuilder: (context, i) {
                return Text("${controller.data[i]}");
              },
            ),
          );
        },
      ), // GetBuilder
    ); // Scaffold
  }
}

