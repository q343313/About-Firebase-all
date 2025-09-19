



import 'package:allaboutfirebase/bloc/themebloc/themestates.dart';
import 'package:bloc/bloc.dart';

class ThemeCubit extends Cubit<ThemeStates>{
  ThemeCubit():super(LightThemeStates());

  toggletheme(){
    if(state is LightThemeStates){
      emit(DarkThemeStates());
    }else {
      emit(LightThemeStates());
    }
  }

  lighttheme(){
    if(state is DarkThemeStates){
      emit(LightThemeStates());
    }else {
      emit(LightThemeStates());
    }
  }

  darktheme(){
    if(state is LightThemeStates){
      emit(DarkThemeStates());
    }else{
      emit(DarkThemeStates());
    }
  }
}