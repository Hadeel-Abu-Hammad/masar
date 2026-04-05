import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';

class CustomListtileHome extends StatelessWidget {

  final String? title;
  final String? subtitle;
  final String? trailing;
  final Function()? onTap;

  const CustomListtileHome({super.key, this.title, this.subtitle, this.trailing, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 7.wp),
      title: Text(title!, style: Theme.of(context).textTheme.titleLarge,),
      subtitle: Text(subtitle!, style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.gray),),
      trailing: InkWell(
        onTap: onTap,
        child: Text(trailing!, style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 14.sp, color: AppColors.gray),),
      ),
    )
    ;
  }
}
