import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'counterstate.dart';

class countcubit extends Cubit<countstates>{
  countcubit():super(countinitialstate());
  static countcubit get(context){
    return BlocProvider.of(context);
  }
int count=0;
void mins(){
  count--;
  emit(counminsstate());
}
  void plus(){
    count++;
    emit(countplusstate());
  }
}