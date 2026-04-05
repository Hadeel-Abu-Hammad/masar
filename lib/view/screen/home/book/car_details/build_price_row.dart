import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_size.dart';

class BuildPriceRow extends StatelessWidget {
  final String label;
  final String amount;
  final bool isTotal;
  final bool isDiscount;
  final bool isExtra;

  const BuildPriceRow({
    super.key,
    required this.label,
    required this.amount,
    this.isTotal = false,
    this.isDiscount = false,
    this.isExtra = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 14.sp : 13.sp,
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.normal,
              color: isDiscount ? Colors.green : (isExtra ? Colors.orange : Colors.grey.shade700),
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: isTotal ? 16.sp : 14.sp,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
              color: isDiscount ? Colors.green : (isExtra ? Colors.orange : Colors.grey.shade800),
            ),
          ),
        ],
      ),
    );
  }
}
