import 'package:flutter/material.dart';
import 'package:masar/controller/home/my_bookings_controller.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';

class BuildBookingCard extends StatelessWidget {

  final MyBookingsController controller;
  final Map<String, dynamic> booking;

  const BuildBookingCard({super.key, required this.controller, required this.booking});

  @override
  Widget build(BuildContext context) {

    final pickupCity    = booking['pickupCity'];
    final returnCity    = booking['returnCity'];
    final pickupBranch  = booking['pickupBranch'];
    final returnBranch  = booking['returnBranch'];
    final pickupDate    = booking['pickupDate'] as DateTime;
    final returnDate    = booking['returnDate'] as DateTime;
    final isUpcoming    = pickupDate.isAfter(DateTime.now());
    final isActive      = booking['status'] == 'confirmed' && pickupDate.isBefore(DateTime.now()) && returnDate.isAfter(DateTime.now());
    final isCompleted   = booking['status'] == 'completed';
    final isCancelled   = booking['status'] == 'cancelled';

    String statusText;
    Color statusColor;
    if (isCancelled) {
      statusText = 'Cancelled';
      statusColor = Colors.red;
    } else if (isCompleted) {
      statusText = 'Completed';
      statusColor = Colors.green;
    } else if (isActive) {
      statusText = 'Active';
      statusColor = Colors.blue;
    } else if (isUpcoming) {
      statusText = 'Upcoming';
      statusColor = Colors.orange;
    } else {
      statusText = booking['status'] ?? 'Pending';
      statusColor = Colors.black;
    }

    return Card(
      color: Colors.grey.shade100,
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.wp, vertical: 10.hp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 12.wp),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 5.hp,),
                      Text(
                        booking['carName'],
                        style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4.hp),
                      Text(
                        '${pickupDate.day}/${pickupDate.month}/${pickupDate.year} - ${returnDate.day}/${returnDate.month}/${returnDate.year}',
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 12.sp),
                      ),
                      SizedBox(height: 3.hp),
                      Text( "Pick-up:",
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 12.sp),
                      ),
                      SizedBox(height: 3.hp),
                      Text( "$pickupCity - $pickupBranch",
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                      ),
                      SizedBox(height: 3.hp),
                      Text( "Drop-off:",
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                      ),
                      SizedBox(height: 3.hp),
                      Text( "$returnCity - $returnBranch",
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 5),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      booking['carImage'],
                      width: 70.wp,
                      height: 70.wp,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Icon(Icons.car_rental, size: 60.wp),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.hp),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Text('Total: \$${booking['totalPrice']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                Container(
                  margin: EdgeInsets.only(right: 5, bottom: 5),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(statusText, style: TextStyle(color: statusColor, fontSize: 12)),
                ),
                // if (!isCancelled && !isCompleted)
                //   TextButton(
                //     onPressed: () => controller.cancelBooking(booking['id']),
                //     style: TextButton.styleFrom(foregroundColor: Colors.red),
                //     child: const Text('Cancel'),
                //   ),
              ],
            ),
            if (controller.canRate1(booking))
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => controller.rateBooking(booking),
                    icon: const Icon(Icons.star),
                    label: const Text('Rate your trip'),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColors.white,
                      foregroundColor: AppColors.orange,
                      side: BorderSide(color: AppColors.orange),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
