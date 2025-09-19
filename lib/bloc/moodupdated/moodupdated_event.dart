part of 'moodupdated_bloc.dart';

abstract class MoodUpdatedEvent extends Equatable{
  @override
  List<Object>get props => [];
}



class AddUpdatedDayTitle extends MoodUpdatedEvent{
  final String daytitle;
  AddUpdatedDayTitle({required this.daytitle});
  @override
  List<Object>get props => [daytitle];
}

class AddUpdatedDayDescription extends MoodUpdatedEvent{
  final String daydescription;
  AddUpdatedDayDescription({required this.daydescription});
  @override
  List<Object>get props => [daydescription];
}

class AddUpadatedDayCategry extends MoodUpdatedEvent{
  final String categry;
  AddUpadatedDayCategry({required this.categry});
  @override
  List<Object>get props => [categry];
}

class AddUpdatedDateTime extends MoodUpdatedEvent{
  final DateTime dateTime;
  AddUpdatedDateTime({required this.dateTime});
  @override
  List<Object>get props => [dateTime];
}

class AddUpdatedDayImage extends MoodUpdatedEvent{
  final String image;
  AddUpdatedDayImage({required this.image});
  @override
  List<Object>get props => [image];
}

class UpdatedMoodDataDFirebase extends MoodUpdatedEvent{}
class UpdatedUserId extends MoodUpdatedEvent{
  final String userid;
  UpdatedUserId({required this.userid});
  @override
  List<Object>get props => [userid];
}
class UpdatedUserData extends MoodUpdatedEvent{
  final Map<String,dynamic>userdata;
  UpdatedUserData({required this.userdata});
  @override
  List<Object>get props => [userdata];
}
class ResetUpdatedMoodStates extends MoodUpdatedEvent{}



class VisibleHideWidget extends MoodUpdatedEvent{}
class VisibleWidget extends MoodUpdatedEvent{}

class DeleteMoodData extends MoodUpdatedEvent{}