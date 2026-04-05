import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:masar/controller/home/car_details_controller.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';

class BuildTravelingSection extends StatelessWidget {
  final CarDetailsController controller;

  const BuildTravelingSection({super.key, required this.controller});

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
              Icon(Icons.map, size: 20.wp, color: AppColors.orange),
              SizedBox(width: 8.wp),
              Text(
                'Traveling across borders?',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.hp),

          Obx(() => Row(
            children: [
              Checkbox(
                value: controller.planToCrossBorders.value,
                onChanged: (value) {
                  controller.planToCrossBorders.value = value ?? false;
                },
                activeColor: AppColors.orange,
              ),
              Expanded(
                child: Text(
                  'I plan to cross borders during my rental',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          )),

          SizedBox(height: 12.hp),

          Obx(() => controller.planToCrossBorders.value
              ? Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.amber.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.amber.shade200),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, size: 18.wp, color: Colors.amber.shade700),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Conditions apply\n'
                        'The rental store must be notified during pick up of any plans to cross the border. '
                        'Failure to properly notify may result in a loss of insurance',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.amber.shade800,
                      height: 1.3.hp,
                    ),
                  ),
                ),
              ],
            ),
          )
              : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
