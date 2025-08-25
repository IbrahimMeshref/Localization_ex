import 'dart:io';
import 'dart:ui';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'lang_state.dart';

class LangCubit extends Cubit<LangState> {
  LangCubit() : super(LangInitial());

  var locale = Locale(Platform.localeName.substring(0,2));


  void changeLanguage() {
    if(locale==Locale('en')){
      locale = Locale('ar');
    }else{
      locale = Locale('en');
    }
    emit(ChangeLanguage());
  }
}
