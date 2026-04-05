import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/view/widget/home/custom_inkwell_profile.dart';
import 'package:masar/view/widget/home/custom_material_buttom_home.dart';

class BuildSignupSection extends StatelessWidget {

  final Function()? onPressedSignIn;

  const BuildSignupSection({super.key, this.onPressedSignIn});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          width: 320.wp,
          height: 300.hp,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.gray3.withOpacity(0.9), AppColors.gray.withOpacity(0.7), AppColors.black.withOpacity(0.8)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
            Container(
            width: 80.wp,
            height: 80.hp,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(70)
            ),
            child: Icon(Icons.person_outline, size: 60.wp, color: Colors.orange),),
              SizedBox(height: 12.hp),
              Text(
                "Sign In Now",
                style: Theme
                    .of(context)
                    .textTheme
                    .titleLarge!
                    .copyWith(fontSize: 25.sp),
              ),
              SizedBox(height: 10.hp),
              Text(
                "Sign in and unlock premium features",
                style: Theme
                    .of(context)
                    .textTheme
                    .bodySmall!
                    .copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 20.hp),
              CustomMaterialButtomHome(label: "Sign in", onPressed: onPressedSignIn),
            ],
          ),
        ),

        SizedBox(height: 30.hp,),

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