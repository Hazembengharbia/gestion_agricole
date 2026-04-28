import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';

final TextEditingController emailcontroller = TextEditingController();

class forgetPassword extends StatefulWidget {
  const forgetPassword({super.key});

  @override
  State<forgetPassword> createState() => _forgetPasswordState();
}

class _forgetPasswordState extends State<forgetPassword> {
  bool isEmailcorrect = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
      body: Container(
        decoration: BoxDecoration(
         gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:[
              Color.fromARGB(255, 93, 205, 215),
              Color.fromARGB(255, 63, 46, 172),
              
            ] ),
            
        ),
        child: ClipRRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(
                  sigmaX: 1,
                  sigmaY: 1,
                ),
                child: Container(
                  height: double.infinity,
                  width: double.infinity,
                  decoration: BoxDecoration(
                 color: Color.fromARGB(167, 11, 17, 26),
                  ),
            child: Center(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Stack(children: [
                  Column(children: <Widget>[
                    SizedBox(
                      height: 40,
                    ),
                    Image.asset(
                      "assets/logo.png",
                      height: 80,
                      width: 80,
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      "Gestion-Agricole",
                      style: GoogleFonts.cookie(
                          fontSize: 29,
                          color: Colors.white,
                          fontWeight: FontWeight.w500),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Text(
                      "Mot de passe oublié !",
                      style: TextStyle(
                          fontSize: 24,
                          color: Color.fromARGB(255, 75, 47, 253),
                          fontWeight: FontWeight.w400),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "Veuillez entrer votre adresse email",
                      style: GoogleFonts.ptSans(
                          color: Color.fromARGB(215, 231, 230, 230), fontSize: 15),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 40,
                      ),
                      child: Container(
                        height: 50,
                        child: TextFormField(
                          controller: emailcontroller,
                          onChanged: (value) {
                            setState(() {
                              isEmailcorrect = RegExp(
                                      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))+$')
                                  .hasMatch(value);
                            });
                          },
                          validator: (value) {
                            if (value!.isEmpty) {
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
                                      offset: Offset(3, 3),
                                      spreadRadius: 1,
                                      blurRadius: 15),
                                  BoxShadow(
                                      color: Color(0xFF1F3E41),
                                      offset: Offset(-3, -3),
                                      blurRadius: 15,
                                      spreadRadius: 1)
                                ],
                              ),
                              suffixIcon: isEmailcorrect == false
                                  ? Icon(
                                      Icons.close_sharp,
                                      color: Colors.transparent,
                                    )
                                  : Icon(
                                      Icons.done,
                                      color: Colors.green,
                                    ),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.only(left: 2),
                                child: SizedBox(
                                  width: 70,
                                  child: Icon(
                                    Icons.alternate_email,
                                    size: 26,
                                    color: Color(0xFF5DCDD7),
                                    shadows: [
                                      BoxShadow(
                                          color: Color.fromARGB(255, 7, 11, 11),
                                          offset: Offset(3, 3),
                                          spreadRadius: 1,
                                          blurRadius: 15),
                                      BoxShadow(
                                          color: Color.fromARGB(255, 31, 62, 65),
                                          offset: Offset(-3, -3),
                                          blurRadius: 15,
                                          spreadRadius: 1)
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
                                        offset: Offset(3, 3),
                                        spreadRadius: 1,
                                        blurRadius: 15),
                                    BoxShadow(
                                        color: Color.fromARGB(255, 31, 62, 65),
                                        offset: Offset(-3, -3),
                                        blurRadius: 15,
                                        spreadRadius: 1)
                                  ],
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                    color: Color.fromARGB(255, 255, 255, 255),
                                    width: 1),
                              ),
                              floatingLabelStyle: TextStyle(
                                color: Color(0xFF5DCDD7),
                                fontWeight: FontWeight.w400,
                              ),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                      color: isEmailcorrect == false
                                          ? Color.fromARGB(128, 255, 17, 0)
                                          : Colors.green,
                                      width: 1))),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 40,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 70),
                      child: Container(
                        height: 54,
                        width: 367,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          //  color: Color.fromARGB(243, 11, 17, 26),
                  
                          boxShadow: [
                            BoxShadow(
                                color: Color.fromARGB(0, 63, 46, 172),
                                offset: Offset(-5, -5),
                                spreadRadius: 1,
                                blurRadius: 15),
                            BoxShadow(
                                color: Color.fromARGB(0, 93, 205, 215),
                                offset: Offset(5, 5),
                                blurRadius: 15,
                                spreadRadius: 1)
                          ],
                          border: const GradientBoxBorder(
                              gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  colors: [
                                    Color.fromARGB(181, 126, 195, 241),
                                    Color.fromARGB(255, 75, 47, 253),
                                  ],
                                  stops: [
                                    0.1,
                                    0.6
                                  ]),
                              width: 2),
                        ),
                        child: CupertinoButton(
                          child: const Text("envoyer"),
                          onPressed: () async {
                            FirebaseAuth.instance
                                .sendPasswordResetEmail(email: emailcontroller.text)
                                .then((value) => Navigator.of(context).pop());
                            showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    content: Text("check your email please"),
                                  );
                                });
                          },
                        ),
                      ),
                    ),
                  ]),
                ]),
              ),
            ),
          ),
        ),
      ),
      )
    );
  }
}
