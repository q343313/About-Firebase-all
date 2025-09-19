

part of 'updatedbloc.dart';



class UpdatedStates extends Equatable{

  final String image;
  const UpdatedStates({this.image = ""});
  UpdatedStates copyWith({
    String?image
}){
    return UpdatedStates(
      image: image??this.image
    );
  }

  @override
  List<Object>get props => [image];
}