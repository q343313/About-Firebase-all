import 'package:allaboutfirebase/allpaths.dart';
import 'package:allaboutfirebase/config/components/customimagewidgets.dart';
import 'package:allaboutfirebase/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Profilescreens extends StatefulWidget {
  const Profilescreens({super.key});

  @override
  State<Profilescreens> createState() => _ProfilescreensState();
}

class _ProfilescreensState extends State<Profilescreens>with TickerProviderStateMixin {
  late AnimationController controller;
  final AppControllers appControllers = AppControllers();
  final _formkey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = AnimationController(vsync: this,duration: Duration(seconds: 3))..repeat();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formkey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 38.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                BlocBuilder<SignupBloc, SignupStates>(
                  builder: (context, states) {
                    return BlocBuilder<ImageBloc, ImageStates>(
                      builder: (context, state) {
                        final imagepath = state.image;
                        if(imagepath != null && imagepath.path.isNotEmpty){
                          context.read<SignupBloc>().add(AddUserImage(userimage: imagepath.path.toString()));
                        }
                        return InkWell(
                            onTap: () {
                              showimagedialog(context);
                            },
                            child:imagepath != null && imagepath.path.isNotEmpty
                                ?Customimagewidgets(image: imagepath.path.toString(),):Customimagewidgets()
                        );
                      },
                    );
                  },
                ),

                SizedBox(height: 30,),

                CustomTextfieldWidget(
                  preffix: Icon(Icons.account_circle_rounded),
                    controller: appControllers.usernamecontroller,
                    onChanged: (value)=>context.read<SignupBloc>().add(ChangeUserName(username: value.toString())),
                    validator: (value)=>AppVallidations.usernamevallidaiton(value.toString()),
                    label: "UserName"),

                SizedBox(height: 10.h,),
                CustomTextfieldWidget(
                    preffix: Icon(Icons.description),
                    controller: appControllers.userbiocontroller,
                    onChanged: (value)=>context.read<SignupBloc>().add(AddUserBio(userbio: value.toString())),
                    validator: (value)=>AppVallidations.userbiovallidaiton(value.toString()),
                    label: "UserBio"),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: ProfileActionButton(controller: controller,formkey: _formkey,),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}


class ProfileActionButton extends StatelessWidget {
   ProfileActionButton({super.key,required this.controller,required this.formkey});

  final AnimationController controller;
  final AppControllers appControllers = AppControllers();
  final GlobalKey<FormState>formkey;

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignupBloc,SignupStates>(listener: (context,state){
      if(state.authStates == AuthStates.succes){
        context.read<ImageBloc>().add(DeleteImage());
        Navigator.pushReplacementNamed(context, RoutesNames.homescreen);
        CustomSnackbarWisget.flusbarwidget(context: context, title: "Profile Created", message: state.message);
        appControllers.userbiocontroller.clear();
        appControllers.usernamecontroller.clear();
      }
      else if (state.authStates == AuthStates.failure){
        context.read<ImageBloc>().add(DeleteImage());
        CustomSnackbarWisget.flusbarwidget(context: context, title: "Profile Created", message: state.message);
      }
    },
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28.0),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(onPressed: (){
          if(formkey.currentState!.validate()){
            context.read<SignupBloc>().add(CreateUserprofile());
          }
        },
            child: BlocBuilder<SignupBloc,SignupStates>(builder: (context,state){
              switch(state.authStates){
                case AuthStates.loading:
                  return Center(
                    child: SpinKitFadingCircle(
                      controller:controller ,
                      color: Colors.white,
                    ),
                  );
                case AuthStates.failure:
                case AuthStates.exists:
                case AuthStates.notexists:
                case AuthStates.initial:
                case AuthStates.profile:
                case AuthStates.succes:
                 return Text("Add Profile",style: TextStyle(color: Colors.white,fontSize: 23,fontFamily: "semibold"),);
              }
            })),
      ),
    ),);
  }
}
