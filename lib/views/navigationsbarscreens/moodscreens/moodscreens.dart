import 'dart:io';

import 'package:allaboutfirebase/allpaths.dart';
import 'package:allaboutfirebase/bloc/moodbloc/moodbloc.dart';
import 'package:allaboutfirebase/bloc/moodupdated/moodupdated_bloc.dart';
import 'package:allaboutfirebase/config/components/customimagewidgets.dart';
import 'package:allaboutfirebase/main.dart';
import 'package:allaboutfirebase/utils/enums.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import '../../../data/authdata/firebaseauthentications.dart';
import '../../../models/usermoodmodels.dart';


class Moodscreens extends StatefulWidget {
  const Moodscreens({super.key});

  @override
  State<Moodscreens> createState() => _MoodscreensState();
}

class _MoodscreensState extends State<Moodscreens> {
  final databaseref = FirebaseFirestore.instance.collection("mooddata").snapshots();
  TextEditingController searchcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mood Screens"),
        centerTitle: true,
        actions: [
          BlocBuilder<MoodupdatedBloc, MoodUpdatedState>(
            buildWhen: (prievies,current)=>prievies.visible != current.visible,
              builder: (context, state) {
                return Visibility(
                  visible: state.visible,
                  child: PopupMenuButton(itemBuilder:(context){
                    return [
                      PopupMenuItem(child: ListTile(
                        onTap: (){
                          Navigator.pop(context);
                          updatedmooddata(context: context);
                        },
                        leading: Icon(Icons.edit),
                        title:Text("edit"),
                      )),
                      PopupMenuItem(child: ListTile(
                        onTap:(){
                          Navigator.pop(context);
                          context.read<MoodupdatedBloc>().add(DeleteMoodData());
                        },
                        leading: Icon(Icons.delete,color: Colors.red,),
                        title:Text("delete"),
                      ))
                    ];
                  } ),
                );
              },
            )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 38.0),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 20,),
              CustomTextfieldWidget(controller: searchcontroller,label:"Search",hinttext: "Search",preffix: Icon(Icons.search),),
              SizedBox(height: 20,),
              Expanded(
                child: StreamBuilder(stream: databaseref,
                    builder: (context,snapshot){
                  if(snapshot.connectionState == ConnectionState.waiting){
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  }else if(!snapshot.hasData){
                    return Text("No Data Found");
                  }else {
                    return ListView.builder(itemCount: snapshot.data!.docs.length,
                     itemBuilder: (context,index){
                       final user = snapshot.data!.docs[index];
                       return InkWell(
                         onTap: (){
                           context.read<MoodupdatedBloc>().add(VisibleHideWidget());
                         },
                         onLongPress: (){
                           context.read<MoodupdatedBloc>().add(UpdatedUserData(userdata: user.data()));
                           context.read<MoodupdatedBloc>().add(UpdatedUserId(userid: user.id));
                           context.read<MoodupdatedBloc>().add(VisibleWidget());
                           print("User Data ${user.data()}");
                         },
                         child: Card(
                           child:Column(
                             children: [
                               Align(alignment: Alignment.center,
                               child: Card(
                                 child: Padding(padding: EdgeInsets.all(10),
                                 child: Text(user["dateTime"]),),
                               ),),
                               SizedBox(height: 1,),
                               ListTile(
                                 leading: CircleAvatar(
                                   backgroundImage: FileImage(File(user["dayimage"])),
                                 ),
                                 title: Text(user["daytitle"],style: TextStyle(fontFamily: "semibold"),),
                                 subtitle: Text(user["daycategry"],style: TextStyle(fontFamily: "semibold"),),
                               )
                             ],
                           ) ,
                         ),
                       );
                     },);
                  }
                    }),
              )
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: () {
        addmooddata(context: context);
      },
        child: Icon(Icons.add),),
    );
  }
}


Future<void> updatedmooddata({
  required BuildContext context
}) {
  TextEditingController daytitlecontroller = TextEditingController();
  TextEditingController daydesccontroller = TextEditingController();
  TextEditingController defaultcontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();
  final userdata = context.read<MoodupdatedBloc>().state.userdata;
  daytitlecontroller.text = userdata["daytitle"];
  daydesccontroller.text = userdata["daydescription"];
  final userimage = userdata["dayimage"];
  final usercategry = userdata["daycategry"];
  final daydatetime = userdata["dateTime"];
  return showDialog(context: context, builder: (context) {
    return AlertDialog(
        title: Text("Add Your Day Data"),
        content: SingleChildScrollView(
          child: Form(
            key: formkey,
            child: Column(
              children: [
                BlocBuilder<ImageBloc, ImageStates>(
                        builder: (context, state) {
                          final imagepath = state.image;
                          if(imagepath != null && imagepath.path.isNotEmpty){
                            context.read<MoodupdatedBloc>().add(AddUpdatedDayImage(image: imagepath.path.toString()));
                          }
                          return InkWell(
                            onTap: () {
                              showimagedialog(context);
                            },
                            child: imagepath != null && imagepath.path.isNotEmpty
                                ? Customimagewidgets(image: imagepath.path.toString(),)
                                :
                            Customimagewidgets(image: userimage,),
                          );
                        }),
                SizedBox(height: 10,),
                 CustomTextfieldWidget(
                    controller: daytitlecontroller,
                    label: "Add Daytitle",
                    validator: (value)=>AppVallidations.usernamevallidaiton(value.toString()),
                    preffix: Icon(Icons.settings_system_daydream),
                    onChanged: (value)=>context.read<MoodupdatedBloc>().add(AddUpdatedDayTitle(daytitle: value)),
                  ),
                SizedBox(height: 20,),
                 CustomTextfieldWidget(
                    controller: daydesccontroller,
                    label: "Add Day Desc",
                    validator: (value)=>AppVallidations.userbiovallidaiton(value.toString()),
                    preffix: Icon(Icons.description),
                    onChanged: (value)=>context.read<MoodupdatedBloc>().add(AddUpdatedDayDescription(daydescription: value)),
                  ),

                SizedBox(height: 10,),

                 BlocBuilder<MoodupdatedBloc, MoodUpdatedState>(
  builder: (context, state) {
    return CustomTextfieldWidget(
                    controller: defaultcontroller,
                    label: "${daydatetime}",
                    hinttext: "${state.dateTime.day}-${state.dateTime.month}-${state.dateTime.year}",
                    preffix: Icon(Icons.calendar_month),
                    onTap: ()async{
                      DateTime?datetime = await showDatePicker(
                          context: context,
                          firstDate: DateTime(2020),
                          lastDate: DateTime.now());

                      if(datetime != null){
                        context.read<MoodupdatedBloc>().add(AddUpdatedDateTime(dateTime: datetime));
                      }
                    },
                  );
  },
),

                SizedBox(height: 10,),
                UpdatedMoodDropdown(categry: usercategry,)
              ],
            ),
          ),

        ),
        actions: [
          TextButton(onPressed: (){Navigator.pop(context);
          context.read<MoodupdatedBloc>().add(ResetUpdatedMoodStates());
          context.read<ImageBloc>().add(DeleteImage());
          }, child: Text("Cancel",style: TextStyle(fontSize: 20,fontFamily: "semibold",color: Colors.red),)),
          UpdatedUserMoodDataAction(desccontroller: daydesccontroller, titlecontroller: daytitlecontroller, formkey: formkey)
        ],
      );
  });
}


Future<void> addmooddata({
  required BuildContext context
}) {
  TextEditingController daytitlecontroller = TextEditingController();
  TextEditingController daydesccontroller = TextEditingController();
  TextEditingController defaultcontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();
  return showDialog(context: context, builder: (context) {
    return BlocProvider(
      create: (context) => MoodBloc(getIt()),
      child: AlertDialog(
        title: Text("Add Your Day Data"),
        content: SingleChildScrollView(
          child: Form(
            key: formkey,
            child: Column(
              children: [
                BlocBuilder<MoodBloc, MoodStates>(
                  builder: (context, state) {
                    return BlocBuilder<ImageBloc, ImageStates>(
                        builder: (context, state) {
                          final imagepath = state.image;
                          if(imagepath != null && imagepath.path.isNotEmpty){
                            context.read<MoodBloc>().add(AddDayImage(image: imagepath.path.toString()));
                          }
                          return InkWell(
                            onTap: () {
                              showimagedialog(context);
                            },
                            child: imagepath != null && imagepath.path.isNotEmpty
                                ? Customimagewidgets(image: imagepath.path.toString(),)
                                :
                            Customimagewidgets(),
                          );
                        });
                  },
                ),
                SizedBox(height: 10,),
                BlocBuilder<MoodBloc,MoodStates>(builder: (context,state){
                  return CustomTextfieldWidget(
                      controller: daytitlecontroller,
                      label: "Add Daytitle",
                    validator: (value)=>AppVallidations.usernamevallidaiton(value.toString()),
                    preffix: Icon(Icons.settings_system_daydream),
                    onChanged: (value)=>context.read<MoodBloc>().add(AddDayTitle(daytitle: value)),
                  );
                }),
                SizedBox(height: 20,),
                BlocBuilder<MoodBloc,MoodStates>(builder: (context,state){
                  return CustomTextfieldWidget(
                    controller: daydesccontroller,
                    label: "Add Day Desc",
                    validator: (value)=>AppVallidations.userbiovallidaiton(value.toString()),
                    preffix: Icon(Icons.description),
                    onChanged: (value)=>context.read<MoodBloc>().add(AddDayDescription(daydescription: value)),
                  );
                }),

                SizedBox(height: 10,),

                BlocBuilder<MoodBloc,MoodStates>(builder: (context,state){
                  return CustomTextfieldWidget(
                    controller: defaultcontroller,
                    label: "Date time",
                    hinttext: "${state.dateTime.day}-${state.dateTime.month}-${state.dateTime.year}",
                    preffix: Icon(Icons.calendar_month),
                    onTap: ()async{
                      DateTime?datetime = await showDatePicker(
                          context: context,
                          firstDate: DateTime(2020),
                          lastDate: DateTime.now());

                      if(datetime != null){
                        context.read<MoodBloc>().add(AddDateTime(dateTime: datetime));
                      }
                    },
                  );
                }),

                SizedBox(height: 10,),
                MoodDropdown()
              ],
            ),
          ),
          
        ),
        actions: [
          TextButton(onPressed: (){Navigator.pop(context);
          context.read<MoodBloc>().add(ResetMoodStates());
          context.read<ImageBloc>().add(DeleteImage());
            }, child: Text("Cancel",style: TextStyle(fontSize: 20,fontFamily: "semibold",color: Colors.red),)),
          AddUserMoodDataAction(desccontroller: daydesccontroller, titlecontroller: daytitlecontroller, formkey: formkey)
        ],
      ),
    );
  });
}


class AddUserMoodDataAction extends StatelessWidget {
  const AddUserMoodDataAction({super.key,required this.desccontroller,required this.titlecontroller,required this.formkey});
 final TextEditingController titlecontroller;
  final TextEditingController desccontroller;
  final GlobalKey<FormState>formkey;

  @override
  Widget build(BuildContext context) {
    return BlocListener<MoodBloc,MoodStates>(listener: (context,state){
      if(state.userMoodStates == UserMoodStates.success){
        Navigator.pop(context);
        context.read<MoodBloc>().add(ResetMoodStates());
        context.read<ImageBloc>().add(DeleteImage());
        CustomSnackbarWisget.flusbarwidget(context: context, title: "Daily Data", message: "Add user daily data succesfully");
        titlecontroller.clear();
        desccontroller.clear();
      }else if (state.userMoodStates == UserMoodStates.failuer){
        context.read<MoodBloc>().add(ResetMoodStates());
        context.read<ImageBloc>().add(DeleteImage());
        CustomSnackbarWisget.flusbarwidget(context: context, title: "Daily Failed", message: "↙️ Failed user daily data Failed",color: Colors.red);
        titlecontroller.clear();
        desccontroller.clear();
      }
    },
    child: BlocBuilder<MoodBloc,MoodStates>(builder: (context,state){
      return TextButton(onPressed: (){
        if(formkey.currentState!.validate()){
          context.read<MoodBloc>().add(AddMoodDataDFirebase());
        }
      }, child: state.userMoodStates == UserMoodStates.loading?CircularProgressIndicator(color: Colors.blue,):
      Text("Add"));
    }),);
  }
}

class UpdatedUserMoodDataAction extends StatelessWidget {
  const UpdatedUserMoodDataAction({super.key,required this.desccontroller,required this.titlecontroller,required this.formkey});
  final TextEditingController titlecontroller;
  final TextEditingController desccontroller;
  final GlobalKey<FormState>formkey;

  @override
  Widget build(BuildContext context) {
    return BlocListener<MoodupdatedBloc,MoodUpdatedState>(listener: (context,state){
      if(state.userMoodStates == UpdateUserMood.success){
        Navigator.pop(context);
        context.read<MoodupdatedBloc>().add(ResetUpdatedMoodStates());
        context.read<ImageBloc>().add(DeleteImage());
        CustomSnackbarWisget.flusbarwidget(context: context, title: "Daily Data", message: state.message);
        titlecontroller.clear();
        desccontroller.clear();
      }else if (state.userMoodStates == UpdateUserMood.failuer){
        context.read<MoodupdatedBloc>().add(ResetUpdatedMoodStates());
        context.read<ImageBloc>().add(DeleteImage());
        CustomSnackbarWisget.flusbarwidget(context: context, title: "Daily Failed", message: "↙️ ${state.message}",color: Colors.red);
        titlecontroller.clear();
        desccontroller.clear();
      }
    },
      child: BlocBuilder<MoodupdatedBloc,MoodUpdatedState>(builder: (context,state){
        return TextButton(onPressed: (){
          if(formkey.currentState!.validate()){
            context.read<MoodupdatedBloc>().add(UpdatedMoodDataDFirebase());
          }
        }, child: state.userMoodStates == UpdateUserMood.loading?CircularProgressIndicator(color: Colors.blue,):
        Text("Updated"));
      }),);
  }
}

class UpdatedMoodDropdown extends StatefulWidget {
  const UpdatedMoodDropdown({super.key,required this.categry});

  final String categry;

  @override
  State<StatefulWidget> createState() {
   return _UpdatedMoodDropdown();
  }
  
}

class _UpdatedMoodDropdown extends State<UpdatedMoodDropdown> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MoodupdatedBloc, MoodUpdatedState>(
      buildWhen: (prices,current)=>prices.categry != current.categry,
      builder: (context, state) {
        final moods = state.moods;
        final selected = moods.contains(state.categry) ? state.categry : null;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.deepPurple, width: 1.5),
            borderRadius: BorderRadius.circular(12),
            color: Colors.deepPurple.shade50,
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selected,
              hint: Text(
                widget.categry,
                style: const TextStyle(fontSize: 16, color: Colors.deepPurple),
              ),
              icon: const Icon(Icons.arrow_drop_down, color: Colors.deepPurple),
              isExpanded: true,
              items: moods.map((mood) {
                return DropdownMenuItem(
                  value: mood,
                  child: Text(mood, style: const TextStyle(fontSize: 16)),
                );
              }).toList(),
              onChanged: (value) {
                context
                    .read<MoodupdatedBloc>()
                    .add(AddUpadatedDayCategry(categry: value.toString()));
              },
            ),
          ),
        );
      },
    );
  }
}

class MoodDropdown extends StatefulWidget {
  const MoodDropdown({super.key});

  @override
  State<MoodDropdown> createState() => _MoodDropdownState();
}

class _MoodDropdownState extends State<MoodDropdown> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MoodBloc, MoodStates>(
      builder: (context, state) {
        final moods = state.moods;
        final selected = moods.contains(state.categry) ? state.categry : null;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.deepPurple, width: 1.5),
            borderRadius: BorderRadius.circular(12),
            color: Colors.deepPurple.shade50,
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selected,
              hint: const Text(
                "Category",
                style: TextStyle(fontSize: 16, color: Colors.deepPurple),
              ),
              icon: const Icon(Icons.arrow_drop_down, color: Colors.deepPurple),
              isExpanded: true,
              items: moods.map((mood) {
                return DropdownMenuItem(
                  value: mood,
                  child: Text(mood, style: const TextStyle(fontSize: 16)),
                );
              }).toList(),
              onChanged: (value) {
                context
                    .read<MoodBloc>()
                    .add(AddDayCategry(categry: value.toString()));
              },
            ),
          ),
        );
      },
    );
  }
}
