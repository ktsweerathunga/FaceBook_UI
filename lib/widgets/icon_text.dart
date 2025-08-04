import 'package:flutter/material.dart';

class IconText extends StatelessWidget {

  final String imagePath;
  final String title;

  const IconText({super.key, required this.imagePath, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color.fromARGB(241, 224, 224, 224)),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    Image.asset(imagePath, height: 30, width: 30),
                    SizedBox(width: 8),
                    Text(title, style: TextStyle(fontSize: 16,)),
                  ],
                ),
            );
  }
}