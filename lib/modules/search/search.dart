import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/layout/news_layout/cubit_3/news_cubit.dart';
import 'package:project/layout/news_layout/cubit_3/news_states.dart';

import '../../shared/components/component.dart';

class Search extends StatelessWidget{
  var SearchController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<newscubit,newsstates>(
      listener: (context,state){},
      builder: (context,state){
        var cub=newscubit.get(context);
        var listitem=cub.search;
        return Scaffold(
          appBar: AppBar(),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: defaultFormField(
                    text: "Search",
                    controller: SearchController,
                    type: TextInputType.text,
                    icon: Icons.search,
                    validate: (String? value){
                      if(value!.isEmpty){
                        return "Search must not be empty";
                      }
                      else {
                        return null;
                      }
                    },
                  onChange: (value){
                      cub.Searchget(value);
                  }

                ),
              ),
              Expanded(
                child: ListView.separated(
                        itemBuilder: (context,index)=>newbulider(listitem[index],context),
                    separatorBuilder: (context,index)=>Container(
                      padding: EdgeInsetsDirectional.only(start: 20),
                      width: double.infinity,
                      height: 1,
                      color: Colors.grey[300],
                    ),
                    itemCount: listitem.length,
                    ),

                        ),

            ],
          ),
        );
      },
    );
  }
}