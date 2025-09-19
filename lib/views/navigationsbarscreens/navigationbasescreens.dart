
import 'package:allaboutfirebase/allpaths.dart';
import 'package:allaboutfirebase/config/domains/appcolors.dart';
import 'package:allaboutfirebase/views/authscreens/profilescreens.dart';
import 'package:allaboutfirebase/views/navigationsbarscreens/expencetrackerscreens/expencetrackerscreens.dart';
import 'package:allaboutfirebase/views/navigationsbarscreens/moodscreens/moodscreens.dart';
import 'package:allaboutfirebase/views/navigationsbarscreens/profilescreens/profilescreens.dart';
import 'package:allaboutfirebase/views/navigationsbarscreens/settingscreens/settingscreens.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Navigationbasescreens extends StatefulWidget {
  const Navigationbasescreens({super.key});

  @override
  State<Navigationbasescreens> createState() => _NavigationbasescreensState();
}

class _NavigationbasescreensState extends State<Navigationbasescreens> {

  var index = 0;

  List<Widget>screens = [
    Expencetrackerscreens(),
    Moodscreens(),
    Settingscreens(),
    ProfilescreensShow()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        destinations: [
          NavigationDestination(icon: Icon(Icons.mood), label: "Mood",selectedIcon: Icon(Icons.emoji_emotions),),
          NavigationDestination(icon: Icon(Icons.track_changes), label: "Tracker",selectedIcon: Icon(Icons.track_changes_sharp),),
          NavigationDestination(icon: Icon(Icons.settings), label: "setting",selectedIcon: Icon(Icons.settings),),
          NavigationDestination(icon: Icon(Icons.person), label: "profile",selectedIcon: Icon(Icons.person),)
        ],
        selectedIndex: index,
        indicatorColor: Colors.blue.shade100,
        backgroundColor: Theme.of(context).brightness == Brightness.dark
        ? AppColors.textfielddarkmode
        : AppColors.textfieldlightmode,
        height: 60,
        onDestinationSelected: (value){
          setState(() {
            index = value;
          });
        },
      ),
      body: IndexedStack(
        index: index,
        children: screens,
      ),
    );
  }
}
