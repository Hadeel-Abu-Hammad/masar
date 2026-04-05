import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class ShowBottomSheet {
  final bool? isDismissible;
  final bool? enableDrag;
  final bool? isScrollControlled;
  final double? initialChildSize;
  final double? minChildSize;
  final double? maxChildSize;
  final bool? expand;
  final Color? iconBackgroundColor;
  final BoxShape? iconShape;
  final Widget? iconORimage;
  final String title;
  final String subTitle;
  final VoidCallback? onPressedOK;
  final Color? okColor;
  final String? okTitle;
  final VoidCallback? onPressedNO;
  final Color? noColor;
  final String? noTitle;

  ShowBottomSheet({
    this.isDismissible,
    this.enableDrag,
    this.isScrollControlled,
    this.initialChildSize,
    this.minChildSize,
    this.maxChildSize,
    this.expand,
    this.iconBackgroundColor,
    this.iconShape,
    this.iconORimage,
    required this.title,
    required this.subTitle,
    this.onPressedOK,
    this.okColor,
    this.okTitle,
    this.onPressedNO,
    this.noColor,
    this.noTitle,
  });

  show() {

    final bool finalExpand = expand ?? false;
    final String finalOkTitle = okTitle ?? "OK";
    final bool finalEnableDrag = enableDrag ?? true;
    final String finalNoTitle = noTitle ?? "Cancel";
    final double finalMinChildSize = minChildSize ?? 0.2;
    final double finalMaxChildSize = maxChildSize ?? 0.4;
    final Color finalNoColor = noColor ?? AppColors.white;
    final bool finalIsDismissible = isDismissible ?? true;
    final Color finalOkColor = okColor ?? AppColors.black;
    final BoxShape finalIconShape = iconShape ?? BoxShape.circle;
    final double finalInitialChildSize = initialChildSize ?? 0.38;
    final bool finalIsScrollControlled = isScrollControlled ?? true;
    // final Color finalIconBackgroundColor = iconBackgroundColor ?? AppColors.gray;

    showModalBottomSheet(
      context: Get.context!,
      isDismissible: finalIsDismissible, // امكانية الاغلاق عند سحبه الى الاسفل
      enableDrag: finalEnableDrag,
      isScrollControlled:
      finalIsScrollControlled, //عندما يكون false، تأخذ الـ BottomSheet ارتفاعاً تلقائياً حسب المحتوى
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: finalInitialChildSize, //0.50 = 50% من ارتفاع الشاشة
          minChildSize:
          finalMinChildSize, //الحد الأدنى للارتفاع عند السحب للأسفل 0.4
          maxChildSize:
          finalMaxChildSize, //الحد الأقصى للارتفاع عند السحب للأعلى 0.6
          expand: finalExpand, //false: تأخذ فقط المساحة التي يحتاجها المحتوى
          builder: (context, scrollController) {
            return Container(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  Container(
                    width: 50,
                    height: 5,
                    padding: EdgeInsets.only(bottom: 5),
                    decoration: BoxDecoration(
                      color: AppColors.gray3,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: iconBackgroundColor,
                      shape: finalIconShape,
                    ),
                    child: iconORimage,
                  ),
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: 30),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    subTitle,
                    style: Theme.of(context).textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onPressedOK,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: finalOkColor,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        finalOkTitle,
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: AppColors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: onPressedNO,
                      style: OutlinedButton.styleFrom(
                        backgroundColor: finalNoColor,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(finalNoTitle, style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: AppColors.black),
                    ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
