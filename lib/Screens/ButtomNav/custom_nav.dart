
import 'package:button_project/Core/AppRoute/app_route.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class CustomNav extends StatefulWidget {

  final int selectIndex;
  CustomNav({super.key,this.selectIndex = 0});

  @override
  State<CustomNav> createState() => _CustomNavState();
}

class _CustomNavState extends State<CustomNav> {



  late int selectIndex ;

  @override
  void initState(){
    super.initState();
    selectIndex=widget.selectIndex;

  }

  @override
  Widget build(BuildContext context) {

    List<Map<String,dynamic>> navItems =[

      {
        "icon" : Icons.home, "label" : "Home",

      },

      {

        "icon" : Icons.save, "label" : "Save",

      },

      {

        "icon" : Icons.search, "label" : "Search",

      },

      {

        "icon" : Icons.person, "label" : "Profile",

      },

    ];

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16,vertical: 15),
      height: 74,
      width: 137,
      decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        boxShadow: const[
          BoxShadow(
            color: Color(0xFF000000),
            offset: Offset(1, 0),
            blurRadius: 4,
          ),
        ],
      ),
      child: Row(
        children: List.generate(navItems.length, (index){
          return GestureDetector(

            onTap: (){
              setState(() {
                selectIndex=index;
              });

              if(index==0){
                Get.toNamed(AppRoute.homeScreen);
              }
              else if(index==1){
                Get.toNamed(AppRoute.saveScreen);
              }
              else if(index==2){
                Get.toNamed(AppRoute.searchScreen);
              }
              else{
                Get.toNamed(AppRoute.profileScreen);
              }
            },
            child:
              Container(
                height: 44,
                width: 105,
                padding: EdgeInsets.symmetric(horizontal: 16,vertical: 15),
                decoration: BoxDecoration(
                  color:selectIndex==index?Color(0xFF139F25):Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [


                    Icon(
                      navItems[index]["icon"]!,
                      color: selectIndex==index?Colors.white:Colors.black,
                      size: 24,
                    ),

                    SizedBox(width: 6),

                    Text(
                      navItems[index]["label"]!,
                      style: TextStyle(
                          color: selectIndex==index?Colors.white:Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
          );
        }),
      ),
    );
  }
}





