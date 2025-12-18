

import 'package:button_project/Screens/ButtomNav/custom_nav.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: Text("Profile"),
        centerTitle: true,
      ),
      body: Center(
        child: Text("Profile Screen",style: TextStyle(color: Color(0xFF000000),fontSize: 30,fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: CustomNav(selectIndex: 3),


    );
  }
}
