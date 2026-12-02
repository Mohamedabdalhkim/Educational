import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/shared/components/component.dart';
import 'package:project/shared/cubit_2/cubit_2.dart';
import 'package:project/shared/cubit_2/states_2.dart';

import '../../shared/components/constant.dart';

class tasks extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<appcubit,appstates>(
      listener: (context,state){},
      builder: (context,state){
        var t=appcubit.get(context).tt;

        return conditionalwidget(appcubit.get(context).tt);
      }
    );
  }
}