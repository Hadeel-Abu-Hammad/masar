import 'package:flutter/material.dart';
import 'package:masar/controller/home/car_details_controller.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/view/screen/home/book/car_details/build_spec_chip.dart';

class BuildSpecifications extends StatelessWidget {
  final CarDetailsController controller;

  const BuildSpecifications({super.key, required this.controller});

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
              Icon(Icons.settings, size: 18.sp, color: AppColors.orange),
              SizedBox(width: 8.wp),
              Text(
                'Specifications',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 16.hp),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              BuildSpecChip(
                icon: Icons.person,
                label: '${controller.car['seats']} Seats',
              ),
              BuildSpecChip(
                icon: Icons.settings,
                label: controller.car['transmission'] == 'auto'
                    ? 'Automatic'
                    : 'Manual',
              ),
              BuildSpecChip(
                icon: Icons.local_gas_station,
                label: controller.car['fuelType']?.toUpperCase() ?? 'Petrol',
              ),
              BuildSpecChip(
                icon: Icons.color_lens,
                label: controller.car['color'] ?? 'White',
              ),
              BuildSpecChip(
                icon: Icons.door_front_door,
                label: '${controller.car['doors'] ?? 4} Doors',
              ),
              BuildSpecChip(
                icon: Icons.speed,
                label: '${controller.car['horsepower'] ?? 200} HP',
              ),
              if (controller.car['engineSize'] != null)
                BuildSpecChip(
                  icon: Icons.legend_toggle,
                  label: controller.car['engineSize'],
                ),
              if (controller.car['fuelConsumption'] != null)
                BuildSpecChip(
                  icon: Icons.local_gas_station,
                  label: controller.car['fuelConsumption'],
                ),
            ],
          ),
        ],
      ),
    );
  }
}
