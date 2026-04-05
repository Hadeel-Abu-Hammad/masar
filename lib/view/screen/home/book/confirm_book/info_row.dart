import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';

class InfoRow extends StatelessWidget {

  final IconData icon;
  final String title;
  final String location;
  final String date;

  const InfoRow({super.key, required this.icon, required this.title, required this.location, required this.date,});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, size: 18.wp, color: AppColors.orange),
            SizedBox(width: 12.wp),
            Text(title, style: Theme.of(context).textTheme.bodyMedium),
            SizedBox(width: 10.wp),
            Text(location, style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w600),
            )
          ],
        ),
        SizedBox(height: 7,),
        Text(date, style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.gray)),
      ],
    );
  }
}
