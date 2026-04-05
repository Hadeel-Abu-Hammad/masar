import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/controller/home/car_details_controller.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/core/function/date_time.dart';
import 'package:masar/view/screen/home/book/car_details/build_cancellation_item.dart';
import 'package:masar/view/screen/home/book/car_details/build_policy_item.dart';

class BuildPoliciesSection extends StatelessWidget {

  final CarDetailsController controller;

  const BuildPoliciesSection({super.key, required this.controller});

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
              Icon(Icons.description, size: 20.wp, color: AppColors.orange),
              SizedBox(width: 8.wp),
              Text(
                'Policies',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.hp),

          BuildPolicyItem(
            title: 'Confirmation Policy',
            description: 'Instant confirmation',
            icon: Icons.check_circle_outline,
            iconColor: Colors.green,
          ),

          Divider(height: 24.hp),

          Text(
            'Cancellation Policy',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 12.hp),

          BuildCancellationItem(
            title: 'Free cancellation',
            description: 'Before ${formatCancellationDate(controller.pickupDate)} (Local time)',
            isFree: true,
          ),

          BuildCancellationItem(
            title: 'Charge US\$ ${(controller.car['pricePerDay'] ?? 0).toStringAsFixed(0)}',
            description: '${formatCancellationDate(controller.pickupDate)} - ${formatCancellationDate(controller.pickupDate.subtract(const Duration(days: 2)))} (Local time)',
            isFree: false,
          ),

          BuildCancellationItem(
            title: 'No refund',
            description: 'After ${formatCancellationDate(controller.pickupDate)} (Local time)',
            isFree: false,
            isNoRefund: true,
          ),
        ],
      ),
    );
  }
}
