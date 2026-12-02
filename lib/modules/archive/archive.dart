import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/components/component.dart';
import '../../shared/cubit_2/cubit_2.dart';
import '../../shared/cubit_2/states_2.dart';

class archive extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return  BlocConsumer<appcubit,appstates>(
        listener: (context,state){},
        builder: (context,state){
          var c=appcubit.get(context).arch;

          return  conditionalwidget(appcubit.get(context).arch);
        }
    );

  }
}