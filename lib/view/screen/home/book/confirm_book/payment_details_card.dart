import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/controller/home/confirm_book_controller.dart';
import 'package:masar/view/screen/home/book/confirm_book/payment_row.dart';

class PaymentDetailsCard extends StatelessWidget {
  final ConfirmBookControllerImp controller;

  const PaymentDetailsCard({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {

    final total = controller.getTotalWithExtras();
    final hasDiscount = (controller.car['discountPercentage'] ?? 0) > 0;
    final payOnlineAmount = hasDiscount ? total : 0.0;
    final payAtPickupAmount = !hasDiscount ? total : 0.0;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Payment details",
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(height: 12.hp),

            PaymentRow(
              label: 'Pay online',
              value: 'US\$${payOnlineAmount.toStringAsFixed(2)}',
            ),

            SizedBox(height: 8.hp),

            PaymentRow(
              label: 'Pay at pick-up',
              value: 'US\$${payAtPickupAmount.toStringAsFixed(2)}',
            ),

            Divider(color: AppColors.gray3),

            PaymentRow(
              label: 'Subtotal',
              value: 'US\$${total.toStringAsFixed(2)}',
              isBold: true,
            ),

            PaymentRow(
              label: 'Platform promo codes',
              value: 'Not available',
              isGrey: true,
            ),

            PaymentRow(
              label: 'Payment discounts',
              value: 'Not available',
              isGrey: true,
            ),
            const Divider(color: AppColors.gray3),

            PaymentRow(
              label: 'Total (${controller.days} days)',
              value: 'US\$${total.toStringAsFixed(2)}',
              isBold: true,
              isLarge: true,
            ),
          ],
        ),
      ),
    );
  }
}