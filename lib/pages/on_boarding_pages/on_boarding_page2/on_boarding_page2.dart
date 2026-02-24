import 'dart:ui';
import '../dot_indicator.dart';
import 'package:flutter/material.dart';
import '../on_boarding_page3/on_boarding_page3.dart';
import '../on_boarding_material_button.dart';
import '../skip_button.dart';

class OnBoardingPage2 extends StatefulWidget {
  const OnBoardingPage2({super.key});

  @override
  State<OnBoardingPage2> createState() => _OnBoardingPage2State();
}

class _OnBoardingPage2State extends State<OnBoardingPage2> {
  late double screenWidth = MediaQuery.of(context).size.width;
  late double screenHeight = MediaQuery.of(context).size.height;
  int currentIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Container(
              color: Colors.grey,
              child: Padding(
                padding: EdgeInsets.only(top: screenHeight * 0.05),
                child: Image.asset(
                  "images/on_boarding2_image.png",
                  alignment: Alignment.centerLeft,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Container(color: Colors.black.withOpacity(0.5)),
          ),
          DotIndicator(currentIndex: currentIndex),
          SkipButton(),
          Padding(
            padding: EdgeInsets.only(
              left: screenWidth * 0.04,
              top: screenHeight * 0.15,
            ),
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "Book your car in minutes...",
                  style: TextStyle(
                    fontSize: screenWidth * 0.068,
                    fontWeight: FontWeight.bold,
                    color: Colors.white70,
                  ),
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Compare",
                        style: TextStyle(
                          fontSize: screenWidth * 0.042,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      TextSpan(
                        text: " ,",
                        style: TextStyle(
                          fontSize: screenWidth * 0.042,
                          fontWeight: FontWeight.bold,
                          color: Colors.white70,
                        ),
                      ),
                      TextSpan(
                        text: " choose ",
                        style: TextStyle(
                          fontSize: screenWidth * 0.042,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      TextSpan(
                        text: ",",
                        style: TextStyle(
                          fontSize: screenWidth * 0.042,
                          fontWeight: FontWeight.bold,
                          color: Colors.white70,
                        ),
                      ),
                      TextSpan(
                        text: "  and ",
                        style: TextStyle(
                          fontSize: screenWidth * 0.042,
                          color: Colors.white70,
                        ),
                      ),
                      TextSpan(
                        text: " book ",
                        style: TextStyle(
                          fontSize: screenWidth * 0.042,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      TextSpan(
                        text: " your car",
                        style: TextStyle(
                          fontSize: screenWidth * 0.042,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  "in just a few taps",
                  style: TextStyle(
                    fontSize: screenWidth * 0.042,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: OnBoardingMaterialButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => OnBoardingPage3()),
                );
              },
              color: Colors.white70,
              padding: EdgeInsets.only(bottom: screenHeight * 0.08),
              child: Text(
                "Next",
                style: TextStyle(
                  fontSize: screenWidth * 0.06,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

