
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:project/shared/cubit_2/cubit_2.dart';

import '../../layout/news_layout/cubit_3/news_cubit.dart';
import '../../modules/web_view/web_view.dart';

Widget mainbotton({
  required double width,
  Color color = Colors.lightBlue,
  double border = 0,
  required VoidCallback function,
  bool isUpperCase = true,
  required String text,
}) {
  return Container(
    width: width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(border),
      color: color,
    ),

    child: MaterialButton(
      onPressed: function,
      child: Text(
        isUpperCase ? text.toUpperCase() : text,
        style: const TextStyle(
          fontSize: 35,
          color: Colors.white,
        ),
      ),
    ),
  );
}
Widget defaultFormField({
  required TextEditingController? controller,
  required TextInputType type,
  ValueChanged<String>? onSubmit,
  ValueChanged<String>? onChange,
  Function? onTap,
  bool isPassword = false,
  required IconData icon ,
  required String text,
  IconData? suffix,
  VoidCallback? suffixPressed,
  required String? Function(String?) validate
}
    )=> TextFormField(


  controller: controller,
  keyboardType: TextInputType.emailAddress,
  onFieldSubmitted: onSubmit,
  onChanged: onChange,
  onTap: (){
    onTap!();
  },
  obscureText: isPassword,
  validator: validate,
  decoration: InputDecoration(
    prefixIcon: Icon(icon),
    labelText: text,
    border: OutlineInputBorder(),
    suffixIcon: suffix==null?null:IconButton(onPressed:suffixPressed, icon: Icon(suffix)),
  ),
);


Widget showtask (Map ta ,context ){
  return Dismissible(
    key: Key(ta["id"].toString()),
    onDismissed: (direction){
      appcubit.get(context).deletedata(id: ta["id"]);
    },
    child: Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
          children: [
            CircleAvatar(
              radius: 40,
              child: Text(
                "${ta["time"]}",
                style: TextStyle(
                  color: Colors.white,
                ),

              ),
              backgroundColor: Colors.black,
            ),
            SizedBox(
              width: 20,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "${ta["title"]}",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "${ta["date"]}",
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                ],
              ),
            ),

            IconButton(onPressed: (){
              appcubit.get(context).updatedata(stat: "done", id: ta["id"]);
            }, icon: Icon(Icons.check_box,color: Colors.red,)),
            IconButton(onPressed: (){
              appcubit.get(context).updatedata(stat: "archive", id: ta["id"]);
            }, icon: Icon(Icons.archive,color: Colors.black45,)),
          ]
      ),
    ),
  );
}

Widget conditionalwidget(List<Map> l)=> ConditionalBuilder(
  condition:l.length>0 ,
  builder: (context)=>ListView.separated(itemBuilder: (context,index)=>showtask(l[index],context),
    separatorBuilder: (context,index)=>Container(
      padding: EdgeInsetsDirectional.only(start: 20),
      width: double.infinity,
      height: 1,
      color: Colors.grey[300],
    ),
    itemCount: l.length,
  ),
  fallback: (context)=>Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.menu,size: 100,color: Colors.grey,),
        Text("No Tasks Yet, Please Add Some Tasks",style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),)
      ],
    ),
  ),
);

Widget newbulider(artical,context){
  // print(Theme.of(context).brightness);
  // print(Theme.of(context).textTheme.bodyLarge?.color);
  return InkWell(
    onTap: (){
      NavegatsTo(context, WebViews(artical["url"]));
    },
    child: Padding(
      padding: const EdgeInsets.all(15.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 160,
            height: 120,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(image: NetworkImage("${artical["urlToImage"]}"),
                    fit: BoxFit.cover
                )
            ),
          ),
          SizedBox(width: 20,),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${artical["title"]}",
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style:
                  //TextStyle(
                  //   fontSize: 18,
                  //   fontWeight: FontWeight.w600,
                  //   color: newscubit.get(context).themeData == ThemeMode.dark
                  //       ? Colors.white
                  //       : Colors.black,
                  // ),
                  Theme.of(context).textTheme.bodyLarge,
    
                ),
                Text("${artical["publishedAt"]}",
                  style: TextStyle(
                      color: Colors.grey
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    ),
  );

}

void NavegatsTo (context, Widget){
    Navigator.push(context,
      MaterialPageRoute(builder: (context){
        return Widget ;
      })
  );
}
