
import 'package:flutter/material.dart';
import 'package:instagram_clone/Widgets/uihelper.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Map<String, String>> storyImages = [
    {'img': '1.png', 'name': 'Your Story'},
    {'img': '2.png', 'name': 'karennne'},
    {'img': '3.png', 'name': 'zackjohn'},
    {'img': '4.png', 'name': 'kieron_d'},
    {'img': '5.png', 'name': 'craig_love'},
    {'img': '2.png', 'name': 'alex'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        toolbarHeight: 88,
        backgroundColor: const Color(0xFF121212),
        leading: UiHelper.CustomImage(imagePath: "photo.png"),
        title: UiHelper.CustomImage(imagePath: "logo2.png"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: UiHelper.CustomImage(imagePath: "message2.png"),
          ),
          IconButton(
            onPressed: () {},
            icon: UiHelper.CustomImage(imagePath: "message.png"),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // Instagram Story Section
            SizedBox(
              height: 150,
              child: ListView.builder(
                itemCount: storyImages.length,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
                itemBuilder: (context, index) {
                  bool isYourStory = index == 0;
                  bool isLive = index == 1;
        
                  return SizedBox(
                    width: 94,
                    child: Column(
                      children: [
                        // Story Image and Border
                        Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.center,
                          children: [
                            Container(
                              width: 88,
                              height: 88,
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: isYourStory
                                      ? [
                                    Colors.blue,
                                    Colors.cyan,
                                  ]
                                      : [
                                    const Color(0xFFFEDA75),
                                    const Color(0xFFFA7E1E),
                                    const Color(0xFFD62976),
                                    const Color(0xFF962FBF),
                                    const Color(0xFF4F5BD5),
                                  ],
                                  begin: Alignment.topRight,
                                  end: Alignment.bottomLeft,
                                ),
                              ),
                              child: Container(
                                padding: const EdgeInsets.all(3),
                                decoration: const BoxDecoration(
                                  color: Colors.black,
                                  shape: BoxShape.circle,
                                ),
                                child: CircleAvatar(
                                  backgroundImage: AssetImage(
                                    'assets/images/${storyImages[index]['img']}',
                                  ),
                                ),
                              ),
                            ),
        
                            // Add Story Button
                            if (isYourStory)
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  height: 25,
                                  width: 25,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF3797EF),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.black,
                                      width: 2,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.add,
                                    color: Colors.white,
                                    size: 19,
                                  ),
                                ),
                              ),
        
                            // LIVE Badge
                            if (isLive)
                              Positioned(
                                bottom: -8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 7,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.pink,
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                      color: Colors.black,
                                      width: 2,
                                    ),
                                  ),
                                  child: const Text(
                                    'LIVE',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
        
                        const SizedBox(height: 10),
        
                        // Username
                        Text(
                          storyImages[index]['name']!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Container(
              height: 70,
              color: Color(0xFF121212),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundImage: AssetImage('assets/images/1.png'),
                ),
                title: Row(
                  children: [
                    UiHelper.CustomText(
                      text: "joshua_l",
                      fontSize: 14.0,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      fontFamily: "regular",
                    ),
                    SizedBox(width: 5),
                    Icon(Icons.verified, color: Colors.blue, size: 14),
                  ]
                ),
                subtitle: UiHelper.CustomText(
                  text: "Tokyo, Japan",
                  fontSize: 12.0,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  fontFamily: "regular",
                ),
                trailing: Icon(Icons.more_horiz, color: Colors.white),
                onTap: () {
        
                },
              )
            ),
        
            Container(
              clipBehavior: Clip.antiAlias,
              height: 450,
              width: double.infinity,
              decoration: BoxDecoration(
        
              ),
              child: Image.asset("assets/images/Rectangle.png", fit: BoxFit.cover),
        
            ),
            SizedBox(height: 10),
            Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: UiHelper.CustomImage(imagePath: "love.png"),
                ),
                IconButton(
                  onPressed: () {},
                  icon: UiHelper.CustomImage(imagePath: "posticon.png"),
                ),
                IconButton(
                  onPressed: () {},
                  icon: UiHelper.CustomImage(imagePath: "message.png"),
                ),
                Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: UiHelper.CustomImage(imagePath: "posticon1.png"),
                ),
              ],
            ),
            SizedBox(height: 10),
        
            Padding(
              padding: const EdgeInsets.only(left: 15.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: AssetImage('assets/images/image2.png'),
                      ),
                      SizedBox(width: 10),
                      UiHelper.CustomText(
                        text: "Liked by",
                        fontSize: 15.0,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFFF9F9F9),
                        fontFamily: "regular",
                      ),
                      SizedBox(width: 5),
                      UiHelper.CustomText(
                        text: "sujal_dave",
                        fontSize: 15.0,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFF9F9F9),
                        fontFamily: "regular",
                      ),
                      SizedBox(width: 5),
                      UiHelper.CustomText(
                        text: "and",
                        fontSize: 15.0,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFFF9F9F9),
                        fontFamily: "regular",
                      ),
                      SizedBox(width: 5),
                      UiHelper.CustomText(
                        text: "44,686",
                        fontSize: 15.0,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFF9F9F9),
                        fontFamily: "regular",
                      ),
                      SizedBox(width: 5),
                      UiHelper.CustomText(
                        text: "others",
                        fontSize: 15.0,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFFF9F9F9),
                        fontFamily: "regular",
                      ),
                    ]
                  ),
                  SizedBox(height: 10),
                  UiHelper.CustomText(
                    text: "sujal_dave The game in Japan was amazing and I want to share some photos with you guys...",
                    fontSize: 15.0,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFFF9F9F9),
                    fontFamily: "regular",
                  ),
                ],
              ),
            ),

            SizedBox(height: 30,),

            Container(
                height: 70,
                color: Color(0xFF121212),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage('assets/images/1.png'),
                  ),
                  title: Row(
                      children: [
                        UiHelper.CustomText(
                          text: "joshua_l",
                          fontSize: 14.0,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          fontFamily: "regular",
                        ),
                        SizedBox(width: 5),
                        Icon(Icons.verified, color: Colors.blue, size: 14),
                      ]
                  ),
                  subtitle: UiHelper.CustomText(
                    text: "Tokyo, Japan",
                    fontSize: 12.0,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    fontFamily: "regular",
                  ),
                  trailing: Icon(Icons.more_horiz, color: Colors.white),
                  onTap: () {

                  },
                )
            ),

            Container(
              clipBehavior: Clip.antiAlias,
              height: 450,
              width: double.infinity,
              decoration: BoxDecoration(

              ),
              child: Image.asset("assets/images/Rectangle.png", fit: BoxFit.cover),

            ),
            SizedBox(height: 10),
            Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: UiHelper.CustomImage(imagePath: "love.png"),
                ),
                IconButton(
                  onPressed: () {},
                  icon: UiHelper.CustomImage(imagePath: "posticon.png"),
                ),
                IconButton(
                  onPressed: () {},
                  icon: UiHelper.CustomImage(imagePath: "message.png"),
                ),
                Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: UiHelper.CustomImage(imagePath: "posticon1.png"),
                ),
              ],
            ),
            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.only(left: 15.0),
              child: Column(
                children: [
                  Row(
                      children: [
                        CircleAvatar(
                          backgroundImage: AssetImage('assets/images/image2.png'),
                        ),
                        SizedBox(width: 10),
                        UiHelper.CustomText(
                          text: "Liked by",
                          fontSize: 15.0,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFFF9F9F9),
                          fontFamily: "regular",
                        ),
                        SizedBox(width: 5),
                        UiHelper.CustomText(
                          text: "sujal_dave",
                          fontSize: 15.0,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFF9F9F9),
                          fontFamily: "regular",
                        ),
                        SizedBox(width: 5),
                        UiHelper.CustomText(
                          text: "and",
                          fontSize: 15.0,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFFF9F9F9),
                          fontFamily: "regular",
                        ),
                        SizedBox(width: 5),
                        UiHelper.CustomText(
                          text: "44,686",
                          fontSize: 15.0,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFF9F9F9),
                          fontFamily: "regular",
                        ),
                        SizedBox(width: 5),
                        UiHelper.CustomText(
                          text: "others",
                          fontSize: 15.0,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFFF9F9F9),
                          fontFamily: "regular",
                        ),
                      ]
                  ),
                  SizedBox(height: 10),
                  UiHelper.CustomText(
                    text: "sujal_dave The game in Japan was amazing and I want to share some photos with you guys...",
                    fontSize: 15.0,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFFF9F9F9),
                    fontFamily: "regular",
                  ),
                ],
              ),
            )
        
        
          ],
        ),
      ),
    );
  }
}
