import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:project/modules/done/done.dart';
import 'package:project/modules/tasks/tasks.dart';
import 'package:project/shared/cubit_2/cubit_2.dart' show titles, counter;
import 'package:sqflite/sqflite.dart';

import '../../modules/archive/archive.dart';
import '../../shared/components/component.dart';
import '../../shared/components/constant.dart';
import '../../shared/cubit_2/cubit_2.dart';
import '../../shared/cubit_2/states_2.dart';

class home_layout extends StatelessWidget {


var keyscaffold=GlobalKey<ScaffoldState>();

TextEditingController titlecontroller = TextEditingController();
TextEditingController datecontroller = TextEditingController();
TextEditingController timecontroller = TextEditingController();
var formkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    return BlocProvider(
      create: (context)=>appcubit()..createdatabase(),
      child: BlocConsumer<appcubit,appstates>(
        listener: (context,state){
          if(state is insertdata)
            {
              Navigator.pop(context);
            }
        },
        builder: (context,state){
          appcubit cubit=appcubit.get(context);
          return Scaffold(
            key: keyscaffold,
            appBar: AppBar(
              backgroundColor: Colors.black,
              title: Text(cubit.titles[cubit.counter],
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 25
                ),
              ),
            ),
            floatingActionButton: FloatingActionButton(onPressed: () {
              if(cubit.isshow==true){
                if(formkey.currentState!.validate()){
                  cubit.insertdatabase(
                      title: titlecontroller.text,
                      date: datecontroller.text,
                      time: timecontroller.text
                  ).then((value){

                   cubit.changeico(false, Icons.edit);
                  });
                }

              }
              else{

                keyscaffold.currentState!.showBottomSheet(elevation: 50,
                        (context){
                      return Form(
                        key: formkey,
                        child: Container(
                          padding: EdgeInsets.all(20),
                          child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                defaultFormField(
                                  controller: titlecontroller,
                                  validate: (String?value){
                                    if(value!.isEmpty){
                                      return "title must not be empty";
                                    }
                                    return null;
                                  },
                                  icon: Icons.title,
                                  type: TextInputType.text,
                                  text: "Task Title",
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                defaultFormField(
                                  onTap: (){
                                    showDatePicker(
                                        context: context,
                                        firstDate: DateTime.now(),
                                        initialDate: DateTime.now(),
                                        lastDate: DateTime.parse("2027-05-31")
                                    ).then((value){
                                      datecontroller.text=DateFormat().add_yMMMd().format(value!);
                                      print(value.toString());
                                    });
                                  },
                                  controller: datecontroller,
                                  validate: (String?value){
                                    if(value!.isEmpty){
                                      return "date must not be empty";
                                    }
                                    return null;
                                  },
                                  icon: Icons.calendar_today,
                                  type: TextInputType.text,
                                  text: "Task Date",
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                defaultFormField(
                                  onTap: (){
                                    showTimePicker(context: context, initialTime: TimeOfDay.now()).then((value){
                                      timecontroller.text=value!.format(context).toString();
                                      print(value.toString());
                                    });

                                  },
                                  controller: timecontroller,
                                  validate: (String?value){
                                    if(value!.isEmpty){
                                      return "Time must not be empty";
                                    }
                                    return null;
                                  },
                                  icon: Icons.watch_later_outlined,
                                  type: TextInputType.text,
                                  text: "Task Time",
                                ),
                              ]
                          ),
                        ),
                      );
                    }).closed.then((value)
                {
                  cubit.changeico(false, Icons.edit);
                });
               cubit.changeico(true, Icons.add);


              }

            },
              child: Icon(
              cubit.isfloating,
              color: Colors.white,
            ),
              backgroundColor: Colors.black,
            ),
            bottomNavigationBar: BottomNavigationBar(items:
            [
              BottomNavigationBarItem(icon: Icon(Icons.menu),
                label: "Tasks",
              ),
              BottomNavigationBarItem(icon: Icon(Icons.check_circle),
                label: "Done",
              ),
              BottomNavigationBarItem(icon: Icon(Icons.archive_outlined),
                label: "Archive",
              ),
            ],
              selectedItemColor: Colors.red,
              elevation: 50,
              currentIndex: cubit.counter,
              onTap: (index){
              cubit.change(index);
              },
            ),
            body: ConditionalBuilder(
              condition: state is! indecatorapp,
              builder: (context){
                return cubit.screens[cubit.counter];
              },
              fallback: (context){
                return Center( child: CircularProgressIndicator(color: Colors.black,));
              },
            ),
          );
        }

      ),
    );
  }
  // Future<String> getname() async{
  //   return "Mohamed";
  //   }

  //   Future insertdatabase(
  //       {required String title,
  //         required String date,
  //         required String time,
  //       }
  //       ) async{
  // await database.transaction((txn){
  //   return txn.rawInsert('INSERT INTO tasks(title,date,time,status)VALUES ("$title","$date","$time","new")').then((value){
  //     print("$value inserted successfully");
  //   }).catchError((error){
  //     print("error when inserting new record ${error.toString()}");
  //   });
  // });
  //   }
  //

}