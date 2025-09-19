
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';


class Expencetrackerscreens extends StatefulWidget {
  const Expencetrackerscreens({super.key});

  @override
  State<Expencetrackerscreens> createState() => _ExpencetrackerscreensState();
}

class _ExpencetrackerscreensState extends State<Expencetrackerscreens> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Expence Tracker App"),
      ),
    );
  }
}
