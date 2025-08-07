import 'package:fb_ui/widgets/custom_button_under_profileimage.dart';
import 'package:fb_ui/widgets/custom_user_info.dart';
import 'package:flutter/material.dart';
import 'package:fb_ui/repo/post_repository.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {

    List<Country> countryList = []; // Get the list of posts from the repository>

    @override
  void initState() {
    setState(() {
      countryList = CountryRepository.getCountries();
    });
  }

  @override
  Widget build(BuildContext context) {

    Size size = MediaQuery.of(context).size;
    // Use MediaQuery to get the screen size

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              // get the disappearing profile image back
              clipBehavior: Clip.none,
              children: [
                // bg image for the top of the bg
                Image.asset('assets/profile_background.jpg', fit: BoxFit.cover, height: size.height * .25, width: double.infinity), // give fit: BoxFit.fill -> if needed  
                Positioned(
                  bottom: -150,
                  top: 50,
                  left: MediaQuery.of(context).size.width / 2 - 50, // Center the profile image
                  child: Image.asset(
                    'assets/profile_image.png',
                    height: 100,
                    width: 100,
                  ),)
              ],
            ),
            SizedBox(height: size.height * .1), // Space for the profile image
            Text('John Doe' , style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
            Text('Videographer | Photographer' , style: TextStyle(fontSize: 12, color: Colors.grey)),
            SizedBox(height: size.height * .02), // Space between text and buttons
            Row(
              children: [
                CustomButton(
                  bgColor: Colors.blue, 
                  textColor: Colors.white, 
                  text: 'Messanger',),
                SizedBox(width: size.width * .05), // Space between buttons
                CustomButton(
                  bgColor: Colors.white, 
                  textColor: Colors.blue, 
                  text: 'Friends',)
              ],
            ),
            UserInfo(
              icon: Icons.location_on, 
              text: 'New York, USA',),
            UserInfo(
              icon: Icons.work, 
              text: 'Videographer at XYZ Studio',),
            UserInfo(
              icon: Icons.email, 
              text: 'vHwQF@example.com',),
            SizedBox(
              height: size.height * .15, // Space between user info and countries
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: countryList.length,
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    margin: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Image.asset(countryList[index].imageUrl, height: 50, width: 50),
                        SizedBox(height: 8),
                        Text(countryList[index].name, 
                          style: TextStyle(fontSize: 12, color: Colors.black87), 
                          overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Friends',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold , color: Colors.grey),
                textAlign: TextAlign.start,),
            ),
            SizedBox(
              height: size.height * .15, // Space for the horizontal list of countries
              child: Stack(
                children: List.generate(
                  countryList.length, 
                  (index){
                    double leftPosition = index * 50.0; // Adjust the spacing between items
                    return Positioned(
                      left: leftPosition,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.grey.shade300, width: 1),
                        ),
                        child: Column(
                          children: [
                            // CircleAvatar(
                            //   radius: 30,
                            //   backgroundImage: AssetImage(countryList[index].imageUrl),
                            //   child: Text(countryList[index].name[0], style: TextStyle(color: Colors.white)),
                            // ),
                            Image.asset(countryList[index].imageUrl, height: 80, width: 80,),
                          ],
                        ),
                      ),
                    ); 
                  })
                ,
              ),
            )
          ],
        ),
      ),
    );
  }
}