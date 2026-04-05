import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/view/screen/home/book/feature_chip.dart';
import 'package:masar/controller/home/car_details_controller.dart';

class BuildFeatures extends StatelessWidget {

  final CarDetailsController controller;

  const BuildFeatures({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final features = controller.car['features'] ?? [];

    if (features.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        SizedBox(height: 24.hp,),
        Container(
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
                  Icon(Icons.star_outline, size: 18.wp, color: AppColors.orange),
                  SizedBox(width: 8.wp),
                  Text(
                    'Features',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.hp),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: features.map<Widget>((feature) {
                  return FeatureChip(label: feature);
                }).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
