import 'package:flutter/material.dart';

class UserInfo extends StatelessWidget {
  const UserInfo({super.key, required this.icon, required this.text});

  @override

  final IconData icon;
  final String text;

  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          // // ignore: unnecessary_null_comparison
          // icon != null
          //     ? Icon(icon, size: 20, color: Colors.grey)
          //     : const SizedBox.shrink(), // Use SizedBox.shrink() if icon is null
          // // ignore: unnecessary_null_comparison
          // text != null 
          //     ? Text(text, style: const TextStyle(fontSize: 16, color: Colors.grey)),
          Icon(icon , color: Colors.grey),
          SizedBox(width: 15), // Add space between icon and text
          Text(text , style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}