import 'package:fb_ui/widgets/custom_icon.dart';
import 'package:fb_ui/widgets/icon_text.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Image.asset('assets/logo.png', height: 40),
        actions: [
          CustomIcon(imagePath: 'assets/icons/search_icon.png'),
          CustomIcon(imagePath: 'assets/icons/bell_icon.png'),
          CustomIcon(imagePath: 'assets/icons/massenger.png'),
        ],
      ),
      body: Column(
        children:[
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'What is in your mind?',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                //border: InputBorder.none,
                filled: true,
                fillColor: Colors.grey.shade200,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
            IconText(
              imagePath: 'assets/icons/camera-181.png', 
              title: 'Photo/Video'),
            IconText(
              imagePath: 'assets/icons/video-call.jpg', 
              title: 'Live video'),
            IconText(
              imagePath: 'assets/icons/check_in.png', 
              title: 'Ckeck in'),
          ],),
          ListView.builder(
            itemBuilder: (context, index) {
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: AssetImage('assets/user${index + 1}.jpg'),
                ),
                title: Text('User ${index + 1}'),
                subtitle: Text('This is a sample post content for user ${index + 1}.'),
              );
            },)
        ]
      ),
    );
  }
}