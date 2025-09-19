


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReusableRowImages extends StatelessWidget {
  const ReusableRowImages({super.key,required this.callback,required this.text,required this.buttonname});

  final VoidCallback callback;
  final String text;
  final buttonname;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Divider()),
            SizedBox(width: 5.w,),
            Text("OR"),
            SizedBox(width: 5.w,),
            Expanded(child: Divider())
          ],
        ),
        SizedBox(height: 12.h,),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundImage: AssetImage("assets/images/go1.jpg"),
            ),
            SizedBox(width: 7.w,),
            CircleAvatar(
              backgroundImage: AssetImage("assets/images/ph1.png"),
            )
          ],
        ),
        SizedBox(height: 69,),

        Wrap(
          children: [
            Text(text,style: TextStyle(fontFamily: "semibold",fontSize: 20),),
            SizedBox(width: 5.h,),
            InkWell(
              onTap: callback,
                child: Text(buttonname,style: TextStyle(color: Colors.blue,fontSize: 20,fontFamily: "semibold"),))
          ],
        )
      ],
    );
  }
}