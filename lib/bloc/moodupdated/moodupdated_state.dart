part of 'moodupdated_bloc.dart';


class MoodUpdatedState extends Equatable{

  final String daytitle;
  final String daydescription;
  final String dayimage;
  final String categry;
  final String message;
  final UpdateUserMood userMoodStates;
  final DateTime dateTime;
  List<String> moods;
  final String userid;
  final Map<String,dynamic>userdata;
  final bool visible;

  MoodUpdatedState({
    this.userMoodStates  = UpdateUserMood.initial,
    this.categry = "",
    this.daytitle = "",
    this.userdata = const {},
    this.userid = "",
    this.visible =  false,
    this.daydescription = "",
    this.moods = const ['Happy', 'Sad', 'Angry', 'Excited', 'Calm', 'Tired'],
    this.message = "",
    this.dayimage = "",
    DateTime?dateTime
  }):dateTime = dateTime ?? DateTime.now();

  MoodUpdatedState copyWith({
    String?daytitle,
     String?userid,
     Map<String,dynamic>?userdata,
     bool?visible,
    String?daydescription,
    String?dayimage,
    List<String>?moods,
    String?categry,
    String?message,
    UpdateUserMood?userMoodStates,
    DateTime?dateTime,
  }){
    return MoodUpdatedState(
        message:  message??this.message,
        userMoodStates: userMoodStates??this.userMoodStates,
        dateTime: dateTime??this.dateTime,
        categry: categry??this.categry,
        visible: visible??this.visible,
        userid: userid??this.userid,
        userdata: userdata??this.userdata,
        moods: moods??this.moods,
        daytitle: daytitle??this.daytitle,
        daydescription: daydescription??this.daydescription,
        dayimage: dayimage??this.dayimage
    );
  }

  @override
  List<Object>get props => [message,dayimage,daytitle,daydescription,userMoodStates,dateTime,moods,categry,userdata,userid,visible];
}