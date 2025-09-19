

import 'dart:io';

import 'package:allaboutfirebase/allpaths.dart';
import 'package:allaboutfirebase/config/domains/appcolors.dart';
import 'package:flutter/material.dart';

class Customimagewidgets extends StatelessWidget {
  const Customimagewidgets({
    super.key,
    this.image = ""
  });

  final String image;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 70,
          backgroundImage: image != null && image.isNotEmpty?FileImage(File(image)):null,
          backgroundColor:Colors.black12,
          child: image == null || image.isEmpty?Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.camera_alt_outlined),
                Text("Upload image")
              ],
            ),
          ):null,
        ),
        Positioned(
          bottom: 0,
            right: 0,
            child: CircleAvatar(
          backgroundColor: AppColors.scaffolddarkmode,
          child: Center(
            child: Icon(Icons.camera_alt,color: Colors.white,),
          ),
        ))
      ],
    );
  }
}

Future<void>showimagedialog(BuildContext context){
  return showModalBottomSheet(
      context: context,
      builder: (context){
        return SizedBox(
          width: double.infinity,
          height: 200,
          child: Card(
            color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.scaffoldlightmode:
            AppColors.textfielddarkmode,
            child: Column(
              children: [
                CustomListTilewidget(callback: (){
                  Navigator.pop(context);
                  context.read<ImageBloc>().add(GalleryCapture());
                }, icon: Icon(Icons.library_add), title: "From library"),
                CustomListTilewidget(callback: () {
                  Navigator.pop(context);
                  context.read<ImageBloc>().add(CameraCaptuere());
                }, icon: Icon(Icons.camera_alt), title: "From Camera"),
                CustomListTilewidget(callback: (){
                  Navigator.pop(context);
                  context.read<ImageBloc>().add(DeleteImage());
                }, icon: Icon(Icons.delete,color: Colors.red,), title: "Delete image")
              ],
            ),
          ),
        );
      });
}


class CustomListTilewidget extends StatelessWidget {
  const CustomListTilewidget({super.key,required this.callback,required this.icon,required this.title});

  final Icon icon;
  final String title;
  final VoidCallback callback;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: icon,
      title: Text(title),
      onTap: callback,

    );
  }
}

