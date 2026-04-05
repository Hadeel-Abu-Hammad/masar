import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';

class CustomButtoNavigBar extends StatelessWidget {
  final void Function()? onPressed;
  final IconData icon;
  final bool active;

  const CustomButtoNavigBar({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        active ? Positioned(
          top: -11.5,
          left: 0,
          right: 0,
          child: Container(
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.black,
              borderRadius: BorderRadius.only(bottomRight: Radius.circular(4), bottomLeft: Radius.circular(4)),
            ),
          ),)
        : SizedBox.shrink(),
        IconButton(
          padding: EdgeInsets.only(bottom: 0),
          iconSize: 27,
          onPressed: onPressed,
          icon: Icon(icon, color: active ? AppColors.black : AppColors.gray),
        ),
      ],
    );
  }
}
