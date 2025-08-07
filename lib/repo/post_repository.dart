class PostRepository {
  // define postDataList as a static field to make it globally accessible
  static final List<PostData> postDataList = [
    PostData(
      userName: 'John Doe',
      timeAgo: '5 minutes ago',
      avatarImagePath: 'assets/images/user1.jpg',
      postContent: 'Enjoying a beautiful day at the beach!',
      postImagePath: 'assets/images/post1.jpg',
      comments: '1.4k Comments',
      shares: '500 Shares',
      isLiked: true,
    ),
    PostData(
      userName: 'Jane Smith',
      timeAgo: '10 minutes ago',
      avatarImagePath: 'assets/images/user2.jpg',
      postContent: 'Just had a great lunch with friends!',
      postImagePath: 'assets/images/post2.jpg',
      comments: '800 Comments',
      shares: '300 Shares',
      isLiked: false,
    ),
    PostData(
      userName: 'Bob Johnson',
      timeAgo: '2 hours ago',
      avatarImagePath: 'assets/images/user3.jpg',
      postContent: 'Exploring a new city with my family!',
      postImagePath: 'assets/images/post3.jpg',
      comments: '2.5k Comments',
      shares: '1.2k Shares',
      isLiked: true,
    ),
    PostData(
      userName: 'Alice Brown',
      timeAgo: '1 day ago',
      avatarImagePath: 'assets/images/user4.jpg',
      postContent: 'Had a wonderful time at the concert last night!',
      postImagePath: 'assets/images/post4.jpg',
      comments: '3.2k Comments',
      shares: '1k Shares',
      isLiked: false,
    ),
    PostData(
      userName: 'Charlie Green',
      timeAgo: '3 days ago',
      avatarImagePath: 'assets/images/user5.jpg',
      postContent: 'Just finished reading a great book!',
      postImagePath: 'assets/images/post5.jpg',
      comments: '600 Comments',
      shares: '200 Shares',
      isLiked: true,
    ),
    PostData(
      userName: 'Emily White',
      timeAgo: '1 week ago',
      avatarImagePath: 'assets/images/user6.jpg',
      postContent: 'Celebrating my birthday with friends and family!',
      postImagePath: 'assets/images/post6.jpg',
      comments: '4k Comments',
      shares: '2k Shares',
      isLiked: false,
    ),
  ];

  // Method to return the data
  static List<PostData> getPosts() {
    return postDataList;
  }
}

  class StoryRepository {
    //define the storiesList as a field to make it globally accessible
    static final List<Story> storiesList = [
      Story(
        userName: 'Your Story',
        imagePath: 'assets/images/story1.jpg',
        isOwnStory: true
      ),
      Story(
        userName: 'Alice',
        imagePath: 'assets/images/story1.jpg',
      ),
      Story(
        userName: 'Bob',
        imagePath: 'assets/images/story2.jpg',
      ),
      Story(
        userName: 'Charlie',
        imagePath: 'assets/images/story3.jpg',
      ),
      Story(
        userName: 'Diana',
        imagePath: 'assets/images/story4.jpg',
      ),
    ];

    //method to retrieve the stories
    static List<Story> getStories() {
      return storiesList;
    }
  }

  class CountryRepository{
    //define the countriesList as a field to make it globally accessible
    static final List<Country> countriesList = [
      Country(name: 'United States', imageUrl: 'assets/profile/countries/country1.jpg',),
      Country(name: 'United Kingdom', imageUrl: 'assets/profile/countries/country2.jpg',),
      Country(name: 'Canada', imageUrl: 'assets/profile/countries/country3.jpg',),
      Country(name: 'France', imageUrl: 'assets/profile/countries/country4.jpg',),
      Country(name: 'Germany', imageUrl: 'assets/profile/countries/country5.jpg',),
      Country(name: 'Italy', imageUrl: 'assets/profile/countries/country6.jpg',),
      Country(name: 'Spain', imageUrl: 'assets/profile/countries/country7.jpg',),
      Country(name: 'Australia', imageUrl: 'assets/profile/countries/country8.jpg',),
      Country(name: 'New Zealand', imageUrl: 'assets/profile/countries/country9.jpg',),
      Country(name: 'South Africa', imageUrl: 'assets/profile/countries/country10.jpg',),
    ];

    //method to retrieve the countries
    static List<Country> getCountries() {
      return countriesList;
    }
  }
  



  class Country {
    final String name;
    final String imageUrl;

    Country({required this.name, required this.imageUrl});
  }

class PostData {
  final String userName;
  final String timeAgo;
  final String avatarImagePath;
  final String postContent;
  final String postImagePath;
  final String comments;
  final String shares;
  final bool isLiked;

  PostData({
    required this.userName,
    required this.timeAgo,
    required this.avatarImagePath,
    required this.postContent,
    required this.postImagePath,
    required this.comments,
    required this.shares,
    required this.isLiked,
  });
}

class Story {
  final String userName;
  final String imagePath;
  final bool isOwnStory;

  Story({
    required this.userName,
    required this.imagePath,
    this.isOwnStory = false,
    // default value for isOwnStory is false
  });
  
}
  
