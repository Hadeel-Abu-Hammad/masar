import 'package:flutter/material.dart';
import 'package:masar/controller/home/car_details_controller.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';

class BuildDescription extends StatelessWidget {

  final CarDetailsController controller;

  const BuildDescription({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.wp),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (controller.car['rating'] > 0)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.wp, vertical: 4.hp),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.star, size: 16.wp, color: Colors.amber),
                  SizedBox(width: 4.wp),
                  Text(
                    controller.car['rating'].toString(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    ' (${controller.car['totalReviews']})',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
          SizedBox(height: 15.hp,),
          Text(
            controller.car['description'] ??
                'Experience the perfect blend of comfort and performance with this premium vehicle.',
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.gray),
          ),
        ],
      ),
    );
  }
}
