import 'package:fb_ui/repo/post_repository.dart';
import 'package:fb_ui/widgets/custom_icon.dart';
import 'package:fb_ui/widgets/icon_text.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  late List<Story> userStories=[];
  late List<PostData> postData=[];

  void getDataFromRepo() {
    setState(() {
      userStories = StoryRepository.getStories();
      postData = PostRepository.getPosts();
    });
  }

  @override
  void initState() {
    getDataFromRepo();
  }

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
          SizedBox(height: 15,),
          //to give a fix use -> use SizedBox
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: userStories.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.all(6.0),
                  child: Column(
                    children: [
                      // can replace with sizedbox instead of this container if wants to
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: userStories[index].isOwnStory 
                              ? Colors.blue 
                              : Colors.grey.shade300,
                            width: 2,
                          ),
                        ),
                        child: Image.asset(
                          userStories[index].imagePath, 
                          fit: BoxFit.cover),
                      ),
                      SizedBox(height: 5),
                      Text(userStories[index].userName, 
                        style: TextStyle(fontSize: 12 , color: Colors.black87), 
                        // to avoid overflow - this was additional
                        overflow: TextOverflow.ellipsis),
                    ],
                  ),
                );
              },),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: postData.length,
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  // additional decorations
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: Offset(0, 3), // changes position of shadow
                      ),
                    ],
                  ),
                  margin: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      ListTile(
                        leading: CircleAvatar(
                          backgroundImage: AssetImage(postData[index].avatarImagePath),
                        ),
                        title: Text(postData[index].userName),
                        subtitle: Text(
                          postData[index].timeAgo , 
                          style: TextStyle(fontSize: 10, color: Colors.grey)),
                        trailing: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(5.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                shape: BoxShape.circle,
                                color: Colors.grey.shade200,
                              ),
                              child: Icon(
                                Icons.star, color: Colors.blue)),
                            SizedBox(width: 5),
                            Container(
                              padding: const EdgeInsets.all(5.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                shape: BoxShape.circle,
                                color: Colors.grey.shade200,
                              ),
                              child: Icon(
                                Icons.more_horiz, 
                                color: Colors.blue)),
                          ],
                        ),
                      ),
                      // adding post content and image
                      if (postData[index].postContent.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(postData[index].postContent),
                        ),
                      SizedBox(height: 5),
                      if (postData[index].postImagePath.isNotEmpty)
                        Image.asset(postData[index].postImagePath),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.thumb_up, color: Colors.blue, size: 16),
                              SizedBox(width: 4),
                              Text('${postData[index].comments} Comments'),
                            ],
                          ),
                          Row(
                            children: [
                              Icon(Icons.share, color: Colors.green, size: 16),
                              SizedBox(width: 4),
                              Text('${postData[index].shares} Shares'),
                            ],
                          ),
                        ],
                      ),
                    ],)
                );
              },
            ),
          ),
        ]
      ),
    );
  }
}