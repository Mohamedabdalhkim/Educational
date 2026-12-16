import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/layout/news_layout/cubit_3/news_cubit.dart';
import 'package:project/layout/news_layout/cubit_3/news_states.dart';
import 'package:project/shared/components/component.dart';
import 'package:project/shared/cubit_2/cubit_2.dart';

import '../../modules/search/search.dart';
class newslayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return
      BlocConsumer<newscubit,newsstates>(
          listener: (context , state){},
          builder: (context , state){
            var cubit =newscubit.get(context);
            return Scaffold(
              appBar: AppBar(
                titleSpacing: 20,
                title: Text(
                  "News App",
                ),
                actions: [
                  IconButton(
                    onPressed: (){
                      NavegatsTo(context, Search());
                    },
                    icon: Icon(Icons.search),
                  ),
                  IconButton(
                    onPressed: (){
                      appcubit.get(context).changethem();
                    },
                    icon: Icon(Icons.brightness_4_outlined),
                  )
                ],
              ),
              bottomNavigationBar: BottomNavigationBar(
                items:cubit.bottomitem ,
                currentIndex: cubit.current,
                onTap: (index){
                  cubit.changenave(index);
                },
              ),
              body: cubit.screens[cubit.current],
            );
          },


    );
  }
}