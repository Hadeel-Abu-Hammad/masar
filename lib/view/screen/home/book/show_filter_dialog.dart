import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:masar/controller/home/car_results_controller.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';

class ShowFilterDialog extends StatelessWidget {
  final CarResultsController controller;

  const ShowFilterDialog({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Filters',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20.hp),

          const Text(
            'Transmission',
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 8.hp),
          Obx(
                () => Wrap(
              spacing: 8,
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: controller.selectedTransmission.value.isEmpty,
                  onSelected: (_) {
                    controller.selectedTransmission.value = '';
                    controller.applyFilters();
                  },
                ),
                ...controller.transmissionTypes.map((type) {
                  return FilterChip(
                    label: Text(type),
                    selected: controller.selectedTransmission.value == type,
                    onSelected: (_) {
                      controller.selectedTransmission.value = type;
                      controller.applyFilters();
                    },
                  );
                }).toList(),
              ],
            ),
          ),

          SizedBox(height: 16.hp),

          const Text(
            'Fuel Type',
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 8.hp),
          Obx(
                () => Wrap(
              spacing: 8,
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: controller.selectedFuelType.value.isEmpty,
                  onSelected: (_) {
                    controller.selectedFuelType.value = '';
                    controller.applyFilters();
                  },
                ),
                ...controller.fuelTypes.map((type) {
                  return FilterChip(
                    label: Text(type),
                    selected: controller.selectedFuelType.value == type,
                    onSelected: (_) {
                      controller.selectedFuelType.value = type;
                      controller.applyFilters();
                    },
                  );
                }).toList(),
              ],
            ),
          ),

          SizedBox(height: 16.hp),

          const Text(
            'Car Type',
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 8.hp),
          Obx(
                () => Wrap(
              spacing: 8,
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: controller.selectedCarType.value.isEmpty,
                  onSelected: (_) {
                    controller.selectedCarType.value = '';
                    controller.applyFilters();
                  },
                ),
                ...controller.carTypes.map((type) {
                  return FilterChip(
                    label: Text(type),
                    selected: controller.selectedCarType.value == type,
                    onSelected: (_) {
                      controller.selectedCarType.value = type;
                      controller.applyFilters();
                    },
                  );
                }).toList(),
              ],
            ),
          ),

          SizedBox(height: 16.hp),

          const Text(
            'Price Range (\$/day)',
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 8.hp),
          Obx(
                () => Row(
              children: [
                Expanded(
                  child: TextFormField(
                    initialValue: controller.minPrice.value.toString(),
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Min',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onChanged: (value) {
                      controller.minPrice.value = int.tryParse(value) ?? 0;
                      controller.applyFilters();
                    },
                  ),
                ),
                SizedBox(width: 16.wp),
                Expanded(
                  child: TextFormField(
                    initialValue: controller.maxPrice.value.toString(),
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Max',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onChanged: (value) {
                      controller.maxPrice.value = int.tryParse(value) ?? 500;
                      controller.applyFilters();
                    },
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 24.hp),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    controller.resetFilters();
                    Navigator.pop(context);
                  },
                  child: const Text('Reset All'),
                ),
              ),
              SizedBox(width: 16.wp),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.orange,
                  ),
                  child: const Text('Apply'),
                ),
              ),
            ],
          ),
          SizedBox(height: 50.hp),
        ],
      ),
    );
  }
}