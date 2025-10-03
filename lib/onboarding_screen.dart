import 'package:flutter/material.dart';
import 'package:space/home_screen.dart';

class OnboardingScreen extends StatelessWidget {
  static const String routeName = "onboarding";
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        alignment: AlignmentDirectional.centerStart,
        color: Colors.black,
        child: SizedBox.expand(
          child: Stack(
            alignment: AlignmentDirectional.centerStart,
            children: [
              Image.asset("assets/images/onboarding.png"),
              Container(
                width: 265,
                padding: EdgeInsets.all(16),
                child: Text(
                  "Explore The Universe",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 48,
                    color: Colors.white,
                  ),
                ),
              ),
              Positioned(
                bottom: 22,
                left: 16,
                right: 16,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 18,horizontal: 22),
                    backgroundColor: Color(0XFFEE403D),
                    alignment: AlignmentDirectional.centerStart,
                  ),
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, HomeScreen.routeName);
                  },
                  child: Row(
                    children: [
                      Text(
                        "Explore",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                      Spacer(),
                      Icon(Icons.arrow_forward_rounded,color: Colors.white,size: 25,)
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
