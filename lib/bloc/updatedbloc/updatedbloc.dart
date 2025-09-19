


import 'package:allaboutfirebase/allpaths.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'updatedstates.dart';
part 'updatedevent.dart';


class UpdatedBloc extends Bloc<UpdatedEvent,UpdatedStates>{
  UpdatedBloc():super(UpdatedStates()){
    on<AddUpdatedImages>(_updateduserimagw);
  }

  _updateduserimagw(AddUpdatedImages event,Emitter<UpdatedStates>emit)async{
    var pref = await SharedPreferences.getInstance();
    pref.setString("image", event.image);
    emit(state.copyWith(image: event.image));

  }

}