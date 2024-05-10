import 'package:client/src/shared/constants.dart';
import 'package:flutter/material.dart';
import '../../models/Onboarding.Model.dart';
import '../../widgets/Onboarding_item_widget.dart';

class OnboardingPage extends StatefulWidget {
  @override
  _OnboardingPageState createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  final List<OnboardingItem> onboardingItems = [
    OnboardingItem(
      imagePath: 'assets/images/onboarding/Frame1.png',
      title: 'Easy way to manage your weather',
      description: 'Farmers can track and manage weather data, irrigation schedules',
    ),
    OnboardingItem(
      imagePath: 'assets/images/onboarding/Frame2.png',
      title: 'Easy way to manage and track your crops',
      description: 'Farmers can track information about their crops such as planting and harvesting dates.',
    ),
    OnboardingItem(
      imagePath: 'assets/images/onboarding/Frame3.png',
      title: 'Easy way to manage your crop formation',
      description: 'Farmers can track soil nutrient levels to ensure their crops are getting the nutrients they need.',
    ),
  ];

  double currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        currentPage = _pageController.page!;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                PageView.builder(
                  controller: _pageController,
                  itemCount: onboardingItems.length,
                  itemBuilder: (BuildContext context, int index) {
                    return OnboardingItemWidget(onboardingItem: onboardingItems[index]);
                  },
                ),
                Positioned(
                  bottom: 16.0,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      onboardingItems.length,
                      (index) => buildDotIndicator(index),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              alignment: Alignment.bottomRight,
              padding: EdgeInsets.only(right: 20.0, bottom: 20.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.pushReplacementNamed(context, '/register');
                },
                child: CircleAvatar(
                  backgroundColor: Color.fromARGB(255, 19, 68, 32),
                  radius: 25,
                  child: Icon(
                    Icons.arrow_forward,
                    size: 40.0,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDotIndicator(int index) {
    double dotSize = 10.0;
    double selectedDotHeight = 10.0;
    double selectedDotWidth = 25.0;
    double selectedDotRadius = 8.0;
    Color dotColor = Colors.white;
    Color selectedDotColor = Color.fromARGB(255, 206, 194, 87);

    return AnimatedContainer(
      duration: Duration(milliseconds: 500),
      margin: EdgeInsets.symmetric(horizontal: 4.0),
      height: currentPage.round() == index ? selectedDotHeight : dotSize,
      width: currentPage.round() == index ? selectedDotWidth : dotSize,
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(
          currentPage.round() == index ? selectedDotRadius : dotSize / 2),
        color: currentPage.round() == index ? selectedDotColor : dotColor,
        border: currentPage.round() == index ? Border.all(width: 0) : null,
      ),
    );
  }
}
