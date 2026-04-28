import 'dart:async';

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:g_agricole/pages/login.dart';
import 'package:google_fonts/google_fonts.dart';



import 'package:shimmer/shimmer.dart';

class splashScreen extends StatefulWidget {
  const splashScreen({Key? key}) : super(key: key);

  @override
  State<splashScreen> createState() => _splashScreenState();
}

class _splashScreenState extends State<splashScreen> {
  @override
  void initState() {
    Timer(Duration(seconds: 6), ()=> 
    Navigator.pushReplacement(
      context, MaterialPageRoute(
        builder: (context) => loginScreen() )));
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:[
              Color(0xFF5DCDD7),
              Color(0xFF3F2EAC),
              
            ] ),
            
        ),
        child:  ClipRRect(
                 /* borderRadius:  BorderRadius.only(
                      topLeft: Radius.circular(26),
                      topRight: Radius.circular(26),
                      bottomLeft: Radius.circular(26),
                      bottomRight: Radius.circular(26),
                    ),*/
                child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 2,
                  sigmaY: 2,
                ),
                child: Container(
                  height: double.infinity,
                  width: double.infinity,
                  decoration: BoxDecoration(
                 color: Color.fromARGB(80, 11, 17, 26),
                  ),
          child: Center(
            child: Stack(
              children: [
                Column(
                  children: [
                    SizedBox(height: 30,),
                    
                    SizedBox(height: 280,),
                 Image.asset("assets/logo.png", height: 100,width: 100,),
                
                 SizedBox(height: 13,),
                 Shimmer.fromColors(
                          baseColor: Color.fromARGB(255, 255, 255, 255),
                          highlightColor:Color(0x8E5DCDD7), 
                          child:
                       Text("Gestion-Agricolel",
                            style: GoogleFonts.cookie(
                              
                                    fontSize: 29,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500
                            ),
                            ),
                            ),
                      SizedBox(height: 240,),
                     
                  ]

                ),
                
              ],
            ),
          ),
        ),
         ),
        ),
      ),
    );
  }
}