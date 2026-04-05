import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_size.dart';

class BuildCancellationItem extends StatelessWidget {
  final String title;
  final String description;
  final bool isFree;
  final bool isNoRefund;

  const BuildCancellationItem({
    super.key,
    required this.title,
    required this.description,
    this.isFree = false,
    this.isNoRefund = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 20.wp,
            height: 20.hp,
            margin: const EdgeInsets.only(top: 2),
            child: Icon(
              isFree ? Icons.check_circle : (isNoRefund ? Icons.cancel : Icons.info_outline),
              size: 18.wp,
              color: isFree ? Colors.green : (isNoRefund ? Colors.red : Colors.grey.shade500),
            ),
          ),
          SizedBox(width: 12.wp),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: isNoRefund ? Colors.red : Colors.black87,
                  ),
                ),
                SizedBox(height: 4.hp),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
