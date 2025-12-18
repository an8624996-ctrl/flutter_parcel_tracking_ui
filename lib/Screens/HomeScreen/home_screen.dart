
/*
import 'package:button_project/Screens/ButtomNav/custom_nav.dart';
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
      appBar: AppBar(title: Text("Home"),
      ),
      body: Center(
        child: Text("Home Screen",style: TextStyle(color: Color(0xFF000000),fontSize: 30,fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: CustomNav(selectIndex: 0),
    );
  }
}


 */



import 'package:button_project/Screens/ButtomNav/custom_nav.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Core/AppRoute/app_route.dart';
import '../../Utills/AppImage/app_img.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int selectIndex = 0;

  final List<Map<String, String>> item = [
    {
      "Name": "Robert Downy",
      "Des": "D.I Panjaitan Street, Purwokerto City",
      "Date": "10 April 2025 , 10:30 am",
      "image": AppImage.box1,
      "Icon" : AppImage.box2,

    },
    {
      "Name": "Robert Downy",
      "Des": "D.I Panjaitan Street, Purwokerto City",
      "Date": "10 April 2025 , 10:30 am",
      "image": AppImage.box1,
      "Icon" : AppImage.box2,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xFFFFFFFF),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 17),
            child: Icon(Icons.notifications,
              size: 24,
            ),

          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Section
            Padding(
              padding: EdgeInsets.only(left: 21, top: 10),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage(AppImage.person),
                    radius: 40,
                  ),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hi, Sazzad",
                        style: TextStyle(
                          color: Color(0xFF000000),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 2),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            AppImage.image,
                            height: 20,
                            width: 20,
                          ),
                          SizedBox(width: 4),
                          Text(
                            "Riyadh, Saudi Arabia",
                            style: TextStyle(
                              color: Color(0xFF757575),
                              fontSize: 12,
                            ),
                          ),
                          SizedBox(width: 4),
                          Image.asset(
                            AppImage.down,
                            height: 20,
                            width: 20,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Track Parcel Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFF139F25),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: Border.all(width: 1, color: Color(0xFF139525)),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: 16),
                          Text(
                            "Track your Parcel",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "Please enter your order id",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 12),
                          Container(
                            height: 40,
                            margin: EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(left: 16),
                                  child: Text(
                                    "Order id",
                                    style: TextStyle(
                                      color: Color(0xFF646464),
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(right: 16),
                                  child: Image.asset(
                                    AppImage.search,
                                    height: 28,
                                    width: 28,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),


            SizedBox(height: 25),

            // Create New Shipment
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                height: 60,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Color(0xFF139F25), width: 1),
                ),
                child: Row(
                  children: [
                    SizedBox(width: 18),
                    Image.asset(
                      AppImage.box,
                      height: 24,
                      width: 24,
                    ),
                    SizedBox(width: 10),

                    GestureDetector(
                      onTap: () {
                        Get.toNamed(AppRoute.saveScreen);
                      },
                      child: Text(
                        "Create New Shipment",
                        style: TextStyle(
                          color: Color(0xFF333333),
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),


                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            // Recent Section
            Padding(
              padding: EdgeInsets.only(left: 18),
              child: Text(
                "Recent",
                style: TextStyle(
                    color: Color(0xFF333333),
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(height: 12),

            // Recent List
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: item.length,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.only(bottom: 12),
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),

                    boxShadow: const[

                      BoxShadow(
                        color: Color(0xFF000000),
                        offset: Offset(0, 1),
                        blurRadius: 4,
                      ),
                    ],
                  ),


                  child: Row(

                    children: [
                      CircleAvatar(
                        backgroundImage: AssetImage(item[index]['Icon']!),
                        radius: 24,
                      ),

                      SizedBox(height: 12),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item[index]["Name"]!,
                            style: TextStyle(color: Color(0xFF1E1E1E), fontSize: 12,fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4),
                          Text(
                            item[index]["Des"]!,
                            style: TextStyle(color: Color(0xFF757575), fontSize: 12,fontWeight: FontWeight.bold),
                          ),

                          SizedBox(height: 4),

                          Row(

                            children: [

                              Image.asset(

                                item[index]['image']!,
                                height: 16,
                                width: 16,
                              ),

                              SizedBox(width: 2),

                              Text(
                                item[index]['Date']!,
                                style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontFamily: 'Regular'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),

      bottomNavigationBar: CustomNav(selectIndex: 0),

    );
  }
}


