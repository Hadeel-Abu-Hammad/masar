import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/controller/home/home_controller.dart';
import 'package:masar/core/constants/app_image_assets.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/view/widget/home/custom_butto_navig_bar.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeControllerImp>(
      builder: (controller) => Scaffold(
        backgroundColor: AppColors.BGBlack,
        body: Column(
          children: [
            Visibility(
              visible: controller.currentPage != 3,
              child: Container(
                height: 150,
                padding: EdgeInsets.only(top: 50),
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: ListTile(
                            leading: Container(
                              width: 55,
                              height: 55,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(50),
                                child: Image.asset(
                                  AppImageAssets.logo,
                                  width: 100,
                                  height: 100,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            title: Text(
                              "Hi, ${controller.myServices.sharPref.getString("user_fullName") ?? "Guest"} 👋",
                              style: Theme.of(context).textTheme.bodyLarge!
                                  .copyWith(color: AppColors.white),
                            ),
                            subtitle: Text(
                              "Ready to drive?",
                              style: Theme.of(context).textTheme.titleMedium!
                                  .copyWith(color: AppColors.white),
                            ),
                          ),
                        ),
                        IconButton(
                          padding: EdgeInsets.only(right: 10),
                          onPressed: () {},
                          icon: Icon(Icons.notifications),
                          color: AppColors.white,
                          iconSize: 27,
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),),
                  child: IndexedStack(index: controller.currentPage, children: controller.pages,))
              ),
            ),
          ],
        ),
        floatingActionButton: SizedBox(
          width: 65,
          height: 65,
          child: FloatingActionButton.extended(
            backgroundColor: AppColors.black,
            foregroundColor: AppColors.white,
            splashColor: AppColors.gray,
            shape: CircleBorder(),
            isExtended: true,
            onPressed: () {
              Get.toNamed(AppRoutes.Book);
            },
            label: const Text("Book"),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: Stack(children: [Container(height: 55, color: Colors.grey[200],),
          BottomAppBar(
            height: 55,
            elevation: 0,
            notchMargin: 4,
            color: AppColors.white,
            surfaceTintColor: AppColors.black,
            shape: const CircularNotchedRectangle(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomButtoNavigBar(
                icon: Icons.store_mall_directory_outlined,
                onPressed: () => controller.changePage(0),
                active: controller.currentPage == 0,
              ),
                CustomButtoNavigBar(
                icon: Icons.local_offer_outlined,
                onPressed: () => controller.changePage(1),
                active: controller.currentPage == 1,
              ),
                SizedBox(width: 40),
                CustomButtoNavigBar(
                icon: Icons.bookmark_outline,
                onPressed: () => controller.changePage(2),
                active: controller.currentPage == 2,
              ),
                CustomButtoNavigBar(
                icon: Icons.perm_identity,
                onPressed: () => controller.changePage(3),
                active: controller.currentPage == 3,
              ),
              ],
            ),
        ),],)
      ),
    );
  }
}
