import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';

class CustomPhoneField extends StatelessWidget {
  final String? Function(String?)? valid;
  final Function(PhoneNumber)?  onInputChanged;
  final PhoneNumber? initCountry;
  final TextEditingController textController;
  final IconData? icon;
  final Function()? onTapIcon;

  const CustomPhoneField({
    super.key,
    required this.initCountry,
    required this.textController,
    required this.icon,
    this.onInputChanged,
    this.onTapIcon,
    this.valid,
  });

  @override
  Widget build(BuildContext context) {
    return InternationalPhoneNumberInput(
      validator: valid,
      textAlignVertical: TextAlignVertical.center,
      searchBoxDecoration: InputDecoration(
        hintText: "Search by country name or dial code",
        hintStyle: Theme.of(context).textTheme.bodySmall,
        border: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.gray),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.gray, width: 1.5),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.gray, width: 1.5),
        ),
        errorBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.red, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.red, width: 1.5),
        ),
      ),
      textStyle: Theme.of(context).textTheme.bodySmall!.copyWith(
        fontFamily: GoogleFonts.inter().fontFamily,
        fontSize: 18,
        letterSpacing: 4,
        color: AppColors.black,
      ),
      selectorTextStyle: Theme.of(context).textTheme.bodySmall!.copyWith(
        fontFamily: GoogleFonts.inter().fontFamily,
      ),
      onInputChanged: onInputChanged,
      onInputValidated: (bool value) {},
      selectorConfig: SelectorConfig(
        selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
        setSelectorButtonAsPrefixIcon: true,
        leadingPadding: 22,
        showFlags: false,
        trailingSpace: false,
        useEmoji: false,
      ),
      autoValidateMode: AutovalidateMode.disabled,
      initialValue: initCountry,
      textFieldController: textController,
      formatInput: true,
      keyboardType: TextInputType.phone,
      cursorColor: AppColors.gray,
      textAlign: TextAlign.start,
      inputDecoration: InputDecoration(
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: EdgeInsets.symmetric(horizontal: 30),
        labelText: "Phone Number",
        labelStyle: Theme.of(context).textTheme.bodySmall,
        hintText: "Enter your phone number",
        hintStyle: Theme.of(context).textTheme.bodySmall!.copyWith(
            fontFamily: GoogleFonts.cairo().fontFamily,
        ),
        suffixIcon: Padding(
          padding: const EdgeInsets.all(17),
          child: InkWell(
            onTap: onTapIcon,
            child: Icon(icon, color: AppColors.orange),
          ),
        ),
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
      ),
    );
  }
}
