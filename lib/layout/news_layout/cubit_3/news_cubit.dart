import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/layout/news_layout/cubit_3/news_states.dart';
import 'package:project/models/sciences/sciences.dart';
import 'package:project/models/sports/sports.dart';
import 'package:project/modules/businesses/businesses.dart';

import '../../../models/settings/setting.dart';
import '../../../shared/network/remote/dio/newdio.dart';
//https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=5b2d1a92ac894db983fcb01b2eedb998
class newscubit extends Cubit<newsstates>{
  newscubit():super(newsintial());
  static newscubit get(context)=>BlocProvider.of(context);
  int current=0;
  List<BottomNavigationBarItem>bottomitem=[
    BottomNavigationBarItem(icon: Icon(Icons.business),label: "Business"),
    BottomNavigationBarItem(icon: Icon(Icons.sports),label: "sports"),
    BottomNavigationBarItem(icon: Icon(Icons.science),label: "science"),


  ];
  List<Widget>screens=[
    business(),
    sport(),
    science(),
  ];
  List<dynamic>busines=[];
  List<dynamic>sports=[];
  List<dynamic>sciences=[];
  void changenave(int index)
  {
    if(index==1){
      getdatasport();
    }
    else if(index==2) {
      getdatascience();
    }
    current=index;
    emit(buttonnav());
  }
  void getdata(){
    emit(getdataloading());
    newdio.getdata( url: "v2/top-headlines",
        quiry: {"country":"us",
          "category":"business",
          "apiKey":"5b2d1a92ac894db983fcb01b2eedb998"
    }
    ).then((value){
      busines=value.data["articles"];
      print(busines[0]["title"]);
      emit(datascuss());
    }).catchError((error){
      print(error.toString());
      emit(dataerror(erorr: error.toString()));
    });

  }
  void getdatasport() {
    emit(getdataloadingsport());
    if (sports.length == 0) {

      newdio.getdata( url: "v2/top-headlines",
          quiry: {"country":"us",
            "category":"sports",
            "apiKey":"5b2d1a92ac894db983fcb01b2eedb998"
          }
      ).then((value){
        sports=value.data["articles"];
        print(sports[0]["title"]);
        emit(datascusssport());
      }).catchError((error){
        print(error.toString());
        emit(dataerrorsport(erorr: error.toString()));
      });

    }
    else{emit(datascusssport());}
  }
  void getdatascience(){
    emit(getdataloadingscience());
    if(sciences.length==0) {
      newdio.getdata(url: "v2/top-headlines",
          quiry: {"country": "us",
            "category": "science",
            "apiKey": "5b2d1a92ac894db983fcb01b2eedb998"
          }
      ).then((value) {
        sciences = value.data["articles"];
        print(sciences[0]["title"]);
        emit(datascussscience());
      }).catchError((error) {
        print(error.toString());
        emit(dataerrorscience(erorr: error.toString()));
      });
    }
      else{emit(datascussscience());}

  }

  ThemeMode? themeData = ThemeMode.dark;
  bool isDark = false;

  List <dynamic> search=[];

  void Searchget(String value){
    emit(getdataloadingscearch());

      newdio.getdata(url: "v2/everything",
          quiry: {"q": "$value",
            "apiKey": "5b2d1a92ac894db983fcb01b2eedb998"
          }
      ).then((value) {
        search = value.data["articles"];
        print(search[0]["title"]);

      }).catchError((error) {
        print(error.toString());
        emit(dataerrorscearch(erorr: error.toString()));
      });

    emit(datascussscearch());

  }
}