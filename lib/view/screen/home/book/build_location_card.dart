import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/shared/show_bottom_sheet.dart';
import 'package:masar/controller/home/book_controller.dart';
import 'package:masar/view/widget/auth/custom_material_button_auth.dart';

class LocationCard extends StatelessWidget {
  const LocationCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BookControllerImp>();

    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          margin: EdgeInsets.symmetric(horizontal: 6),
          padding: EdgeInsets.symmetric(horizontal: 0, vertical: 12.hp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  controller.changeLocation(!controller.isSameLocation.value);
                },
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 7),
                  child: Row(
                    children: [
                      Obx(
                        () => Checkbox(
                            value: !controller.isSameLocation.value,
                            onChanged: (value) {
                              if (value != null) {
                                controller.changeLocation(value);
                              }
                            },
                            activeColor: AppColors.orange,
                            side: BorderSide(width: 0.7.wp, color: AppColors.gray),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                      ),
                      Expanded(
                        child: Text(
                          'Return to different location',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Divider(height: 1.hp, thickness: 0.5),

              InkWell(
                onTap: controller.selectPickupLocation,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 20.wp,
                        color: AppColors.orange,
                      ),
                      SizedBox(width: 12.wp),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pick-up location',
                              style: Theme.of(context).textTheme.bodyMedium!
                                  .copyWith(
                                    color: AppColors.gray.withOpacity(0.6),
                                  ),
                            ),
                            SizedBox(height: 4.hp),
                            Obx(() => Text(
                              controller.selectedBranch.value == null
                                  ? 'Select location'
                                  : '${controller.selectedBranch.value!.name}, ${controller.selectedBranch.value!.city}',
                              style: Theme.of(context).textTheme.bodyMedium!
                                  .copyWith(color: AppColors.BGBlack),
                            )),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Obx(() => controller.isSameLocation.value
                  ? const SizedBox.shrink()
                  : Column(
                children: [

                  Divider(height: 1.hp, thickness: 0.5),

                  InkWell(
                    onTap: controller.selectDropdownLocation,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 20.wp,
                            color: AppColors.orange,
                          ),
                          SizedBox(width: 12.wp),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Drop-off location',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                    color: AppColors.gray
                                        .withOpacity(0.6),
                                  ),
                                ),
                                SizedBox(height: 4.hp),
                                Obx(
                                      () => Text(
                                    controller.dropdownLocation.value.isEmpty
                                        ? 'Select location'
                                        : '${controller.selectedReturnBranch.value!.name}, ${controller.selectedReturnBranch.value!.city}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium!
                                        .copyWith(
                                      color: AppColors.BGBlack,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              )),

              Divider(height: 1.hp, thickness: 0.5),

              InkWell(
                onTap: controller.selectPickupDateTime,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 18.wp,
                        color: AppColors.orange,
                      ),
                      SizedBox(width: 12.wp),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pick-up & drop-off date',
                              style: Theme.of(context).textTheme.bodyMedium!
                                  .copyWith(
                                color: AppColors.gray.withOpacity(0.6),
                              ),
                            ),
                            SizedBox(height: 8.hp),
                            Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: controller.selectPickupDateTime,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Obx(() => Text(
                                          _formatDate(controller.pickupDate.value),
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        )),
                                        SizedBox(height: 4.hp),
                                        Obx(() => Text(
                                          _formatTime(controller.pickupTime.value),
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: Colors.grey.shade600,
                                          ),
                                        )),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 15),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Obx(
                                        () => Text(
                                      '${_calculateDays(controller.pickupDate.value, controller.dropdownDate.value)} Days',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall!
                                          .copyWith(color: AppColors.orange),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 15),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: controller.selectDropdownDateTime,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Obx(() => Text(
                                          _formatDate(controller.dropdownDate.value),
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        )),
                                        const SizedBox(height: 4),
                                        Obx(() => Text(
                                          _formatTime(controller.dropdownTime.value),
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey.shade600,
                                          ),
                                        )),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Divider(height: 1.hp, thickness: 0.5),

              Padding(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 10),
                  child: Row(
                    children: [
                      Icon(
                        Icons.person_outline,
                        size: 20.wp,
                        color: AppColors.orange,
                      ),
                      SizedBox(width: 12.wp),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: (){
                                ShowBottomSheet(
                                  title: "Drivers Age",
                                  subTitle: "Please note that car rental suppliers may charge additional fees if the driver is aged under 25 or over 64 at the pick-up time. For more details, please check the Terms and Conditions.",
                                  minChildSize: 0.4,
                                  maxChildSize: 0.6,
                                  initialChildSize: 0.51,
                                  okTitle: "Got it",
                                  okColor: AppColors.black,
                                  onPressedOK: (){Get.back();},
                                  noTitle: "Terms and Conditions",
                                ).show();
                              },
                              child: Row(
                                children: [
                                  Obx(
                                    () => Text(
                                      'Driver\'s Age ${controller.driverAgeCategory.value}',
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium,
                                    ),
                                  ),
                                  SizedBox(width: 4.wp),
                                  Icon(
                                    Icons.info_outline,
                                    size: 14.wp,
                                    color: AppColors.gray.withOpacity(0.5),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: controller.showDriverAgeDialog,
                        child: Text(
                          'Change',
                          style: Theme.of(context).textTheme.bodyMedium!
                              .copyWith(color: AppColors.orange),
                        ),
                      ),
                    ],
                  ),
                ),

            ],
          ),
        ),
        SizedBox(height: 20.hp),

        CustomMaterialButtonAuth(
          label: "Search",
          onPressed: () {controller.searchCars();},
          color: AppColors.black,
          textColor: AppColors.white,
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day} ${_getMonthAbbr(date.month)} ${date.year}';
  }

  String _getMonthAbbr(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod;
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:${time.minute.toString().padLeft(2, '0')} $period';
  }

  int _calculateDays(DateTime start, DateTime end) {
    return end.difference(start).inDays;
  }


}
