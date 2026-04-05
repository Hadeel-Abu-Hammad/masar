import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_size.dart';

class BuildSpecChip extends StatelessWidget {

  final IconData icon;
  final String label;

  const BuildSpecChip({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.wp, vertical: 6.hp),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14.wp, color: Colors.grey.shade600),
          SizedBox(width: 6.wp),
          Text(
            label,
            style: TextStyle(
              fontSize: 12.wp,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
