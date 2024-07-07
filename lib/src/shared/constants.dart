 import 'package:flutter/material.dart';

 Color hexToColor(String code) {
  return Color(int.parse(code.substring(1, 7), radix: 16) + 0xFF000000);
}
//hexToColor( "#FE8A8A33")

const Color primaryColor = Color(0xFF046403);
const Color onboardingbacground= Color(0xFFFBF6F6);
const Color background_color= Color.fromARGB(255, 235, 245, 244);
const Color textcolor=Color.fromARGB(255, 252, 248, 248);


const contTitle = TextStyle(
  fontWeight: FontWeight.bold,
);
const contPercentage = TextStyle(
  fontWeight: FontWeight.bold,
  fontSize: 19,
);