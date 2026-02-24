import 'package:flutter/material.dart';

class OnBoardingMaterialButton extends StatefulWidget {
  const OnBoardingMaterialButton({required this.onPressed,required this.color,required this.padding,required this.child,super.key});

  final void Function() onPressed;
  final Color color;
  final EdgeInsetsGeometry padding;
  final Widget child;

  @override
  State<OnBoardingMaterialButton> createState() => _OnBoardingMaterialButtonState();
}

class _OnBoardingMaterialButtonState extends State<OnBoardingMaterialButton> {

  late double screenWidth = MediaQuery.of(context).size.width;
  late double screenHeight = MediaQuery.of(context).size.height;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.padding,
      child: MaterialButton(
        height: screenHeight*0.07,
        minWidth: screenWidth*0.90,
        elevation: 7,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(40)),
        ),
        onPressed: widget.onPressed,
        color: widget.color,
        child: widget.child,
      ),
    );
  }
}
