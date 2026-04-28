import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:g_agricole/pages/login.dart';

class DeatailParcelel extends StatefulWidget {
   DeatailParcelel({super.key, required this.culture, required this.imageUrl, required this.surface, required this.nomParcelle});
   final String culture;
   final String imageUrl;
   final double surface;
   final String nomParcelle;
  @override
  State<DeatailParcelel> createState() => _DeatailParcelelState();
}

class _DeatailParcelelState extends State<DeatailParcelel> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar:  AppBar(
        backgroundColor: Color(0xFF0C6E30),
        title: Padding(
          padding:  EdgeInsets.only(
            left: 10
          ),
          child: Text(widget.nomParcelle,
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500
          ),),
        ),
        centerTitle: true,
        actions: [
           IconButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => loginScreen()),
                    (route) => false);
              },
              icon: Icon(Icons.logout,
              color: const Color.fromARGB(255, 0, 0, 0),))
        ],
        actionsIconTheme: IconThemeData(color: Colors.black),
        automaticallyImplyLeading: true,
       
                
      ),
      body: Container(
            
                                 
          child: Center(
            child:  Padding(
              padding: const EdgeInsets.only(
               
              ),
              child: Container(
                height: 735,
                 decoration: BoxDecoration(
                                    
                                    
                   
                    
                    image: DecorationImage(
                      image:NetworkImage(widget.imageUrl),
                      fit: BoxFit.cover,
                    ),),
                     child: Container(
                          
                                      height:double.infinity,
                                      width: double.infinity,
                                      color: Colors.black.withOpacity(0.2),
                                      child: Column(
                                        children: [
                                          SizedBox(height: 200,),
                                          Container(
                                            height: 210,
                                            width: 300,
                                            decoration: BoxDecoration(
                                              color: const Color.fromARGB(255, 255, 255, 255),
                                              borderRadius: BorderRadius.circular(14)
                                            ),
                                            child: Column(
                                              children: [
                                                SizedBox(height: 20,),
                                                 Padding(
                                                                          padding: const EdgeInsets.only(
                                                                            left: 30
                                                                          ),
                                                                          child: Row(
                                                                            children: [
                                                                              Text("Parcelle:",
                                                                              style: TextStyle(
                                            color: Color.fromARGB(255, 10, 91, 39),
                                            fontSize: 23,
                                            fontWeight: FontWeight.w500
                                                                              ),),
                                                                              Text(widget.nomParcelle,
                                                                               style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 23,
                                            
                                                                              ),),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                        SizedBox(height: 10,),
                                                                        Padding(
                                                                          padding: const EdgeInsets.only(
                                                                            left: 30
                                                                          ),
                                                                          child: Row(
                                                                            children: [
                                                                              Text("culture:",
                                                                              style: TextStyle(
                                            color: Color.fromARGB(255, 10, 91, 39),
                                            fontSize: 23,
                                            fontWeight: FontWeight.w500
                                                                              ),),
                                                                              Text(widget.culture,
                                                                               style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 23,
                                            
                                                                              ),),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                        SizedBox(height: 10,),
                                                                        Padding(
                                                                          padding: const EdgeInsets.only(
                                                                            left: 30
                                                                          ),
                                                                          child: Row(
                                                                            children: [
                                                                              Text("surface:",
                                                                              style: TextStyle(
                                            color: Color.fromARGB(255, 10, 91, 39),
                                            fontSize: 23,
                                            fontWeight: FontWeight.w500
                                                                              ),),
                                                                              Text("${widget.surface}",
                                                                               style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 23,
                                            
                                                                              ),),
                                                                            ],
                                                                          ),
                                                                        ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                     )
              )
            )
          )
      )
    );
  }
}