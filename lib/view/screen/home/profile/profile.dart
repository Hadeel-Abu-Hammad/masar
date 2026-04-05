import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/controller/home/profile_controller.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/view/screen/home/profile/build_logout_button.dart';
import 'package:masar/view/screen/home/profile/build_signup_section.dart';
import 'package:masar/view/screen/home/profile/build_user_info_card.dart';
import 'package:masar/view/screen/home/profile/build_settings_section.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileControllerImp>(
      init: ProfileControllerImp(),
      builder: (controller) => Container(
        padding: EdgeInsets.all(20),
        alignment: Alignment.center,
        // color: AppColors.gray2.withOpacity(0.2),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 40.hp),
              Text(
                "Profile",
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontSize: 20.sp,
                  color: AppColors.black,
                ),
              ),
              SizedBox(height: 30.hp),
              controller.isLoggedIn
                  ? SingleChildScrollView(
                      child: Column(
                        children: [
                          BuildUserInfoCard(
                            userName: controller.userName,
                            userPhone: controller.userPhone,
                          ),
                          SizedBox(height: 20.hp),
                          BuildSettingsSection(),
                          BuildLogoutButton(
                            icon: Icons.logout,
                            settingName: "Log out",
                            onPressedOk: () {
                              controller.logout();
                            },
                            onPressedNo: () {
                              controller.goBack();
                            },
                          ),
                        ],
                      ),
                    )
                  : BuildSignupSection(
                      onPressedSignIn: () {
                        controller.goToAuthPages();
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
