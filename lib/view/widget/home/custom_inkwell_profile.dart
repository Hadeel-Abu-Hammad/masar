import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';

class CustomInkwellProfile extends StatelessWidget {

  final IconData icon;
  final Function()? onTap;
  final String resultName;
  final String settingName;


  const CustomInkwellProfile({super.key, this.onTap, required this.settingName, required this.resultName, required this.icon});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          InkWell(
            onTap: onTap,
            child: Container(
              width: double.infinity,
              height: 50,
              child: Row(
                children: [
                  Icon(icon),
                  SizedBox(width: 10,),
                  Text(settingName),
                  Spacer(),
                  Text(resultName),
                  SizedBox(width: 5,),
                  Icon(Icons.arrow_forward_ios)
                ],
              ),
            ),
          ),
          Divider(color: AppColors.gray2,),
        ],
      ),
    );
  }
}
