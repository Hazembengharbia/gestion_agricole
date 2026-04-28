import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:g_agricole/forgetPossword.dart';
import 'package:g_agricole/pages/home.dart';
import 'package:g_agricole/pages/registre.dart';
import 'package:g_agricole/services/Agriculteur_services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';

import 'navigationAgriculteur.dart';





ServAgriculteur _authServiceAgriculteur =ServAgriculteur();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
final loginKey = GlobalKey<FormState>();

TextEditingController emailCtr = TextEditingController();
TextEditingController password = TextEditingController();
class loginScreen extends StatefulWidget {
  const loginScreen({super.key});

  @override
  State<loginScreen> createState() => _loginScrennState();
}

class _loginScrennState extends State<loginScreen> {
  bool isEmailcorrect = false;
  bool isPasscorrect = false;
  bool isVisible = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
            
            
            
            
            
            
            
            ClipRRect(
            child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 2,
                  sigmaY: 2,
                ),
                child: Container(
                  height: double.infinity,
                  width: double.infinity,
                  decoration: BoxDecoration(
                 gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:[
              Color.fromARGB(232, 36, 82, 86),
              Color.fromARGB(224, 29, 21, 80),
              
            ] ),
         ),
                  child:SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    child: Stack(
                      children: [
                        Column(
                          children: [
                            SizedBox(height: 120,),
                           Image.asset("assets/logo.png",
                            height: 80,width: 80,),
                            SizedBox(height: 5,),
                        
                            Text("Gestion-Agricolel",
                            style: GoogleFonts.cookie(
                              
                                    fontSize: 29,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500
                            ) ,),

                            Padding(padding: EdgeInsets.symmetric(horizontal: 50, ),
                              child: Container(
                                  height: 50,
                                   ),
                            ),
                            SizedBox(height: 4,),
                                
                                Form(
                                  key: loginKey,
                                  child: Column(
                                    children: [
                                            Padding(padding: EdgeInsets.symmetric(horizontal: 40, ),
                                  child: Container(
                                            height: 50,
                                            child: TextFormField(
                                              
                                            controller: emailCtr,
                                             onChanged: (value){
                                            setState(() {
                                              isEmailcorrect =RegExp(
                                          r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))+$')
                                          .hasMatch(value);
                                           
                                            });
                                          },
                                          validator: (value) {
                                          if (value!.isEmpty){
                                            return 'Mail cannot be empty ';
                                          }
                                              if (!RegExp(
                                                        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))+$')
                                                    .hasMatch(value)) {
                                                      return 'Please enter valid mail';
                                                    }
                                          return null;
                                              },
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            decoration: InputDecoration(
                                            
                                              labelStyle: TextStyle(
                                              color: Colors.white,
                                              
                                              fontSize: 16,
                                              fontWeight: FontWeight.w400,
                                              shadows: [
                                                        BoxShadow(
                                                        color: Color.fromARGB(255, 7, 11, 11),
                                                        offset: Offset(3,3),
                                                        spreadRadius: 1,
                                                        blurRadius: 15
                                                      ),
                                                      BoxShadow(
                                                        color: Color(0xFF1F3E41),
                                                        offset: Offset(-3,-3),
                                                        blurRadius: 15,
                                                        spreadRadius: 1
                                                      )
                                                      ],
                                              ),
                                              suffixIcon:  isEmailcorrect == false ?
                                              Icon(Icons.close_sharp,
                                              color: Colors.transparent,)
                                              : Icon(Icons.done,
                                              color: Colors.green,),
                                              
                                              prefixIcon:  Padding(
                                                padding: const EdgeInsets.only(left: 9),
                                                child: SizedBox(
                                                  width: 70,
                                                child: Icon(
                                                      Icons.person,
                                                      size: 26,
                                                      color: Color(0xFF5DCDD7),
                                                      shadows: [
                                                        BoxShadow(
                                                        color: Color.fromARGB(255, 7, 11, 11),
                                                        offset: Offset(3,3),
                                                        spreadRadius: 1,
                                                        blurRadius: 15
                                                      ),
                                                      BoxShadow(
                                                        color: Color.fromARGB(255, 31, 62, 65),
                                                        offset: Offset(-3,-3),
                                                        blurRadius: 15,
                                                        spreadRadius: 1
                                                      )
                                                      ],
                                                    ),
                                                ),
                                              ),
                                            
                                              labelText: "Email",
                                              
                                              hintText: "nom@gmail.com",
                                              hintStyle: TextStyle(
                                                color: Color(0xFF5DCDD7),
                                                shadows: [
                                                        BoxShadow(
                                                        color: Color.fromARGB(255, 7, 11, 11),
                                                        offset: Offset(3,3),
                                                        spreadRadius: 1,
                                                        blurRadius: 15
                                                      ),
                                                      BoxShadow(
                                                        color: Color.fromARGB(255, 31, 62, 65),
                                                        offset: Offset(-3,-3),
                                                        blurRadius: 15,
                                                        spreadRadius: 1
                                                      )
                                                      ],
                                                fontWeight: FontWeight.w400,
                                                fontSize: 15),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(10),
                                                borderSide: BorderSide(
                                                  
                                                  color:Color.fromARGB(255, 255, 255, 255),
                                                  width: 1 ),
                                              ),
                                              floatingLabelStyle: TextStyle(
                                                color: Color(0xFF5DCDD7),
                                                fontWeight: FontWeight.w400,
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                   color:isEmailcorrect == false 
                                                    ? Color.fromARGB(128, 255, 17, 0)
                                                    : Colors.green,
                                                    width: 1)
                                              )

                                            ),
                                            ),
                                    ),
                                  ),
                                  SizedBox(height: 20,),
                                  Padding(padding: EdgeInsets.symmetric(horizontal: 40, ),
                                  child: Container(
                                            height: 50,
                                            child: TextFormField(
                                                      obscureText: isVisible,
                                                      controller: password,
                                                      onChanged: (value){
                                                            setState(() {
                                                            isPasscorrect =RegExp(r'^[a-zA-Z0-9]+$')
                                                      .hasMatch(value);
                                                          
                                                            });
                                                          },
                                                  validator: (value) {
                                                if (value!.isEmpty){
                                                  return 'Mail cannot be empty ';
                                                }
                                                if (!RegExp(r'^[a-zA-Z0-9]+$')
                                                      .hasMatch(value)) {
                                                        return 'Please enter valid mail';
                                                      }
                                            return null;
                                                },  
                                            style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight: FontWeight.w500,
                                                          ),
                                            decoration: InputDecoration(
                                            
                                              labelStyle: TextStyle(
                                              color: Colors.white,
                                              
                                              fontSize: 16,
                                              fontWeight: FontWeight.w400,
                                              shadows: [
                                                        BoxShadow(
                                                        color: Color.fromARGB(255, 7, 11, 11),
                                                        offset: Offset(3,3),
                                                        spreadRadius: 1,
                                                        blurRadius: 15
                                                      ),
                                                      BoxShadow(
                                                        color: Color.fromARGB(255, 31, 62, 65),
                                                        offset: Offset(-3,-3),
                                                        blurRadius: 15,
                                                        spreadRadius: 1
                                                      )
                                                      ],
                                              ),
                                              
                                              prefixIcon:  Padding(
                                                padding: const EdgeInsets.only(left: 9),
                                                child: SizedBox(
                                                  width: 70,
                                                child: Icon(
                                                      Icons.lock,
                                                      size: 26,
                                                      color: Color(0xFF5DCDD7),
                                                      shadows: [
                                                        BoxShadow(
                                                        color: Color.fromARGB(255, 7, 11, 11),
                                                        offset: Offset(3,3),
                                                        spreadRadius: 1,
                                                        blurRadius: 15
                                                      ),
                                                      BoxShadow(
                                                        color: Color.fromARGB(255, 31, 62, 65),
                                                        offset: Offset(-3,-3),
                                                        blurRadius: 15,
                                                        spreadRadius: 1
                                                      )
                                                      ],
                                                    ),
                                                ),
                                              ),
                                              suffixIcon:Padding(
                                              padding: const EdgeInsets.only(right: 10),
                                              child: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            isVisible = !isVisible;
                                          });
                                        },
                                        icon: isVisible ? Icon(Icons.visibility,
                                        color: Color(0xFF5DCDD7),
                                        shadows: [
                                                      BoxShadow(
                                                      color: Color.fromARGB(255, 16, 37, 39),
                                                      offset: Offset(3,3),
                                                      spreadRadius: 1,
                                                      blurRadius: 15
                                                    ),
                                                    BoxShadow(
                                                      color: Color.fromARGB(86, 93, 205, 215),
                                                      offset: Offset(-3,-3),
                                                      blurRadius: 15,
                                                      spreadRadius: 1
                                                    )
                                                    ])  
                                                    : Icon(Icons.visibility_off,
                                                    color:  Color(0xFF5DCDD7),
                                                    shadows: [
                                                      BoxShadow(
                                                      color: Color.fromARGB(255, 16, 37, 39),
                                                      offset: Offset(3,3),
                                                      spreadRadius: 1,
                                                      blurRadius: 15
                                                    ),
                                                    BoxShadow(
                                                      color: Color.fromARGB(86, 93, 205, 215),
                                                      offset: Offset(-3,-3),
                                                      blurRadius: 15,
                                                      spreadRadius: 1
                                                    )
                                                    ]) 
                                        
                                              ,),
                                            ),
                                                
                                              labelText: "Password",
                                              
                                              hintText: "Passowrd",
                                              hintStyle: TextStyle(
                                                color: Color(0xFF5DCDD7),
                                                shadows: [
                                                        BoxShadow(
                                                        color: Color.fromARGB(255, 7, 11, 11),
                                                        offset: Offset(3,3),
                                                        spreadRadius: 1,
                                                        blurRadius: 15
                                                      ),
                                                      BoxShadow(
                                                        color: Color.fromARGB(255, 31, 62, 65),
                                                        offset: Offset(-3,-3),
                                                        blurRadius: 15,
                                                        spreadRadius: 1
                                                      )
                                                      ],
                                                fontWeight: FontWeight.w400,
                                                fontSize: 15),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(10),
                                                borderSide: BorderSide(
                                                  
                                                  color:Color.fromARGB(255, 255, 255, 255),
                                                  width: 1 ),
                                              ),
                                              floatingLabelStyle: TextStyle(
                                                color: Color(0xFF5DCDD7),
                                                fontWeight: FontWeight.w400,
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                              color:isPasscorrect== false 
                                              ? Color.fromARGB(128, 255, 17, 0)
                                              : Colors.green,)
                                              )

                                            ),
                                            ),
                                    ),
                                  ),
                                  Container(
                                     child: Padding(padding: EdgeInsets.only(left: 150, top: 8),
                                              child: TextButton(
                                              child: Text("Forget password ?",
                                              style: TextStyle(
                                                decoration: TextDecoration.underline,
                                                color: Color.fromARGB(255, 92, 67, 255),
                                                fontSize: 15.6,
                                                fontWeight: FontWeight.w600,
                                            ),),
                                              onPressed: () {
                                              Navigator.push(context, MaterialPageRoute(builder: (context) => forgetPassword(),));
                                              } ,),
                                            ),
                                              ),
                                              SizedBox(height: 20,),
                                              Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 40),
                                            child: Container(
                                              height: 54,
                                              width: 367,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(10),
                                                color: Color.fromARGB(243, 11, 17, 26),
                                                boxShadow: [
                                                    BoxShadow(
                                                      color: Color.fromARGB(0, 63, 46, 172),
                                                      offset: Offset(-5,-5),
                                                      spreadRadius: 1,
                                                      blurRadius: 15
                                                    ),
                                                    BoxShadow(
                                                      color: Color.fromARGB(0, 93, 205, 215),
                                                      offset: Offset(5,5),
                                                      blurRadius: 15,
                                                      spreadRadius: 1
                                                    )
                                                  ],
                                              border: const GradientBoxBorder(
                                                  gradient: LinearGradient(
                                                    begin: Alignment.topCenter,
                                                    colors: [
                                                      
                                                    Color.fromARGB(181, 126, 195, 241),
                                                  Color.fromARGB(255, 75, 47, 253),
                                                    
                                                  
                                                      ],
                                                      stops: [0.1 , 0.6]),
                                                  width: 2
                                                ),
                                              
                                              
                                              ),
                                                                                       child: CupertinoButton(
                                              child:Text("Login", style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 16),) ,
                                                    onPressed: () async {
                                                         if(loginKey.currentState!.validate()) {
                                                        dynamic credentials = await _authServiceAgriculteur.loginUser(
                                                             emailCtr.text.trim(),
                                                              password.text.trim());
                                                          if (credentials == null) {
                                                          const snackBar = SnackBar(
                                                              content: Text(
                                                                  "Email/Password are invalid"));
                                                          ScaffoldMessenger.of(context)
                                                              .showSnackBar(snackBar);
                                                        } else {
                                                          Navigator.pushReplacement(
                                                              context,
                                                              CupertinoPageRoute(
                                                                  builder: (contex) => navigationAgriculteur()));
                                                        }
                                                        print(
                                                            '******* credentials= $credentials');
                                                              
                                                     }
                                                      }),
                                            ),
                                            ),
                                            

                                            SizedBox(height: 40,),
                                    Padding(
                                            padding: const EdgeInsets.only(top: 10),
                                            child: Row(
                                              children: [
                                                SizedBox(width: 60,),
                                                Text("Vous n'avez pas de compte? ",
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 14.6,
                                                  fontWeight: FontWeight.w400,
                                                ), ),
                                                TextButton(
                                                  child: Text("s'inscrire",
                                                style: TextStyle(
                                                decoration: TextDecoration.underline,
                                                 color: Color(0xFF5339FF),
                                                  fontSize: 14.6,
                                                  fontWeight: FontWeight.w600,
                                              ),
                                                  ),
                                                  onPressed: () {
                                                    Navigator.push(context, MaterialPageRoute(builder: (context)=>registre() ));
                                                  },)
                                              ],
                                            ),
                                    )


                                    ],
                                  ),
                                ),
                          ],
                        ),
                         
                      ],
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
