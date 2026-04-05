import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/core/function/date_time.dart';
import 'package:masar/controller/home/car_details_controller.dart';
import 'package:masar/view/screen/home/book/car_details/build_location_row.dart';

class BuildPickupReturnInfo extends StatelessWidget {

  final CarDetailsController controller;

  const BuildPickupReturnInfo({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.location_on, size: 18.sp, color: AppColors.orange),
              SizedBox(width: 8.wp),
              Text(
                'Pick-up & Drop-off',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.hp),
          BuildLocationRow(
            icon: Icons.flag,
            title: 'Pick-up',
            location: '${controller.pickupBranch['name']}, ${controller.pickupBranch['city']}',
            date: formatDateTime(controller.pickupDate, controller.pickupTime),
          ),
          SizedBox(height: 12.hp),
          BuildLocationRow(
            icon: Icons.flag_outlined,
            title: 'Return',
            location: '${controller.returnBranch['name']}, ${controller.returnBranch['city']}',
            date: formatDateTime(controller.returnDate, controller.returnTime),
          ),
        ],
      ),
    );
  }
}
