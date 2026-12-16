import 'package:shared_preferences/shared_preferences.dart';

class Shared{
   static late SharedPreferences pref;

  static init() async{
    pref=await SharedPreferences.getInstance();
  }
  static Future<bool> setdata(String key , bool value)async{
   return  await pref.setBool(key, value);
  }
 static  bool? getdatap(String key){
    return pref.getBool(key);
  }
}