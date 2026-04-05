import 'package:flutter/material.dart';
import 'package:masar/controller/home/car_details_controller.dart';
import 'package:masar/core/constants/app_size.dart';

class BuildHeader extends StatelessWidget {

  final CarDetailsController controller;

  const BuildHeader({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {

    final vendorLogo = controller.car['vendorLogo'] ?? '';
    final vendorName = controller.car['vendorName'] ?? 'Rental Company';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${controller.car['brand']} ${controller.car['name']}',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4.sp),
                Text(
                  '${controller.car['year']} • ${controller.car['model']}',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 40.wp,
            height: 40.hp,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade200),
              image: vendorLogo.isNotEmpty
                  ? DecorationImage(
                image: NetworkImage(vendorLogo),
                fit: BoxFit.cover,
              )
                  : null,
            ),
            child: vendorLogo.isEmpty
                ? CircleAvatar(
              backgroundColor: Colors.grey.shade200,
              child: Text(
                vendorName.isNotEmpty ? vendorName[0].toUpperCase() : 'C',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            )
                : null,
          ),
        ],
      ),
    );
  }
}
