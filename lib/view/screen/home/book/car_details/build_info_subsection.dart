import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_size.dart';

class BuildInfoSubsection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<String> content;

  const BuildInfoSubsection({
    super.key,
    required this.title,
    required this.icon,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18.wp, color: Colors.grey.shade700),
            SizedBox(width: 8.wp),
            Text(
              title,
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        SizedBox(height: 12.hp),
        ...content
            .map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: TextStyle(fontSize: 14.sp)),
                    Expanded(
                      child: Text(
                        item,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: Colors.grey.shade700,
                          height: 1.3.hp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ],
    );
  }
}
