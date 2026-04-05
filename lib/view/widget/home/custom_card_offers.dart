import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';

class CustomCardOffers extends StatelessWidget {
  final String carImage;
  final String title;
  final String subtitle;
  final int offerNumber;
  // final DateTime offerEndDate;
  final Function()? onPressed;

  const CustomCardOffers({
    super.key,
    required this.carImage,
    required this.title,
    required this.subtitle,
    required this.onPressed,
    required this.offerNumber,
    // required this.offerEndDate,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        height: 290.hp,
        margin: const EdgeInsets.fromLTRB(3, 20, 3, 0),
        padding: const EdgeInsets.fromLTRB(15, 10, 15, 10),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 280.wp,
                  height: 150.hp,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: carImage.startsWith('http')
                      ? Image.network(
                          carImage,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => // عشان اذا صار error يكون شكله حلو
                              const Icon(Icons.broken_image),
                        )
                      : Image.asset(carImage, fit: BoxFit.contain),
                ),
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.BGBlack,
                    fontWeight: FontWeight.bold,
                    fontSize: 19.sp,
                  ),
                ),
                SizedBox(height: 5.hp),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.gray,
                    fontSize: 17.sp,
                  ),
                ),
              ],
            ),
            Positioned(
              top: 10,
              left: 0,
              child: Container(
                width: 100.wp,
                height: 35.hp,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.gray2,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  "$offerNumber% OFF",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Colors.green,
                    fontSize: 17.sp,
                  ),
                ),
              ),
            ),
            // Positioned(
            //   top: 10,
            //   right: 0,
            //   child: Container(
            //     width: 100,
            //     height: 35,
            //     alignment: Alignment.center,
            //     decoration: BoxDecoration(
            //       color: AppColors.gray2,
            //       borderRadius: BorderRadius.circular(30),
            //     ),
            //     child: Text(
            //       _formatDate(offerEndDate),
            //       style: Theme.of(context).textTheme.bodyMedium!.copyWith(
            //         color: Colors.red,
            //         fontSize: 14,
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
