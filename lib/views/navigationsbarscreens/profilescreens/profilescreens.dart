import 'package:allaboutfirebase/allpaths.dart';
import 'package:allaboutfirebase/bloc/updatedbloc/updatedbloc.dart';
import 'package:allaboutfirebase/config/components/customimagewidgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilescreensShow extends StatefulWidget {
  const ProfilescreensShow({super.key});

  @override
  State<ProfilescreensShow> createState() => _ProfilescreensShowState();
}

class _ProfilescreensShowState extends State<ProfilescreensShow> {

  late UpdatedBloc updatedBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    updatedBloc = UpdatedBloc();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => updatedBloc,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Profile"),
          centerTitle: true,
          actions: [
            IconButton(onPressed: () {
              context.read<DefaultBloc>().add(LogoutUserAccount());
            }, icon: Icon(Icons.logout))
          ],
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FutureBuilder(
                  future: SharedPreferences.getInstance(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return CircularProgressIndicator();
                    } else if (!snapshot.hasData) {
                      return CircularProgressIndicator();
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text("${snapshot.error}"),
                      );
                    } else {
                      final data = snapshot.data!;
                      final image = data.getString("image").toString();
                      final username = data.getString("username").toString();
                      final email = data.getString("email").toString();
                      return Column(
                        children: [
                          BlocBuilder<UpdatedBloc, UpdatedStates>(
                            builder: (context, states) {
                              return BlocBuilder<ImageBloc, ImageStates>(
                                builder: (context, state) {
                                  final imagepath = state.image;
                                  if(imagepath != null && imagepath.path.isNotEmpty){
                                    context.read<UpdatedBloc>().add(AddUpdatedImages(image: imagepath.toString()));
                                  }
                                  return InkWell(
                                    onTap: (){
                                      showimagedialog(context);
                                    },
                                      child:imagepath != null && imagepath.path.isNotEmpty?
                                       Customimagewidgets(image: imagepath.path.toString(),)
                                      :Customimagewidgets(image: image,));
                                },
                              );
                            },
                          ),

                          SizedBox(height: 10.h,),
                          Text(username, style: TextStyle(
                            fontFamily: "semibold", fontSize: 17,),),
                          Text(email, style: TextStyle(
                              fontFamily: "semibold",
                              fontSize: 14,
                              color: Colors
                                  .blue),),
                        ],
                      );
                    }
                  })
            ],
          ),
        ),
      ),
    );
  }
}
