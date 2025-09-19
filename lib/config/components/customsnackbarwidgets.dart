



import 'package:allaboutfirebase/config/domains/appcolors.dart';
import 'package:another_flushbar/flushbar.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';

class CustomSnackbarWisget{

  static awesoemsnckbarwidget({
    required BuildContext context,
    required String title,
    required String message,
    required ContentType contentType
  }){
   return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: AwesomeSnackbarContent(
            title: title,
            message: message,
            contentType: contentType
        )));
  }


  static flusbarwidget({
    required BuildContext context,
    required String title,
    required String message,
    Color?color
}){
    return ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Flushbar(
          title: title,
          message:message ,
          backgroundColor: color??AppColors.buttondarkmode,
          borderRadius: BorderRadius.circular(30),
        )));
  }

}