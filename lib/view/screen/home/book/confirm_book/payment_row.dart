import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';

class PaymentRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final bool isLarge;
  final bool isGrey;

  const PaymentRow({
    super.key,
    required this.label,
    required this.value,
    this.isBold  = false,
    this.isLarge = false,
    this.isGrey  = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.titleSmall!.copyWith(fontWeight: isBold ? FontWeight.bold : FontWeight.normal, color: isGrey ? AppColors.gray : null),),
          Text(value, style: Theme.of(context).textTheme.titleSmall!.copyWith(fontWeight: isBold ? FontWeight.bold : FontWeight.normal, fontSize: isLarge ? 18.sp : 14.sp, color: isGrey ? AppColors.gray : null),),
        ],
      ),
    );
  }
}
