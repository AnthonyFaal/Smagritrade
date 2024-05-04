import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Loading extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Center(
        child: SpinKitChasingDots(
          color: Color.fromARGB(255, 154, 154, 154),
          size: 50.0,
          duration: Duration(milliseconds: 1200),
          
        ),
      ),
    );
  }
}