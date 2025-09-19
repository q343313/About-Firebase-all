



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomTextfieldWidget extends StatelessWidget {
  CustomTextfieldWidget({
    super.key,
    required this.controller,
     this.label,
    this.preffix,
    this.onChanged,
    this.onTap,
    this.validator,
    this.textInputType = TextInputType.text,
    this.suffixicon,
    this.obstracteext = false,
    this.height  = 50,
    this.hinttext
  });

  final String?label;
  final TextEditingController controller;
  Icon?preffix;
  final Function(String)? onChanged;
  final Function()? onTap;
  final String? Function(String?)? validator;
  final TextInputType textInputType;
  final IconButton?suffixicon;
  final bool obstracteext;
  final double height;
  final String?hinttext;


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TextFormField(
        obscureText: obstracteext,
        controller: controller,
        onChanged: onChanged,
        onTap: onTap,
        validator: validator,
        keyboardType: textInputType,
        decoration: InputDecoration(
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(color: Colors.pink)
            ),
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.lightBlueAccent),
                borderRadius: BorderRadius.circular(20)
            ),
            label: Text(label??""),
            hintText: hinttext??"",
            hintStyle: TextStyle(
              color: Colors.black
            ),
            prefixIcon: preffix,
            suffixIcon: suffixicon
        ),

      ),
    );
  }
}