import 'package:flutter/material.dart';

class DotIndicator extends StatefulWidget {
  DotIndicator({required this.currentIndex,super.key});

  final int currentIndex;

  @override
  State<DotIndicator> createState() => _DotIndicatorState();
}

class _DotIndicatorState extends State<DotIndicator> {

  late double screenWidth = MediaQuery.of(context).size.width;
  late double screenHeight = MediaQuery.of(context).size.height;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: screenHeight*0.097),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(3, (index) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: screenHeight*0.005,
            width: index == widget.currentIndex ? screenWidth*0.22 : screenWidth*0.11,
            margin: EdgeInsets.symmetric(horizontal: screenWidth*0.008),
            decoration: BoxDecoration(
              color: index == widget.currentIndex
                  ? Colors.black
                  : Colors.white70,
              borderRadius: BorderRadius.circular(4),
            ),
          );
         }
        ),
      ),
    );
  }
}
