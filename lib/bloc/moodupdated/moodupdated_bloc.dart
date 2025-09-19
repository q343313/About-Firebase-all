import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import '../../allpaths.dart';
import '../../models/usermoodmodels.dart';
import '../../utils/enums.dart';

part 'moodupdated_event.dart';
part 'moodupdated_state.dart';

class MoodupdatedBloc extends Bloc<MoodUpdatedEvent, MoodUpdatedState> {
  final FirebaseAuthentications firebaseAuthentications;
  MoodupdatedBloc(this.firebaseAuthentications) : super(MoodUpdatedState()) {

    on<AddUpdatedDateTime>(_adddaydatetime);
    on<AddUpadatedDayCategry>(_adddaycategry);
    on<AddUpdatedDayImage>(_adddayimage);
    on<AddUpdatedDayDescription>(_adddaydesc);
    on<AddUpdatedDayTitle>(_adddaytitle);
    on<UpdatedUserData>(_updateduserdata);
    on<UpdatedUserId>(_adduserid);
    on<VisibleHideWidget>(_hidevisi);
    on<VisibleWidget>(_showvisibit);
    on<UpdatedMoodDataDFirebase>(_updatedmooddata);
    on<ResetUpdatedMoodStates>(_resetstate);
    on<DeleteMoodData>(_deletemooddata);

  }

_adduserid(UpdatedUserId event,Emitter<MoodUpdatedState>emit){
    emit(state.copyWith(userid: event.userid));
}

_updateduserdata(UpdatedUserData event,Emitter<MoodUpdatedState>emit){
    emit(state.copyWith(userdata: event.userdata));
}

_showvisibit(VisibleWidget event,Emitter<MoodUpdatedState>emit){
    emit(state.copyWith(visible: true));
}

_hidevisi(VisibleHideWidget event,Emitter<MoodUpdatedState>emit){
    emit(state.copyWith(visible: false));
}

  _adddaytitle(AddUpdatedDayTitle event,Emitter<MoodUpdatedState>emit){
    emit(state.copyWith(daytitle: event.daytitle));
  }

  _adddaydesc(AddUpdatedDayDescription event,Emitter<MoodUpdatedState>emit){
    emit(state.copyWith(daydescription: event.daydescription));
  }

  _adddayimage(AddUpdatedDayImage event,Emitter<MoodUpdatedState>emit){
    emit(state.copyWith(dayimage: event.image));
  }

  _adddaycategry(AddUpadatedDayCategry event,Emitter<MoodUpdatedState>emit){
    emit(state.copyWith(categry: event.categry));
  }

  _adddaydatetime(AddUpdatedDateTime event,Emitter<MoodUpdatedState>emit){
    emit(state.copyWith(dateTime: event.dateTime));
  }


  _updatedmooddata(UpdatedMoodDataDFirebase event,Emitter<MoodUpdatedState>emit)async{
    emit(state.copyWith(userMoodStates: UpdateUserMood.loading));
    try {

      final datatime = "${state.dateTime.day}-${state.dateTime.month}-${state.dateTime.year}";



      String title = state.daytitle == null || state.daytitle.isEmpty?state.userdata["daytitle"]:state.daytitle;
      String descrip = state.daydescription == null || state.daydescription.isEmpty?state.userdata["daydescription"]:state.daydescription;
      String dayimage = state.dayimage == null || state.dayimage.isEmpty?state.userdata["dayimage"]:state.dayimage;
      String daycat = state.categry == null || state.categry.isEmpty?state.userdata["daycategry"]:state.categry;
      String newdatetime = datatime == null || datatime.isEmpty?state.userdata["dateTime"]:datatime;


      UserMoodModel userMoodModel = UserMoodModel.fromJson({
        "daydescription":descrip,
        "daytitle": title,
        "dayimage": dayimage,
        "daycategry": daycat,
        "dateTime": newdatetime
      });

      await firebaseAuthentications.updatedusermooddata(state.userid,userMoodModel);


      emit(state.copyWith(userMoodStates: UpdateUserMood.success,message: "User Mood Data Updated Succesfully"));

    }on FirebaseException catch(e){
      emit(state.copyWith(userMoodStates: UpdateUserMood.failuer,message: "User Data Updated Faield"));
    }
  }

  _resetstate(ResetUpdatedMoodStates event,Emitter<MoodUpdatedState>emit){
    emit(state.copyWith(userMoodStates: UpdateUserMood.initial,daytitle: "",dayimage:"",daydescription: "",message: "",dateTime: DateTime.now()));
  }

  _deletemooddata(DeleteMoodData event,Emitter<MoodUpdatedState>emit)async{
    await firebaseAuthentications.deleteuserdata(state.userid);
    emit(state.copyWith(message: "USer Deleted Succesfully"));
  }
}
