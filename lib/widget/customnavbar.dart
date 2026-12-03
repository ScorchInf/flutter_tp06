import 'package:flutter/material.dart';
import 'package:projektp6/pages/MissionPage.dart';
import 'package:projektp6/pages/Userpage.dart';
import 'package:projektp6/pages/challengepage.dart';
import 'package:projektp6/pages/friendpage.dart';
import 'package:projektp6/pages/homepage.dart';
import 'package:projektp6/pages/midtestpage.dart';

class Customnavbar extends StatelessWidget {
  final int selectedIndex;
  const Customnavbar({super.key,required this.selectedIndex});

  static final _tabs =[
    (icon:Icons.fort,label:"Home",page:const Homepage()),
    (icon:Icons.assignment,label:"Mid Test",page:const Midtestpage()),
    (icon:Icons.local_fire_department,label:"Challenge",page:const Challengepage()),
    (icon:Icons.group,label:"Friend",page:const Friendpage()),
    (icon:Icons.person,label:"Account",page:const Userpage()),
  ];

  void _onTap(BuildContext context,int i){
    if (i == selectedIndex)return;
    Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_)=>_tabs[i].page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (i) => _onTap(context, i),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.amber,
          unselectedItemColor: Colors.white54,
          backgroundColor: const Color(0xFF18181B),
          items: _tabs
          .map(
              (t)=> BottomNavigationBarItem(
                icon:Icon(t.icon),
                label: t.label,
              ),
          ).toList()
          ),
        );
  }
}
