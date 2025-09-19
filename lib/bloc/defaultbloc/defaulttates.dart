


part of 'defaultbloc.dart';



class DefaultStates extends Equatable{

  final bool showpassword;

  final String message;

 const DefaultStates({this.showpassword = false,this.message = ""});
  DefaultStates copyWith({bool?showpassword,String?message}){
    return DefaultStates(
      showpassword: showpassword??this.showpassword,
      message: message??this.message
    );
  }
  @override
  List<Object>get props => [showpassword,message];
}