


import 'package:allaboutfirebase/allpaths.dart';
import 'package:allaboutfirebase/models/usermoodmodels.dart';
import 'package:allaboutfirebase/utils/enums.dart';
import 'package:equatable/equatable.dart';

part 'moodstates.dart';
part 'moodevents.dart';


class MoodBloc extends Bloc<MoodEvent,MoodStates>{
  final FirebaseAuthentications firebaseAuthentications;
  MoodBloc(this.firebaseAuthentications):super(MoodStates()){
    on<AddDateTime>(_adddaydatetime);
    on<AddMoodDataDFirebase>(_addmooddata);
    on<AddDayCategry>(_adddaycategry);
    on<AddDayImage>(_adddayimage);
    on<AddDayDescription>(_adddaydesc);
    on<AddDayTitle>(_adddaytitle);
    on<ResetMoodStates>(_resetstate);
  }

  _adddaytitle(AddDayTitle event,Emitter<MoodStates>emit){
    emit(state.copyWith(daytitle: event.daytitle));
  }

  _adddaydesc(AddDayDescription event,Emitter<MoodStates>emit){
    emit(state.copyWith(daydescription: event.daydescription));
  }

  _adddayimage(AddDayImage event,Emitter<MoodStates>emit){
    emit(state.copyWith(dayimage: event.image));
  }

  _adddaycategry(AddDayCategry event,Emitter<MoodStates>emit){
    emit(state.copyWith(categry: event.categry));
  }

  _adddaydatetime(AddDateTime event,Emitter<MoodStates>emit){
    emit(state.copyWith(dateTime: event.dateTime));
  }


_addmooddata(AddMoodDataDFirebase event,Emitter<MoodStates>emit)async{
    emit(state.copyWith(userMoodStates: UserMoodStates.loading));
    try {

      final datatime = "${state.dateTime.day}-${state.dateTime.month}-${state.dateTime.year}";

      UserMoodModel userMoodModel = UserMoodModel.fromJson({
            "daydescription":state.daydescription,
            "daytitle": state.daytitle,
            "dayimage": state.dayimage,
            "daycategry": state.categry,
            "dateTime": datatime
      });

      await firebaseAuthentications.addmooddatainfirebase(userMoodModel);
      emit(state.copyWith(userMoodStates: UserMoodStates.success,message: "User Mood Data Added Succesfully"));

    }on FirebaseException catch(e){
      emit(state.copyWith(userMoodStates: UserMoodStates.failuer,message: "User Data Added Faield"));
    }
}

  _resetstate(ResetMoodStates event,Emitter<MoodStates>emit){
    emit(state.copyWith(userMoodStates: UserMoodStates.initial,daytitle: "",dayimage:"",daydescription: "",message: "",dateTime: DateTime.now()));
  }

}
