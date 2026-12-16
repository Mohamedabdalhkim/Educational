import 'package:bloc/bloc.dart';
import 'package:customblocobserver/customblocobserver.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:project/layout/news_layout/cubit_3/news_cubit.dart';
import 'package:project/layout/news_layout/cubit_3/news_states.dart';
import 'package:project/modules/bmi/BMI.dart';
import 'package:project/modules/home/Home.dart';
import 'package:project/modules/user/User.dart';
import 'package:project/modules/login/login.dart';
import 'package:project/modules/message/message.dart';
import 'package:project/modules/bmi/test.dart';
import 'package:project/shared/cubit_2/cubit_2.dart';
import 'package:project/shared/cubit_2/observer.dart';
import 'package:project/shared/cubit_2/states_2.dart';
import 'package:project/shared/network/local/cach_helper/cach_helper.dart';
import 'package:project/shared/network/remote/dio/newdio.dart';

import 'layout/home_layout/home_layout.dart';
import 'layout/news_layout/news_layout.dart';
import 'modules/bmi_res/BMI_RES.dart';
import 'modules/counter/counter.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  newdio.init();
  await Shared.init();
  Bloc.observer = CustomizableBlocObserver(
    isDebugEnabled: true,
    debugShowEvent: true,
    debugShowState: true,
    debugShowTransition: true,

  );
  Bloc.observer = MyBlocObserver();
  runApp( MyApp());
}


class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var isdark=Shared.getdatap("isDark");
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => appcubit()..changethem(fromshared: isdark),),
          BlocProvider(create: (context) => newscubit()..getdata(),)
        ],
        child:
       BlocBuilder<appcubit, appstates>(
        builder: (context, state) {
          var cubit = appcubit.get(context);

          return MaterialApp(
            debugShowCheckedModeBanner: false,

            theme: ThemeData(
              brightness: Brightness.light,
              primarySwatch: Colors.deepOrange,
              scaffoldBackgroundColor: Colors.white,

              appBarTheme: AppBarTheme(
                surfaceTintColor: Colors.white,
                backgroundColor: Colors.white,
                elevation: 0,
                iconTheme: IconThemeData(
                  color: Colors.black,
                  size: 30,
                ),
                titleTextStyle: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                ),
                systemOverlayStyle: SystemUiOverlayStyle(
                  statusBarColor: Colors.white,
                  statusBarIconBrightness: Brightness.dark,
                ),
              ),

              bottomNavigationBarTheme:
              BottomNavigationBarThemeData(
                unselectedItemColor: Colors.grey,
                selectedItemColor: Colors.deepOrange,
                type: BottomNavigationBarType.fixed,
                showUnselectedLabels: true,
                backgroundColor: Colors.white,
              ),

              textTheme: TextTheme(
                bodyLarge: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),

            darkTheme: ThemeData(
              brightness: Brightness.dark,
              primarySwatch: Colors.deepOrange,
              scaffoldBackgroundColor: HexColor("333739"),

              appBarTheme: AppBarTheme(
                backgroundColor: HexColor("333739"),
                elevation: 0,
                iconTheme: IconThemeData(
                  color: Colors.white,
                  size: 30,
                ),
                titleTextStyle: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                ),
                systemOverlayStyle: SystemUiOverlayStyle(
                  statusBarColor: HexColor("333739"),
                  statusBarIconBrightness: Brightness.light,
                ),
              ),

              bottomNavigationBarTheme:
              BottomNavigationBarThemeData(
                unselectedItemColor: Colors.grey,
                selectedItemColor: Colors.deepOrange,
                type: BottomNavigationBarType.fixed,
                showUnselectedLabels: true,
                backgroundColor: HexColor("333739"),
              ),

              textTheme: TextTheme(
                bodyLarge: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),

            themeMode: cubit.isDark ? ThemeMode.dark : ThemeMode.light,

            home: newslayout(),
          );
        },
      ),
    );
  }
}
