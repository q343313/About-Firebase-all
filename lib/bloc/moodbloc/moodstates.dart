


part of 'moodbloc.dart';


class MoodStates extends Equatable{

  final String daytitle;
  final String daydescription;
  final String dayimage;
  final String categry;
  final String message;
  final UserMoodStates userMoodStates;
  final DateTime dateTime;
   List<String> moods;

  MoodStates({
    this.userMoodStates  = UserMoodStates.initial,
    this.categry = "",
    this.daytitle = "",
    this.daydescription = "",
    this.moods = const ['Happy', 'Sad', 'Angry', 'Excited', 'Calm', 'Tired'],
    this.message = "",
    this.dayimage = "",
    DateTime?dateTime
}):dateTime = dateTime ?? DateTime.now();

  MoodStates copyWith({
     String?daytitle,
     String?daydescription,
     String?dayimage,
    List<String>?moods,
     String?categry,
     String?message,
     UserMoodStates?userMoodStates,
     DateTime?dateTime,
}){
    return MoodStates(
      message:  message??this.message,
      userMoodStates: userMoodStates??this.userMoodStates,
      dateTime: dateTime??this.dateTime,
      categry: categry??this.categry,
      moods: moods??this.moods,
      daytitle: daytitle??this.daytitle,
      daydescription: daydescription??this.daydescription,
      dayimage: dayimage??this.dayimage
    );
}

  @override
  List<Object>get props => [message,dayimage,daytitle,daydescription,userMoodStates,dateTime,moods,categry];
}


