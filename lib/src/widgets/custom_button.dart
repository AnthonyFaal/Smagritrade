import 'package:client/src/shared/constants.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const CustomButton({
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(text,
      style:  TextStyle(
                     color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600
                    ),),
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        padding: EdgeInsetsDirectional.symmetric(vertical: 15, horizontal: MediaQuery.of(context).size.height*0.15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                
                    ),
                    
      ),
    );
  }
}