// modules/user/home/views/location_selection_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/view/widget/auth/custom_text_field.dart';

class PickUpLocation extends StatelessWidget {
  final String title;
  final bool isPickup; // true: pickup, false: return

  PickUpLocation({
    super.key,
    required this.title,
    required this.isPickup,
  });

  final List<Map<String, dynamic>> locations = const [
    {
      'name': 'Prefectural Office Station',
      'address': 'Station Square, Main Building',
      'distance': '1.2 km',
      'icon': Icons.train,
      'rating': 4.8,
    },
    {
      'name': 'Airport Branch',
      'address': 'Queen Alia Airport, Terminal 3',
      'distance': '8.5 km',
      'icon': Icons.local_airport,
      'rating': 4.5,
    },
    {
      'name': 'Downtown Branch',
      'address': 'Al Madinah Street, Building 45',
      'distance': '2.3 km',
      'icon': Icons.location_city,
      'rating': 4.7,
    },
    {
      'name': 'Mall Branch',
      'address': 'City Mall, Level 2',
      'distance': '3.7 km',
      'icon': Icons.storefront,
      'rating': 4.6,
    },
    {
      'name': 'University Branch',
      'address': 'Near Main Gate, University City',
      'distance': '4.2 km',
      'icon': Icons.school,
      'rating': 4.4,
    },
    {
      'name': 'Business Park Branch',
      'address': 'King Hussein Business Park',
      'distance': '5.0 km',
      'icon': Icons.business,
      'rating': 4.9,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [

          CustomTextField(
            textFormControl: null,
            valid: (val) {},
            label: null,
            hint: "What would you like to drive?",
            icon: (Icons.search),
            obscure: false,
            isNumber: false,
          ),

          SizedBox(height: 16.hp),


          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16.wp),
              itemCount: locations.length,
              itemBuilder: (context, index) {
                final location = locations[index];
                return BuildLocationCard(
                  context: context,
                  location: location,
                  onTap: () {
                    Get.back(result: location['name']);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }


  // لازم احطها بملف لحالها
  Widget BuildLocationCard({
    required BuildContext context,
    required Map<String, dynamic> location,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.orange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    location['icon'],
                    size: 24,
                    color: AppColors.orange,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        location['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        location['address'],
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 12,
                            color: Colors.grey.shade500,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            location['distance'],
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade500,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Row(
                            children: [
                              Icon(
                                Icons.star,
                                size: 12,
                                color: Colors.amber,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                location['rating'].toString(),
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: Colors.grey.shade400,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}