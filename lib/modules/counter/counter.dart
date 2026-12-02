import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/modules/counter/cubit/counterstate.dart';

import 'cubit/countercubit.dart';

class counter extends StatelessWidget{



  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=>countcubit(),
      child: BlocConsumer<countcubit,countstates>(
        listener: (context,state){

        },
        builder: (context,state) {
          return Scaffold(
            appBar: AppBar(
              title: Text("Counter"),
              centerTitle: true,
              backgroundColor: Colors.teal,
            ),
            body: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(onPressed: (){
                    return countcubit.get(context).mins();
                  },
                    child: Text("Mins") ,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text("${countcubit.get(context).count}" ,
                        style: TextStyle(
                            fontSize: 50,
                            fontWeight: FontWeight.bold
                        )
                    ),
                  ),
                  TextButton(onPressed: (){
                    return countcubit.get(context).plus();

                  },
                    child: Text("Plus") ,
                  ),
                ],
              ),
            ),
          );
        }
      )
    );
  }
}


