import 'package:flutter/material.dart';
import 'package:masar/controller/home/car_details_controller.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/view/screen/home/book/car_details/build_info_subsection.dart';

class BuildImportantInfoSection extends StatelessWidget {

  final CarDetailsController controller;

  const BuildImportantInfoSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
              Icon(Icons.info_outline, size: 20.wp, color: AppColors.orange),
              SizedBox(width: 8.wp),
              Text(
                'Important info',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.hp),

          BuildInfoSubsection(
            title: "Driver's age requirements",
            icon: Icons.person_outline,
            content: [
              'Minimum age: ${controller.car['minimumAge'] ?? 21} years',
              'Young driver fee: ${controller.driverAge < 25 ? '+25%' : 'Not applicable'}',
              'Senior driver fee: ${controller.driverAge >= 65 ? '+15%' : 'Not applicable'}',
            ],
          ),

          Divider(height: 24.hp),

          BuildInfoSubsection(
            title: 'Required documents for pick up',
            icon: Icons.assignment_outlined,
            content: [
              'Valid driving license (${controller.car['licenseRequirement'] ?? '1+ years'} experience)',
              'Passport or national ID',
              'Credit card in driver\'s name for deposit',
              'Booking voucher (digital or printed)',
            ],
          ),

          Divider(height: 24.hp),

          BuildInfoSubsection(
            title: 'Tips for drivers',
            icon: Icons.lightbulb_outline,
            content: [
              'Self-driving precautions: Follow local traffic rules',
              'Pick-up/return times: Late returns may incur additional fees',
              'Additional drivers: ${controller.car['additionalDriverFee'] ?? 'May be available for extra fee'}',
              'Fuel policy: ${controller.car['fuelPolicy'] ?? 'Full to Full'}',
              'Car pick-up procedure: Inspect car before driving',
            ],
          ),
        ],
      ),
    );
  }
}
