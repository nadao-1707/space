import 'package:flutter/material.dart';
import 'package:space/details_screen.dart';
import 'package:space/home_screen.dart';
import 'package:space/onboarding_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: OnboardingScreen.routeName,
      routes:{
        OnboardingScreen.routeName:(context0)=>OnboardingScreen(),
        HomeScreen.routeName:(context)=>HomeScreen(),
        DetailsScreen.routeName:(context)=>DetailsScreen(),
      },
    );
  }
}
