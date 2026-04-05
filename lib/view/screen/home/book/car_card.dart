import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/data/model/branch_model.dart';

class CarCard extends StatelessWidget {
  final Map<String, dynamic> car;
  final int days;
  final double totalPrice;
  final VoidCallback onTap;

  final BranchModel pickupBranch;
  final BranchModel returnBranch;
  final DateTime pickupDate;
  final DateTime returnDate;
  final String pickupTime;
  final String returnTime;
  final int driverAge;
  final String driverCategory;

  const CarCard({
    super.key,
    required this.car,
    required this.days,
    required this.totalPrice,
    required this.onTap,
    required this.pickupBranch,
    required this.returnBranch,
    required this.pickupDate,
    required this.returnDate,
    required this.pickupTime,
    required this.returnTime,
    required this.driverAge,
    required this.driverCategory,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
          onTap: (){
            Get.toNamed(AppRoutes.carDetails, arguments: {
              'car': car,
              'pickupBranch': pickupBranch.toJson(),
              'returnBranch': returnBranch.toJson(),
              'pickupDate': pickupDate.toIso8601String(),
              'returnDate': returnDate.toIso8601String(),
              'pickupTime': pickupTime,
              'returnTime': returnTime,
              'days': days,
              'driverAge': driverAge,
              'driverCategory': driverCategory,
              'vendorLogo': car['vendorLogo'],
              'vendorName': car['vendorName'],
            });
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  width: 100.wp,
                  height: 100.wp,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey.shade100,
                  ),
                  child: car['image'] != null && car['image'].isNotEmpty
                      ? ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      car['image'],
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.directions_car,
                          size: 40.wp,
                          color: Colors.grey.shade400,
                        );
                      },
                    ),
                  )
                      : Icon(
                    Icons.directions_car,
                    size: 40.wp,
                    color: Colors.grey.shade400,
                  ),
                ),

                SizedBox(width: 12.wp),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${car['brand']} ${car['name']}',
                        style: TextStyle(
                          fontSize: 16.wp,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4.hp),
                      Row(
                        children: [
                          Icon(Icons.calendar_today, size: 12.wp, color: Colors.grey.shade500),
                          SizedBox(width: 4.wp),
                          Text(
                            car['year'].toString(),
                            style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600),
                          ),
                          SizedBox(width: 12),
                          Icon(Icons.person, size: 12.wp, color: Colors.grey.shade500),
                          SizedBox(width: 4),
                          Text(
                            '${car['seats']} seats',
                            style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.hp),
                      Row(
                        children: [
                          Icon(Icons.settings, size: 12.wp, color: Colors.grey.shade500),
                          SizedBox(width: 4.wp),
                          Text(
                            car['transmission'] == 'auto' ? 'Automatic' : 'Manual',
                            style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600),
                          ),
                          SizedBox(width: 12.wp),
                          Icon(Icons.local_gas_station, size: 12.wp, color: Colors.grey.shade500),
                          SizedBox(width: 4.wp),
                          Text(
                            car['fuelType'],
                            style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.hp),


                      if (car['rating'] > 0)
                        Row(
                          children: [
                            Icon(Icons.star, size: 14.wp, color: Colors.amber),
                            SizedBox(width: 4.wp),
                            Text(
                              car['rating'].toString(),
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              ' (${car['totalReviews']})',
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),

                      SizedBox(height: 8.hp),


                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (car['discountPercentage'] > 0)
                                Text(
                                  '\$${car['pricePerDay']}/day',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: Colors.grey.shade500,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                              Text(
                                '\$${(car['discountedPrice'] ?? car['pricePerDay']).toStringAsFixed(0)}/day',
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.orange,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'Total for $days days:',
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  color: Colors.grey.shade500,
                                ),
                              ),
                              Text(
                                '\$${totalPrice.toStringAsFixed(0)}',
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green.shade700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}