


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DesighContainer extends StatelessWidget {
  const DesighContainer({super.key,required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 350,
      width: double.infinity,
      decoration: BoxDecoration(
          gradient: LinearGradient(colors: [
            Colors.greenAccent,
            Colors.lightBlueAccent
          ]),
          borderRadius: BorderRadius.only(bottomLeft: Radius.circular(100),bottomRight: Radius.circular(100))
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 80,),
            Text(title,style: TextStyle(color: Colors.white,fontSize: 36,fontFamily: "bold"),),
          ],
        ),
      ),
    );
  }
}