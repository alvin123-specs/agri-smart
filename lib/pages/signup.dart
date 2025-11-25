
import "package:firebase_auth/firebase_auth.dart";
import "package:flutter/material.dart";
import 'package:cloud_firestore/cloud_firestore.dart';
import "package:magrismart/service/widget_support.dart";
import 'package:random_string/random_string.dart';
import "../service/database.dart";
import "../service/shared_pref.dart";
import "bottomnav.dart";
import "login.dart";

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  String email = "", password = "", name = "";
  TextEditingController namecontroller = new TextEditingController();
  TextEditingController passwordcontroller = new TextEditingController();
  TextEditingController mailcontroller = new TextEditingController();

  registration() async {
    if (password != null &&
        namecontroller.text != "" &&
        mailcontroller.text != "") {
      try {
        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(email: email, password: password);
        String Id= randomAlphaNumeric(10);

        Map<String, dynamic> userInfoMap={
          "Name": namecontroller.text,
          "Email":  mailcontroller.text,
          "Id": Id,
        };
        await SharedpreferenceHelper().saveUserEmail(email);
        await SharedpreferenceHelper().saveUserName(namecontroller.text);
        await DatabaseMethods().addUserDetails(userInfoMap, Id);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: Colors.green,
            content: Text(
              "Rigestered Successfully ",
              style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold
              ),
            )));
        Navigator.push(context, MaterialPageRoute(builder: (context)=>BottomNav()));
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak password') {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Colors.orangeAccent,
              content: Text(
                "Password Provided is too weak",
                style: TextStyle(fontSize: 18.0
                ),
              )));
        } else if (e.code == "email-already-in-use") {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Colors.orangeAccent,
              content: Text(
                "Account Already Exist",
                style: TextStyle(fontSize: 18.0),
              )));
        }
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
                        child: Text("SignUp",
                          style: AppWidget.headlineTextFieldStyle(),
                        ),
                      ),
                      SizedBox(height: 20.0,),
                      Text("Name", style: AppWidget.priceTextFeildStle(),),
                      SizedBox(height: 5.0,),
                      Container(
                        decoration: BoxDecoration(
                            color: Color(0xFFececf8), borderRadius: BorderRadius.circular(10)
                        ),
                        child: TextField(
                          controller: namecontroller,

                          decoration: InputDecoration(
                              border: InputBorder.none, hintText: "Enter Name",
                              prefixIcon: Icon(Icons.person_outline)
                          ),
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
                          obscureText: true,

                          decoration: InputDecoration(
                              border: InputBorder.none, hintText: "Enter Password",
                              prefixIcon: Icon(Icons.password_outlined)
                          ),),
                      ),
                      SizedBox(height: 30.0,),

                      GestureDetector(
                        onTap: (){
                          if(namecontroller.text!="" && mailcontroller.text!="" && passwordcontroller.text!= ""){
                            setState(() {
                              name= namecontroller.text;
                              email= mailcontroller.text;
                              password= passwordcontroller.text;
                            });
                            registration();
                          }
                        },
                        child: Center(
                          child: Container(
                              height: 50,
                              width: 200,
                              decoration: BoxDecoration(color: Color(0xFF1B5E20), borderRadius: BorderRadius.circular(50)),
                              child: Center( child: Text("Sign Up", style: AppWidget.boldwhiteTextFieldStyle()),
                              )
                          ),
                        ),
                      ),


                      SizedBox(height: 30.0,),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Alreay have an Account?", style: AppWidget.SimpleTextFieldStyle(),
                            ),
                            SizedBox(width: 10.0,),
                            GestureDetector(
                              onTap: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=> LogIn()));
                              },
                              child: Text("Login", style: AppWidget.boldTextFeildStle(),),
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