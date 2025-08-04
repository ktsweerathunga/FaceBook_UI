import 'package:flutter/material.dart';

class CustomIcon extends StatelessWidget {
  final String imagePath;
  const CustomIcon({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(6),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: Colors.grey.shade500,
      ),
      child: Image.asset(
        imagePath, 
        height: 24, 
        width: 24, 
        fit: BoxFit.cover));
  }
}