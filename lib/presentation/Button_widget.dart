import 'package:flutter/material.dart';
import 'package:flutter_test_/core/colors.dart';

class Button_Widget extends StatelessWidget {
  final String title;
  final VoidCallback? onPressed; 

  const Button_Widget({
    super.key,
    required this.title,
    this.onPressed, 
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: kblack,
      ),
      onPressed: onPressed, 
      child: Center(
        child: Text(
          title,
          style: TextStyle(color: kwite, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
