import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';

class CustomTextButton extends StatelessWidget {
  final void Function()? onpressed;
  final String textLabel;

  const CustomTextButton({
    super.key,
    required this.onpressed,
    required this.textLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: onpressed,
        style: ButtonStyle(alignment: Alignment.centerRight),
        child: Text(
          textLabel,
          style: Theme.of(
            context,
          ).textTheme.bodySmall!.copyWith(decoration: TextDecoration.underline, color: AppColors.orange, decorationColor: AppColors.orange),
        ),
      ),
    );
  }
}
