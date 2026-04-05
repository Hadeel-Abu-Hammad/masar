import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/controller/home/confirm_book_controller.dart';

class FlightNumberCard extends StatelessWidget {

  final ConfirmBookControllerImp controller;

  const FlightNumberCard({super.key, required this.controller});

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
            Text("Additional info", style:  Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 18.sp, fontWeight: FontWeight.w600)),
            SizedBox(height: 8.hp),
            TextFormField(
              cursorHeight: 20.hp,
              cursorColor: AppColors.gray,
              style: Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 16.sp, color: AppColors.gray.withOpacity(0.7)),
              controller: controller.flightNumberController,
              decoration: InputDecoration(
                labelText: 'Flight number (optional)',
                labelStyle:  Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 14, color: AppColors.black),
                focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                disabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                errorBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                focusedErrorBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
                border: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
