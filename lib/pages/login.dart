
import 'package:flutter/material.dart';
import 'package:magrismart/pages/signup.dart';
import 'package:magrismart/service/widget_support.dart';

import 'package:random_string/random_string.dart';
import "package:firebase_auth/firebase_auth.dart";

import 'bottomnav.dart';


class LogIn extends StatefulWidget {
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LoginState();
}

class _LoginState extends State<LogIn> {
  String email = "", password = "", name = "";
  TextEditingController namecontroller = new TextEditingController();
  TextEditingController passwordcontroller = new TextEditingController();
  TextEditingController mailcontroller = new TextEditingController();

  userlogin() async {
    try {
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email!, password: password!);
      Navigator.push(context, MaterialPageRoute(builder: (context)=> BottomNav()));
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(
          "No user Found for that Email",
          style: TextStyle(fontSize: 18.0, color: Colors.black),
        )));
      } else if (e.code == 'wrong-password') {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(
              "Wrong Password Provided by User",
              style: TextStyle(fontSize: 18.0, color: Colors.black),
            )));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Stack(
          children: [
            Container(
              height:  MediaQuery.of(context).size.height/2.5,
              padding: EdgeInsets.only(top: 30.0),
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  color: Color(0xffffefbf), borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40))
              ),
              child: Column(
                children: [
                  Image.asset(
                    "images/fslogo.png",
                    height: 180,
                    fit: BoxFit.fill,
                    width: 500,
                  ),
                  Image.asset("images/logo.png", width: 150, height: 50, fit: BoxFit.cover,),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: MediaQuery.of(context).size.height/3.0, left: 20.0, right: 20.0),
              child: Material(
                elevation: 3.0,
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: EdgeInsets.only(left: 20.0, right: 20.0),
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                  height: MediaQuery.of(context).size.height/1.6,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20.0,),
                      Center(
                        child: Text("LogIn", style: AppWidget.headlineTextFieldStyle(),
                        ),
                      ),
                      //email
                      SizedBox(height: 20.0,),
                      Text("Email",
                        style: AppWidget.priceTextFeildStle(),),
                      SizedBox(height: 5.0,),
                      Container(
                        decoration: BoxDecoration(
                            color: Color(0xFFececf8), borderRadius: BorderRadius.circular(10)
                        ),
                        child: TextField(
                          controller: mailcontroller,
                          decoration: InputDecoration(
                              border: InputBorder.none, hintText: "Enter your Email",
                              prefixIcon: Icon(Icons.mail_outline)
                          ),
                        ),
                      ),

                      //Password
                      SizedBox(height: 20.0,),
                      Text("Password", style: AppWidget.priceTextFeildStle(),),
                      SizedBox(height: 5.0,),
                      Container(
                        decoration: BoxDecoration(
                            color: Color(0xFFececf8), borderRadius: BorderRadius.circular(10)
                        ),
                        child: TextField(
                          controller: passwordcontroller,
                          decoration: InputDecoration(
                              border: InputBorder.none, hintText: "Enter Password", prefixIcon: Icon(Icons.password_outlined)
                          ),
                        ),
                      ),
                      SizedBox(height: 10.0,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text("Fogot Password?", style: AppWidget.SimpleTextFieldStyle(),)
                        ],),
                      SizedBox(height: 20.0,),
                      GestureDetector(
                        onTap: (){
                          if(mailcontroller.text!="" && passwordcontroller.text!=""){
                            setState(() {
                              email = mailcontroller.text;
                              password = passwordcontroller.text;
                            });
                            userlogin();
                          }

                        },
                        child: Center(
                          child: Container(
                              height: 50,
                              width: 200,
                              decoration: BoxDecoration(color: Color(0xFF1B5E20), borderRadius: BorderRadius.circular(50)),
                              child: Center( child: Text("Log In", style: AppWidget.boldwhiteTextFieldStyle()),
                              )
                          ),
                        ),
                      ),
                      SizedBox(height: 30.0,),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Don't have an Account?", style: AppWidget.SimpleTextFieldStyle(),
                            ),
                            SizedBox(width: 10.0,),
                            GestureDetector(
                              onTap: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=> Signup()));
                              },
                              child: Text("SignUp", style: AppWidget.boldTextFeildStle(),),
                            ),
                          ]

                      ),
                    ],),
                ),

              ),
            ),
          ],
        ),
      ),
    );
  }
}