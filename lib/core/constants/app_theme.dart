import 'app_fontsize.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:masar/core/constants/app_colors.dart';

ThemeData themeEnglish = ThemeData(
  fontFamily: GoogleFonts.k2d().fontFamily,
  textTheme: TextTheme(
    displayLarge: GoogleFonts.k2d(
      height: 1.4,
      color: AppColors.black,
      fontWeight: FontWeight.w600,
      fontSize: AppFontsize.displayLarge,
    ),
    titleLarge: GoogleFonts.k2d(
      height: 1.4,
      color: AppColors.black,
      fontWeight: FontWeight.bold,
      fontSize: AppFontsize.titleLarge,
    ), // title
    titleMedium: GoogleFonts.k2d(
      height: 1.4,
      color: AppColors.gray,
      fontWeight: FontWeight.bold,
      fontSize: AppFontsize.titleMedium,
    ),
    bodyLarge: GoogleFonts.actor(
      height: 1.7,
      color: AppColors.gray,
      fontWeight: FontWeight.bold,
      fontSize: AppFontsize.bodyLarge,
    ),  // body
    bodySmall: GoogleFonts.actor(
      height: 1.7,
      color: AppColors.gray,
      fontWeight: FontWeight.bold,
      fontSize: AppFontsize.bodySmall,
    ),
    labelLarge: GoogleFonts.actor(
      color: AppColors.white,
      fontWeight: FontWeight.bold,
      fontSize: AppFontsize.labelLarge,
    ),  // body

  ),
);


ThemeData themeArabic = ThemeData(
  fontFamily: GoogleFonts.cairo().fontFamily,
  textTheme: TextTheme(
    displayLarge: GoogleFonts.cairo(
      height: 1.4,
      color: AppColors.black,
      fontWeight: FontWeight.w600,
      fontSize: AppFontsize.displayLarge,
    ),
    titleLarge: GoogleFonts.cairo(
      height: 1.4,
      color: AppColors.black,
      fontWeight: FontWeight.bold,
      fontSize: AppFontsize.titleLarge,
    ), // title
    titleMedium: GoogleFonts.cairo(
      height: 1.4,
      color: AppColors.gray,
      fontWeight: FontWeight.bold,
      fontSize: AppFontsize.titleMedium,
    ),
    bodyLarge: GoogleFonts.cairo(
      height: 1.7,
      color: AppColors.gray,
      fontWeight: FontWeight.bold,
      fontSize: AppFontsize.bodyLarge,
    ),  // body
    bodySmall: GoogleFonts.cairo(
      height: 1.7,
      color: AppColors.gray,
      fontWeight: FontWeight.bold,
      fontSize: AppFontsize.bodySmall,
    ),
    labelLarge: GoogleFonts.cairo(
      color: AppColors.white,
      fontWeight: FontWeight.bold,
      fontSize: AppFontsize.labelLarge,
    ),  // body

  )
);