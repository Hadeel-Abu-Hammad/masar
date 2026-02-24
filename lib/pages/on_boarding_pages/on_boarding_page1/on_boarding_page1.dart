import 'dart:ui';
import 'package:flutter/material.dart';
import '../on_boarding_page2/on_boarding_page2.dart';
import 'package:masar/pages/on_boarding_pages/skip_button.dart';
import 'package:masar/pages/on_boarding_pages/dot_indicator.dart';
import 'package:masar/pages/on_boarding_pages/on_boarding_material_button.dart';

class OnBoardingPage1 extends StatefulWidget {
  const OnBoardingPage1({super.key});

  @override
  State<OnBoardingPage1> createState() => _OnBoardingPage1State();
}

class _OnBoardingPage1State extends State<OnBoardingPage1> {

  late double screenWidth = MediaQuery.of(context).size.width;
  late double screenHeight = MediaQuery.of(context).size.height;
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.only(top: screenHeight*0.12),
              child: Image.asset(
                "images/on_boarding1_image.png",
                fit: BoxFit.cover,
              ),
            ),
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
            child: Container(color: Colors.black.withOpacity(0.6)),
          ),
          DotIndicator(currentIndex: currentIndex),
          SkipButton(),
          Padding(
            padding: EdgeInsets.only(
                left: screenWidth*0.04,
                top: screenHeight * 0.15),
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "The smarter way to rent cars",
                  style: TextStyle(
                    fontSize: screenWidth*0.064,
                    fontWeight: FontWeight.bold,
                    color: Colors.white70,
                  ),
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "in  ",
                        style: TextStyle(
                          fontSize: screenWidth*0.064,
                          fontWeight: FontWeight.bold,
                          color: Colors.white70,
                        ),
                      ),
                      TextSpan(
                        text: "JORDAN... ",
                        style: TextStyle(
                          fontSize: screenWidth*0.089,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  "All car rentals in Jordan,  just in one place",
                  style: TextStyle(fontSize: screenWidth*0.041, color: Colors.white70),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: OnBoardingMaterialButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => OnBoardingPage2()));
              },
              color: Colors.white70,
              padding: EdgeInsets.only(bottom: screenHeight*0.08),
              child: Text(
                "Next",
                style: TextStyle(fontSize: screenWidth*0.06, fontWeight: FontWeight.bold, color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
