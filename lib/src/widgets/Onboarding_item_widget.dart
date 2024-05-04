
import 'package:flutter/material.dart';

import '../Models/Onboarding.Model.dart';

class OnboardingItemWidget extends StatelessWidget {
  final OnboardingItem onboardingItem;

  OnboardingItemWidget({required this.onboardingItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            onboardingItem.imagePath,
            fit: BoxFit.cover,
            height: 200.0,
          ),
          SizedBox(height: 16.0),
          Text(
            onboardingItem.title,
            style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold,
             color: Colors.white),
          ),
          SizedBox(height: 16.0),
          Text(
            onboardingItem.description,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 17.0,
            color: Colors.white),
          ),
        ],
      ),
    );
  }
}