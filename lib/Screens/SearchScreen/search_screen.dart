
import 'package:button_project/Screens/ButtomNav/custom_nav.dart';
import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search"),
        centerTitle: true,
      ),

      body: Center(
        child: Text("Search Screen",style: TextStyle(color: Color(0xFF000000),fontWeight: FontWeight.bold,fontSize: 30),
        ),
      ),

      bottomNavigationBar: CustomNav(selectIndex: 2),

    );
  }
}
