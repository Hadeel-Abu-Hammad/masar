import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:masar/core/constants/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? textFormControl;
  final String? Function(String?)? valid;
  final String? label;
  final String? hint;
  final IconData? icon;
  final Function()? onTapIcon;
  final bool obscure;
  final bool isNumber;

  const CustomTextField({
    super.key,
    this.onTapIcon,
    required this.textFormControl,
    required this.valid,
    required this.label,
    required this.hint,
    required this.icon,
    required this.obscure,
    required this.isNumber,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: valid,
      controller: textFormControl,
      // autofocus: true,
      style: Theme.of(context).textTheme.bodySmall!.copyWith(fontFamily: GoogleFonts.inter().fontFamily,color: AppColors.black, fontSize: 16),
      cursorColor: AppColors.gray,
      decoration: InputDecoration(
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: EdgeInsets.symmetric(horizontal: 30),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: AppColors.gray),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: AppColors.gray, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: AppColors.gray, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: AppColors.red, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: AppColors.red, width: 1.5),
        ),

        labelText: label,
        labelStyle: Theme.of(context).textTheme.bodySmall,
        hintText: hint,
        hintStyle: Theme.of(context).textTheme.bodySmall,
        suffixIcon: Padding(
          padding: const EdgeInsets.all(17),
          child: InkWell(
            onTap: onTapIcon,
            child: Icon(icon, color: AppColors.orange),
          ),
        ),
      ),
      textAlign: TextAlign.start,
      obscureText: obscure,
      keyboardType: isNumber
          ? TextInputType.numberWithOptions(decimal: true)
          : TextInputType.text,
    );
  }
}
