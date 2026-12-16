import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/layout/news_layout/cubit_3/news_cubit.dart';
import 'package:project/layout/news_layout/cubit_3/news_states.dart';

import '../../shared/components/component.dart';

class business extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<newscubit,newsstates>(
      listener: (context, state){},
      builder: (context ,state){
        var cub=newscubit.get(context);
       List listitem= cub.busines;
        return ConditionalBuilder(
            condition: listitem.length>0,
            builder: (context)=> ListView.separated(
              physics: BouncingScrollPhysics(),
                itemBuilder: (context,index)=>newbulider(listitem[index],context),
                separatorBuilder: (context,index)=>Container(
                  padding: EdgeInsetsDirectional.only(start: 20),
                  width: double.infinity,
                  height: 1,
                  color: Colors.grey[300],
                ),
                itemCount: listitem.length
            ),
            fallback: (context)=>Center(child: CircularProgressIndicator(
              color: Colors.deepOrange,
            ))
        );
      },
    );
  }
}
