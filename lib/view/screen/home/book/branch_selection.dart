import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/class/handling_data.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/data/model/branch_model.dart';
import 'package:masar/controller/home/book_controller.dart';
import 'package:masar/view/widget/auth/custom_text_field.dart';

class BranchSelection extends StatelessWidget {
  final String title;
  final String cityName;
  final RxList<BranchModel> branches;
  final Function(String) onSearch;
  final String searchQuery;
  final Function(BranchModel)? onBranchSelected;

  const BranchSelection({
    super.key,
    required this.title,
    required this.cityName,
    required this.branches,
    required this.onSearch,
    required this.searchQuery,
    this.onBranchSelected,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BookControllerImp>();
    final isArabic = Get.locale?.languageCode == 'ar';

    return GetBuilder<BookControllerImp>(
      builder: (control) => HandlingRequest(
        statusRequest: controller.statusRequest,
        widget: Scaffold(
          backgroundColor: Colors.grey.shade50,
          appBar: AppBar(
            title: Text('$cityName - $title'),
            centerTitle: true,
            backgroundColor: Colors.white,
            elevation: 0,
            foregroundColor: Colors.black,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Get.back(),
            ),
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 13.wp, vertical: 10.hp),
            child: Column(
              children: [
                CustomTextField(
                  textFormControl: null,
                  valid: (val) {},
                  label: null,
                  hint: "Search for branch",
                  icon: (Icons.search),
                  obscure: false,
                  isNumber: false,
                ),

                SizedBox(height: 16.hp),

                Expanded(
                  child: Obx(() {
                    if (controller.isLoading.value && branches.isEmpty) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (branches.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.storefront_outlined,
                              size: 64.wp,
                              color: Colors.grey.shade400,
                            ),
                            SizedBox(height: 16.hp),
                            Text(
                              isArabic
                                  ? 'لا توجد فروع في $cityName'
                                  : 'No branches in $cityName',
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          direction: Axis.horizontal,
                          alignment: WrapAlignment.spaceEvenly,
                          textDirection: TextDirection.ltr,
                          runAlignment: WrapAlignment.start,
                          crossAxisAlignment: WrapCrossAlignment.start,
                          children: branches.map((branch) {
                            return _buildBranchCard(
                              context: context,
                              branch: branch,
                              isArabic: isArabic,
                              onTap: () => _onBranchSelected(branch),
                            );
                          }).toList(),
                        ),
                      ],
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }




  void _onBranchSelected(BranchModel branch) {
    if (onBranchSelected != null) {
      onBranchSelected!(branch);
    } else {
      Get.back(result: branch);
    }
  }
  Widget _buildBranchCard({
    required BuildContext context,
    required BranchModel branch,
    required bool isArabic,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isArabic ? branch.nameAr : branch.name,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 12.hp),
              // Row(
              //   children: [
              //     Expanded(
              //       child: Row(
              //         children: [
              //           Icon(
              //             Icons.access_time,
              //             size: 12,
              //             color: Colors.grey.shade500,
              //           ),
              //           const SizedBox(width: 4),
              //           Expanded(
              //             child: Text(
              //               isArabic ? branch.hours : branch.hours,
              //               style: TextStyle(
              //                 fontSize: 11,
              //                 color: Colors.grey.shade500,
              //               ),
              //               maxLines: 1,
              //               overflow: TextOverflow.ellipsis,
              //             ),
              //           ),
              //         ],
              //       ),
              //     ),
              //
              //     const SizedBox(width: 12),
              //
              //     // Row(
              //     //   children: [
              //     //     Icon(
              //     //       Icons.location_on_outlined,
              //     //       size: 12,
              //     //       color: Colors.grey.shade500,
              //     //     ),
              //     //     const SizedBox(width: 4),
              //     //     Text(
              //     //       branch.address,
              //     //       style: TextStyle(
              //     //         fontSize: 11,
              //     //         color: Colors.grey.shade500,
              //     //       ),
              //     //     ),
              //     //   ],
              //     // ),
              //
              //     const SizedBox(width: 12),
              //
              //     if (branch.rating > 0)
              //       Row(
              //         children: [
              //           Icon(
              //             Icons.star,
              //             size: 12,
              //             color: Colors.amber,
              //           ),
              //           const SizedBox(width: 4),
              //           Text(
              //             branch.rating.toString(),
              //             style: TextStyle(
              //               fontSize: 11,
              //               color: Colors.grey.shade600,
              //               fontWeight: FontWeight.w500,
              //             ),
              //           ),
              //           Text(
              //             ' (${branch.totalReviews})',
              //             style: TextStyle(
              //               fontSize: 10,
              //               color: Colors.grey.shade500,
              //             ),
              //           ),
              //         ],
              //       ),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
