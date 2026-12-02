import 'package:flutter/material.dart';

import '../../shared/components/component.dart';
var emailController = TextEditingController();
var passwordcontroller = TextEditingController();
var formkey = GlobalKey<FormState>();
class login extends StatefulWidget {

   login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  bool ispassword = true;

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: Stack(

        children: [
          Image(image: AssetImage("assets/image/Ain Shams Faculty of Science Campus.png"),
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Center(
                child: Container(
                  padding: EdgeInsets.all(20),
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                  child: Form(
                    key: formkey ,
                    child: Center(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Login" ,
                              style: TextStyle(
                                fontSize: 50,
                                fontWeight: FontWeight.bold
                              ),
                            ),
                            SizedBox(
                              height: 40,
                            ),
                            Card(
                              elevation: 10,
                              child: defaultFormField(
                                controller: emailController,
                                type: TextInputType.emailAddress,
                                validate: (String?value){
                                  if(value!.isEmpty){
                                    return "Please enter your email address";
                                  }
                                  return null;
                                },
                                icon: Icons.email,
                                text: "Email Address",
                                onSubmit: (value){
                                  print(value);
                                },
                                onChange: (value){
                                  print(value);
                                },
                              ),

                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Card(
                              elevation: 10,
                            child: defaultFormField(controller: passwordcontroller,
                                type: TextInputType.visiblePassword,
                                icon: Icons.lock,
                                text: "Password",
                                validate: (value){
                              if(value!.isEmpty){
                                return "Password is too short";
                              }
                              return null;
                              },
                              isPassword: ispassword,
                                suffixPressed: (){
                                  setState(() {
                                    ispassword = !ispassword;
                                  });
                                },
                              suffix: ispassword?Icons.visibility_off:Icons.visibility,

                              onSubmit: (value){
                                print(value);
                                },
                              onChange: (value){
                              print(value);
                              }


                            ),
                            ),
                            SizedBox(
                              height: 30,

                            ),
                            mainbotton(width: double.infinity,
                                function: (){
                              if(formkey.currentState!.validate()){
                                print(emailController.text);
                                print(passwordcontroller.text);
                              }

                                },
                                text: "Login",
                              border: 20,
                            ),
                            SizedBox(
                              height: 15,

                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Don\'t have an account?"),
                                TextButton(onPressed: (){

                                },
                                    child: Text("Register Now")
                                )
                              ],
                            )
                          ]
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      )
    );
  }
}