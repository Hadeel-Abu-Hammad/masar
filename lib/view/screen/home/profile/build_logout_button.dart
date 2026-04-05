import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/core/shared/show_bottom_sheet.dart';

class BuildLogoutButton extends StatelessWidget {

  final IconData icon;
  final String settingName;
  final Function()? onPressedOk;
  final Function()? onPressedNo;
  const BuildLogoutButton({super.key, required this.icon, required this.settingName, this.onPressedOk, this.onPressedNo,});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        ShowBottomSheet(
          title: "oh no!",
          subTitle: "Are you sure you want to log out?",
          okTitle: "Log out",
          okColor: AppColors.black,
          noTitle: "Cancel",
          noColor: AppColors.white,
          onPressedOK: onPressedOk,
          onPressedNO: onPressedNo,
        ).show();
      },
      child: Container(
        width: double.infinity,
        height: 50.hp,
        child: Row(
          children: [
            Icon(icon, color: AppColors.red,),
            SizedBox(width: 10.wp,),
            Text(settingName, style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.red),),
          ]
        ),
      ),
    );
  }
}
