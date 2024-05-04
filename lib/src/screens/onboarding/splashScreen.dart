import 'dart:async';
import 'package:client/src/screens/onboarding/oboarding.page.dart';
import 'package:client/src/shared/constants.dart';
import 'package:flutter/material.dart';

class SplashScreenOne extends StatefulWidget {
  @override
  _SplashScreenOneState createState() => _SplashScreenOneState();
}

class _SplashScreenOneState extends State<SplashScreenOne> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SplashScreenTwo()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: onboardingbacground,
      body: Center(
        child:Text("247 SMAGRITRADE",
        style: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 25
        ),),),
    );
  
  }
}

class SplashScreenTwo extends StatefulWidget {
  @override
  _SplashScreenTwoState createState() => _SplashScreenTwoState();
}

class _SplashScreenTwoState extends State<SplashScreenTwo> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnboardingPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return 
   Scaffold(
      backgroundColor: onboardingbacground,
      body: Center(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("247 SMAGRITRADE",
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 25
            ),),
            SizedBox(height: 5,),
            Text("Unlock your market. Trade 24/7",
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 18
            ),),

          ],
        ),),
    );}
}
