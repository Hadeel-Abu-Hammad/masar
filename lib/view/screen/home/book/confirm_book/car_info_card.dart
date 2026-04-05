import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/core/function/date_time.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/controller/home/confirm_book_controller.dart';
import 'package:masar/view/screen/home/book/confirm_book/info_row.dart';

class CarInfoCard extends StatelessWidget {

  final ConfirmBookControllerImp controller;

  const CarInfoCard({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: Text('${controller.car['brand']} ${controller.car['name']}',style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.black, fontSize: 20),)
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(controller.car['image'], width: 60.wp, height: 60.wp, fit: BoxFit.cover),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.hp),
            Divider(color: AppColors.gray3,),
            SizedBox(height: 8.hp),
            InfoRow(icon: Icons.flag,title: 'Pick-up:',location: "${controller.pickupBranch.city}, ${controller.pickupBranch.name}" ,date: '${formatDate(controller.pickupDate)} ${controller.pickupTime} (Local time)'),
            SizedBox(height: 12.hp),
            InfoRow(icon: Icons.flag_outlined,title: 'Drop-off:',location: "${controller.returnBranch.city}, ${controller.returnBranch.name}", date: '${formatDate(controller.returnDate)} ${controller.returnTime} (Local time)'),
          ],
        ),
      ),
    );
  }
}
