import 'package:fb_ui/home.dart';
import 'package:flutter/material.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  const CustomBottomNavigationBar({super.key});

  @override
  State<CustomBottomNavigationBar> createState() => _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {

  final List<Widget> screens = [
    HomeScreen(),
    Container(),
    Container(),
    Container(),
    Container(),
  ];
  int currentPageIndex = 0; 
  final List<IconData> icons = [
    Icons.home,
    Icons.search,
    Icons.notifications,
    Icons.message,
    Icons.person,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentPageIndex], // Display the first screen by default
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          setState(() {
            currentPageIndex = value; // Update the current screen based on the tapped index
          });
        },
        items: [
          BottomNavigationBarItem(icon: Image.asset('assets/icons/home_icon.png'), label: 'Home'),
          BottomNavigationBarItem(icon: Image.asset('assets/icons/search_icon.png'), label: 'Search'),
          BottomNavigationBarItem(icon: Image.asset('assets/icons/notification_icon.png'), label: 'Notifications'),
          BottomNavigationBarItem(icon: Image.asset('assets/icons/message_icon.png'), label: 'Messages'),
          BottomNavigationBarItem(icon: Image.asset('assets/icons/profile_icon.png'), label: 'Profile'),
        ]     
      ),
    );
    
    
    // return Scaffold(
    //   body: screens[currentPageIndex], // Display the first screen by default
    //   bottomNavigationBar: BottomNavigationBar(
    //     items: List.generate(icons.length, (index) {
    //       return BottomNavigationBarItem(
    //         icon: Icon(icons[index]),
    //         label: '',
    //       );
    //     }),
    //     currentIndex: 0, // Set the initial index
    //     onTap: (index) {
    //       setState(() {
    //         // Update the current screen based on the tapped index
    //         // This is where you would change the screen displayed in the body
    //       });
    //     },
    //   ),
    // );
  }
}