

part of 'moodbloc.dart';

abstract class MoodEvent extends Equatable{
  @override
  List<Object>get props => [];
}


class AddDayTitle extends MoodEvent{
  final String daytitle;
  AddDayTitle({required this.daytitle});
  @override
  List<Object>get props => [daytitle];
}

class AddDayDescription extends MoodEvent{
  final String daydescription;
  AddDayDescription({required this.daydescription});
  @override
  List<Object>get props => [daydescription];
}

class AddDayCategry extends MoodEvent{
  final String categry;
  AddDayCategry({required this.categry});
  @override
  List<Object>get props => [categry];
}

class AddDateTime extends MoodEvent{
  final DateTime dateTime;
  AddDateTime({required this.dateTime});
  @override
  List<Object>get props => [dateTime];
}

class AddDayImage extends MoodEvent{
  final String image;
  AddDayImage({required this.image});
  @override
  List<Object>get props => [image];
}

class AddMoodDataDFirebase extends MoodEvent{}
class ResetMoodStates extends MoodEvent{}
