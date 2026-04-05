import 'package:flutter/material.dart';
import 'package:masar/controller/home/confirm_book_controller.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';

class TermsAndConditions extends StatelessWidget {
  final ConfirmBookControllerImp controller;

  const TermsAndConditions({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.0.hp),
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "By continuing, you acknowledge and agree to",
                style: Theme.of(
                  context,
                ).textTheme.titleSmall!.copyWith(fontSize: 16.sp),
              ),
              SizedBox(height: 7.hp),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Masar\'s General Terms of Use ",
                    style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: Colors.blue.shade800,
                      fontSize: 15.sp,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.blue.shade800,
                    ),
                  ),
                  Text(
                    "and ",
                    style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      fontSize: 14.sp,
                      color: AppColors.black,
                    ),
                  ),
                  Text(
                    "Privacy Policy",
                    style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: Colors.blue.shade800,
                      fontSize: 15.sp,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.blue.shade800,
                    ),
                  ),
                ],
              ),
              // SizedBox(height: 20),
              // Text(
              //   "  Your booking will be submitted once you go to \n  payment. You can choose your payment \n  method in the next step.",
              //   style: Theme.of(context).textTheme.titleSmall!.copyWith(
              //     fontSize: 16,
              //     color: AppColors.black,
              //   ),
              // ),
            ],
          ),
        ],
      ),
    );
  }
}
