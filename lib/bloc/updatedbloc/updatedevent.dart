

part of 'updatedbloc.dart';

abstract class UpdatedEvent extends Equatable{
  @override
  List<Object>get props => [];
}

class AddUpdatedImages extends UpdatedEvent{
  final String image;
  AddUpdatedImages({required this.image});
  List<Object>get props => [];
}


class UpdatedUserProfile extends UpdatedEvent{}


