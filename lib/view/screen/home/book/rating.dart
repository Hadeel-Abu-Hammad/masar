import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/controller/home/rating_controller.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';

class Rating extends StatelessWidget {
  const Rating({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RatingController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Rate your trip'),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/rating_illustration.png',
                    height: 120.hp,
                    errorBuilder: (_, __, ___) => Icon(Icons.star_rate, size: 80.wp, color: Colors.orange),
                  ),
                  SizedBox(height: 16.hp),
                  Text(
                    'How was your experience with ${controller.carName}?',
                    style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.hp),
                  Text(
                    'Your feedback helps us improve',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.gray),
                  ),
                ],
              ),
            ),

            SizedBox(height: 32.hp),

            Center(
              child: Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  final starValue = index + 1.0;
                  return GestureDetector(
                    onTap: () => controller.setRating(starValue),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.wp),
                      child: Icon(
                        starValue <= controller.rating.value ? Icons.star : Icons.star_border,
                        size: 48.wp,
                        color: Colors.amber,
                      ),
                    ),
                  );
                }),
              )),
            ),
            SizedBox(height: 32.hp),

            TextField(
              controller: controller.commentController,
              maxLines: 5,
              cursorHeight: 20.hp,
              cursorColor: AppColors.gray,
              decoration: InputDecoration(
                hintText: 'Share your experience...',
                hintStyle: Theme.of(context).textTheme.bodyMedium,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: const OutlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                disabledBorder: const OutlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                errorBorder: const OutlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                focusedErrorBorder: const OutlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                enabledBorder: const OutlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
            ),

            SizedBox(height: 32.hp),

            Obx(() => SizedBox(
              width: double.infinity,
              height: 50.hp,
              child: ElevatedButton(
                onPressed: controller.isLoading.value ? null : controller.submitRating,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade600,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: controller.isLoading.value
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                  'Submit Rating',
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.white, fontSize: 17.sp, fontWeight: FontWeight.bold),
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
}