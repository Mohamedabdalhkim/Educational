import 'package:bloc/bloc.dart';
import 'package:customblocobserver/customblocobserver.dart';
import 'package:flutter/material.dart';
import 'package:project/modules/bmi/BMI.dart';
import 'package:project/modules/home/Home.dart';
import 'package:project/modules/user/User.dart';
import 'package:project/modules/login/login.dart';
import 'package:project/modules/message/message.dart';
import 'package:project/modules/bmi/test.dart';

import 'layout/home_layout/home_layout.dart';
import 'modules/bmi_res/BMI_RES.dart';
import 'modules/counter/counter.dart';

void main() {
  Bloc.observer = CustomizableBlocObserver(
    isDebugEnabled: true,
    debugShowEvent: true,
    debugShowState: true,
    debugShowTransition: true,
  );
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:home_layout(),
    );
  }

}