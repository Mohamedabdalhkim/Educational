import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/shared/cubit_2/states_2.dart';
import 'package:project/shared/network/local/cach_helper/cach_helper.dart';
import 'package:sqflite/sqflite.dart';

import '../../modules/archive/archive.dart';
import '../../modules/done/done.dart';
import '../../modules/tasks/tasks.dart';
class appcubit extends Cubit<appstates> {
  int counter = 0;
  bool isshow=false ;
  IconData isfloating=Icons.edit ;

  List<Map> tt = [];
  List<Map> donel = [];
  List<Map> arch = [];

   late Database database;

  List <Widget> screens = [
    tasks(),
    done(),
    archive(),
  ];
  List <String> titles = [
    "Tasks",
    "Done",
    "Archive",
  ];

  appcubit() : super(appinit());

  static appcubit get(context) => BlocProvider.of(context);

  void change(int index) {
    counter = index;
    emit(appchange());
  }

  void createdatabase() async {
    database = await openDatabase(
      "todo.db",
      version: 1,
      onCreate: (database, version) async {
        print("database created");
        await database.execute(
            'CREATE TABLE tasks (id INTEGER PRIMARY KEY, title TEXT, date TEXT, time TEXT, status TEXT)');
        print("table created");
        emit(createdatac());
      },
      onOpen: (database) {
        getdata(database);
        print("database opened");
      },
    );
  }

  void getdata(database) {
    emit(indecatorapp());
    database.rawQuery("select * from tasks").then((value) {
       tt = [];
       donel = [];
       arch = [];
    value.forEach((element){
      if(element["status"]=="new")
        {
          tt.add(element);
        }
      else if(element["status"]=="done")
      {
        donel.add(element);
      }
      else
        {
          arch.add(element);
        }

      });
      emit(getdataf());
    });
  }

  Future insertdatabase({required String title,
    required String date,
    required String time,
  }) async {
    await database.transaction((txn) {
      return txn
          .rawInsert(
          'INSERT INTO tasks(title,date,time,status)VALUES ("$title","$date","$time","new")')
          .then((value) {
        print("$value inserted successfully");
      }).catchError((error) {
        print("error when inserting new record ${error.toString()}");
      });
    }).then((value) {
      emit(insertdata());
      getdata(database);
    });
  }
  void changeico(  show
  ,  floating){
    isshow=show;
    isfloating=floating;

    emit(changeicon());
  }
void updatedata ({
  required String stat,
  required int id
}) {
     database.rawUpdate(
    'UPDATE tasks SET status = ? WHERE id = ?',
    ['$stat', id],
  ).then((value){
       getdata(database);
       emit(dataupdate());

     });


  }
  void deletedata ({required int id}){
    database.rawDelete('DELETE FROM tasks WHERE id = ?', [
      id,
    ]).then((value){
      getdata(database);
      emit(datadelet());
    });
  }
  ThemeMode? themeData = ThemeMode.dark;
  bool isDark = false;
  void changethem({bool? fromshared}) {
    if(fromshared!=null){
      isDark=fromshared;
      emit(ChangeThemeState());

    }
    else{
      isDark = !isDark;
      Shared.setdata("isDark", isDark);
      emit(ChangeThemeState());
    }

  }
}