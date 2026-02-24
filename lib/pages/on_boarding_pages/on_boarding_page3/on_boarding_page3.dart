import 'dart:ui';
import '../skip_button.dart';
import '../dot_indicator.dart';
import 'package:flutter/material.dart';
import '../on_boarding_material_button.dart';
import 'package:masar/pages/home_page/home_page.dart';


class OnBoardingPage3 extends StatefulWidget {
  const OnBoardingPage3({super.key});

  @override
  State<OnBoardingPage3> createState() => _OnBoardingPage3State();
}

class _OnBoardingPage3State extends State<OnBoardingPage3> {

  late double screenWidth = MediaQuery.of(context).size.width;
  late double screenHeight = MediaQuery.of(context).size.height;
  int currentIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Image.asset(
              "images/on_boarding3_image.JPG",
              fit: BoxFit.cover,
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
              top: screenHeight * 0.15,),
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "Your car, delivered to you ",
                  style: TextStyle(
                    fontSize: screenWidth*0.066,
                    fontWeight: FontWeight.bold,
                    color: Colors.white70,
                  ),
                ),
                Text(
                  "wherever you are.",
                  style: TextStyle(
                    fontSize: screenWidth*0.066,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "Safe delivery tailored to your location",
                  style: TextStyle(fontSize: screenWidth*0.042,
                  color: Colors.white70),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: OnBoardingMaterialButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => HomePage()),
                );
              },
              color: Colors.white70,
              padding: EdgeInsets.only(bottom: screenHeight*0.08),
              child: Text(
                "Let's Go",
                style: TextStyle(fontSize: screenWidth*0.06, fontWeight: FontWeight.bold, color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
