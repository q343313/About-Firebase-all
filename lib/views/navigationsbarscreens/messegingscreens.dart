
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';


class Messegingscreens extends StatefulWidget {
  final String id;
   Messegingscreens({super.key,required this.id});

  @override
  State<Messegingscreens> createState() => _MessegingscreensState();
}

class _MessegingscreensState extends State<Messegingscreens> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Messeging Screens"),
        centerTitle: true,
      ),
      body: Center(
        
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(widget.id.toString(),style: TextStyle(fontFamily: "bold",fontSize: 25,color: Colors.blue),)
          ],
        ),
      ),
    );
  }
}
