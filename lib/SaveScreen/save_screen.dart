

import 'package:button_project/Screens/ButtomNav/custom_nav.dart';
import 'package:flutter/material.dart';

class SaveScreen extends StatefulWidget {
  const SaveScreen({super.key});

  @override
  State<SaveScreen> createState() => _SaveScreenState();
}

class _SaveScreenState extends State<SaveScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: Text("Save"),
        centerTitle: true,
      ),

      body: Center(
        child: Text("Save Screen",style: TextStyle(color: Color(0xFF000000),fontWeight: FontWeight.bold,fontSize: 30),
        ),
      ),

      bottomNavigationBar: CustomNav(selectIndex: 1),

    );
  }
}
