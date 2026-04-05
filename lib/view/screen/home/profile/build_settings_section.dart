import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/view/widget/home/custom_inkwell_profile.dart';

class BuildSettingsSection extends StatelessWidget {
  const BuildSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        SizedBox(height: 30.hp,),

        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Profile",
            style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.orange),
          ),
        ),

        SizedBox(height: 10.hp,),

        CustomInkwellProfile(
          settingName: "My Bookings",
          resultName: "",
          icon: Icons.file_present_outlined,
          onTap: () {
            Get.toNamed(AppRoutes.MyBookings);
          },
        ),

        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "General Settings",
            style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.orange),
          ),
        ),

        SizedBox(height: 10.hp,),

        CustomInkwellProfile(
          settingName: "Language",
          resultName: "العربية",
          icon: Icons.language,
          onTap: () {},
        ),

        CustomInkwellProfile(
          settingName: "Dark Mode",
          resultName: "Off",
          icon: Icons.dark_mode,
          onTap: () {},
        ),

        CustomInkwellProfile(
          settingName: "Notifications",
          resultName: "On",
          icon: Icons.notifications,
          onTap: () {},
        ),

        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "About App",
            style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.orange),
          ),
        ),

        SizedBox(height: 12.hp),

        CustomInkwellProfile(
          settingName: "Share App",
          resultName: "Invite friends",
          icon: Icons.share,
          onTap: () {},
        ),

        CustomInkwellProfile(
          settingName: "Rate App",
          resultName: "Rate us on store",
          icon: Icons.star_rate,
          onTap: () {},
        ),

        CustomInkwellProfile(
          settingName: "Privacy Policy",
          resultName: "Read more",
          icon: Icons.privacy_tip,
          onTap: () {},
        ),

        CustomInkwellProfile(
          settingName: "Contact Us",
          resultName: "support@masar.com",
          icon: Icons.contact_support,
          onTap: () {},
        ),

        CustomInkwellProfile(
          settingName: "About",
          resultName: "Version 1.0.0",
          icon: Icons.info_outline,
          onTap: () {},
        ),
      ],
    );
  }
}
