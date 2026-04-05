import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:masar/core/constants/app_colors.dart';

class CustomTitleAuth extends StatelessWidget {
  final String title;
  final String subtitle1;
  final String subtitle2;

  const CustomTitleAuth({
    super.key,
    required this.title,
    required this.subtitle1,
    required this.subtitle2,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
            title,
            style: Theme.of(context).textTheme.displayLarge),
        SizedBox(height: 15),
        Text(
          subtitle1,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(fontFamily: GoogleFonts.inter().fontFamily, color: AppColors.BGBlack.withOpacity(0.4)),
        ),
        SizedBox(height: 8),
        Text(
          subtitle2,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(fontFamily: GoogleFonts.inter().fontFamily, color: AppColors.BGBlack.withOpacity(0.4)),
        ),
      ],
    );
  }
}
