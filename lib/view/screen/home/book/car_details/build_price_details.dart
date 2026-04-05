import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/view/screen/home/book/car_details/build_price_row.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:masar/controller/home/car_details_controller.dart';

class BuildPriceDetails extends StatelessWidget {

  final CarDetailsController controller;

  const BuildPriceDetails({super.key, required this.controller});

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
              Icon(Icons.attach_money, size: 18.wp, color: AppColors.orange),
              SizedBox(width: 8.wp),
              Text(
                'Price Details',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.hp),
          Obx(() => Column(
            children: [
              BuildPriceRow(
                label: 'Price per day × ${controller.days} days',
                amount: '\$${controller.basePrice.value.toStringAsFixed(0)}',
              ),
              if (controller.discountAmount.value > 0)
                BuildPriceRow(
                  label: 'Discount',
                  amount: '-\$${controller.discountAmount.value.toStringAsFixed(0)}',
                  isDiscount: true,
                ),
              if (controller.youngDriverFee.value > 0)
                BuildPriceRow(
                  label: 'Young driver fee (25%)',
                  amount: '+\$${controller.youngDriverFee.value.toStringAsFixed(0)}',
                  isExtra: true,
                ),
              if (controller.seniorDriverFee.value > 0)
                BuildPriceRow(
                  label: 'Senior driver fee (15%)',
                  amount: '+\$${controller.seniorDriverFee.value.toStringAsFixed(0)}',
                  isExtra: true,
                ),
              const Divider(height: 24),
              BuildPriceRow(
                label: 'Total',
                amount: '\$${controller.totalPrice.value.toStringAsFixed(0)}',
                isTotal: true,
              ),
            ],
          )),
        ],
      ),
    );
  }
}
