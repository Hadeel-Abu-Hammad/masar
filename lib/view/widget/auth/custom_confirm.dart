import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_terms_and_conditions.dart';

class CustomConfirm extends StatelessWidget {
  const CustomConfirm({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 33),
      child: Text(AppTermsAndConditions.termsAndConditions, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall,),
    );
  }
}
