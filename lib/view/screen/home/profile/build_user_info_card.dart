import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';

class BuildUserInfoCard extends StatelessWidget {
  final String userName;
  final String userPhone;

  const BuildUserInfoCard({
    super.key,
    required this.userName,
    required this.userPhone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320.wp,
      height: 230.hp,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.gray3.withOpacity(0.9),
            AppColors.gray.withOpacity(0.7),
            AppColors.black.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          SizedBox(height: 12.hp),
          Container(
            width: 80.wp,
            height: 80.hp,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(70),
            ),
            child: Icon(
              Icons.person_outline,
              size: 60.wp,
              color: Colors.orange,
            ),
          ),
          SizedBox(height: 12.hp),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                userName.isEmpty ? "" : userName,
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  color: AppColors.black,
                  fontSize: 19.sp,
                ),
              ),
              SizedBox(height: 10.hp),
              if (userPhone.isNotEmpty)
                Text(
                  userPhone,
                  style: Theme.of(context).textTheme.titleSmall!.copyWith(
                    color: AppColors.white,
                    fontSize: 15.sp,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
