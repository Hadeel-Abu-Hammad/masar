import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:masar/controller/home/car_results_controller.dart';
import 'package:masar/core/class/handling_data.dart';
import 'package:masar/core/constants/app_size.dart';

class CarResults extends StatelessWidget {
  const CarResults({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments = Get.arguments as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Cars'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: GetBuilder<CarResultsController>(
          builder: (controller) => HandlingRequest(
              statusRequest: controller.statusRequest,
              widget: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            _buildSearchInfo(arguments),

            SizedBox(height: 24.hp),

            Center(
              child: Column(
                children: [
                  Icon(
                    Icons.directions_car,
                    size: 64.wp,
                    color: Colors.grey.shade400,
                  ),
                  SizedBox(height: 16.hp),
                  Text(
                    'Car list will appear here',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ))),
    );
  }



  Widget _buildSearchInfo(Map<String, dynamic> params) {
    final pickupBranch = params['pickupBranch'] as Map<String, dynamic>;
    final returnBranch = params['returnBranch'] as Map<String, dynamic>;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.location_on, size: 16.wp, color: Colors.orange),
              SizedBox(width: 8.wp),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pick-up',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    Text(
                      '${pickupBranch['name']}, ${pickupBranch['city']}',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    Text(
                      '${params['pickupDate']} at ${params['pickupTime']}',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.hp),
          Row(
            children: [
              Icon(Icons.location_on, size: 16.wp, color: Colors.green),
              SizedBox(width: 8.wp),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Return',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    Text(
                      '${returnBranch['name']}, ${returnBranch['city']}',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    Text(
                      '${params['returnDate']} at ${params['returnTime']}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.hp),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.calendar_today, size: 12, color: Colors.orange),
                SizedBox(width: 4.wp),
                Text(
                  '${params['days']} days',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.orange.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}