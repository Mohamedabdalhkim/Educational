import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:project/modules/bmi_res/BMI_RES.dart';

class test extends StatefulWidget{
  @override
  State<test> createState() => _testState();
}
double height =180;
int weight =60;
int age =26;
bool ismale=true;
class _testState extends State<test> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("BMI CALAULATOR",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: (){
                        setState(() {
                          ismale=true;
                        });
                      },
                      child: Container(
                        padding: EdgeInsetsDirectional.only(top: 18),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color:ismale? Colors.redAccent:Colors.grey[400],
                        ),
                        child: Column(
                          children: [
                            Image(image: AssetImage("assets/image/male.jpg"),
                              width: 100,
                              height: 100,
                            ),
                            SizedBox(
                              height: 10,
                            ),

                            Text("MALE",
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: (){
                        setState(() {
                          ismale=false;
                        });
                      },
                      child: Container(
                        padding: EdgeInsetsDirectional.only(top: 18),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: !ismale? Colors.redAccent:Colors.grey[400],
                        ),
                        child: Column(
                          children: [
                            Image(image: AssetImage("assets/image/female.png"),
                              width: 100,
                              height: 100,
                            ),
                            SizedBox(
                              height: 10,
                            ),

                            Text("FEMALE",
                              style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: EdgeInsetsDirectional.only(top: 18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.grey[400],
                ),
                child: Column(
                  children: [
                    Text("HEIGHT",
                      style: TextStyle(
                          fontSize: 25,
                      ),
                      ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text("${height.round()}",
                          style: TextStyle(
                            fontSize: 35,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                        Text("cm",
                          style: TextStyle(
                              fontSize: 15,

                          ),
                        ),
                      ],
                    ),
                    Slider(value: height,
                        min: 80,
                        max: 220,
                        onChanged: (value) {
                      setState(() {
                        height = value;
                      });
                      print(value.round());
                        }
                    )
                  ],
                ),

              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsetsDirectional.only(top: 18),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey[400],
                      ),
                      child: Column(
                        children: [
                          Text("WEIGHT",
                            style: TextStyle(
                              fontSize: 25,
                            ),
                          ),

                          Text("$weight",
                            style: TextStyle(
                                fontSize: 35,
                                fontWeight: FontWeight.bold
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              FloatingActionButton(onPressed: (){
                                setState(() {
                                  weight++;
                                });
                              },
                                child: Icon(Icons.add),
                                mini: true,),
                              FloatingActionButton(onPressed: (){
                                setState(() {
                                  weight--;
                                });
                              },
                                child: Icon(Icons.remove),
                                mini: true,)
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsetsDirectional.only(top: 18),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey[400],
                      ),
                      child: Column(
                        children: [
                          Text("AGE",
                            style: TextStyle(
                              fontSize: 25,
                            ),
                          ),

                          Text("$age",
                            style: TextStyle(
                                fontSize: 35,
                                fontWeight: FontWeight.bold
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              FloatingActionButton(onPressed: (){
                                setState(() {
                                  age++;
                                });
                              },
                                child: Icon(Icons.add),
                                mini: true,),
                              FloatingActionButton(onPressed: (){
                                setState(() {
                                  age--;
                                });
                              },
                                child: Icon(Icons.remove),
                                mini: true,)
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.redAccent,
            ),
            child: MaterialButton(onPressed: (){
              var result = weight / (height/100 * height/100);
              print(result.round());
              Navigator.push(context,
                MaterialPageRoute(builder: (context){
                  return bmires(result: result.round(), isMale: ismale, age: age);
                })
              );
            },
              child: Text("CALCULATE",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                ),
              ),
            ),
          )


        ],
      ),

    );
  }
}