// ignore_for_file: must_be_immutable

import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:g_agricole/models/parcelle.dart';
import 'package:g_agricole/pages/home.dart';
import 'package:g_agricole/pages/login.dart';
import 'package:g_agricole/services/Agriculteur_services.dart';


import 'package:input_quantity/input_quantity.dart';

ServAgriculteur _authServiceServAgriculteur =ServAgriculteur();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
String name="";

num surface=0;
String culture="";
final registerKey = GlobalKey<FormState>();
class ajouterrestaux extends StatefulWidget {
   User user = _firebaseAuth.currentUser!;
   ajouterrestaux(User, this._file);
   File _file;

  @override
  State<ajouterrestaux> createState() => _ajouterrestauxState();
 
}

class _ajouterrestauxState extends State<ajouterrestaux> {
  @override
  // ignore: override_on_non_overriding_member
  String? selectedValue1;
 final List<String> items1 = [
  'Orange',
  'Or',
  'nge',
  'Ornge',
];
  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection('Agriculteur')
              .doc(widget.user.uid)
              .snapshots(),
        builder: (context, AsyncSnapshot snapshot) {
          // var nameEntreprise = snapshot.data!["nom"];
          if(snapshot.hasData) {
            return 
    Scaffold(
      appBar:  AppBar(
        backgroundColor: Color(0xFF0C6E30),
        title: Padding(
          padding:  EdgeInsets.only(
            left: 20.w
          ),
          child: Text("Ajouter parcelle",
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
      body: SingleChildScrollView(
        child: Container(
            
                                 
          child: Center(
            child:  Padding(
              padding: const EdgeInsets.only(
               
              ),
              child: Container(
                height: 735,
                 decoration: BoxDecoration(
                                    
                                    
                   
                    
                    image: DecorationImage(
                      
                      image: FileImage(widget._file),
                      fit: BoxFit.cover,
                    ),),
                     child: Container(
                          
                                      height:double.infinity,
                                      width: double.infinity,
                                      color: Colors.black.withOpacity(0.3),
                        
              
                
                
                child: ListView(
                  children:[
                  Padding(
                    padding: const EdgeInsets.only(top: 100,left: 30,
                    right: 30),
                    child: Container(
                      decoration: BoxDecoration(
                      color: Color.fromARGB(255, 241, 241, 243),
                      borderRadius: BorderRadius.circular(19)
                      ),
                      
                      child: Form(
                            key: registerKey,
                            child: Column(
                              children: [
                               
                                
                               
                              
                                SizedBox(height: 39,),
                                Text("Ajouter parcelle",
                                style: TextStyle(
                                  color: Color(0xFF0C6E30),
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600
                                ),),
                                SizedBox(height: 29,),
                                 Padding(padding:EdgeInsets.symmetric(horizontal: 32),
                            child: Container(
                              height: 72,
                              child: TextFormField(
                                style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                              
                                  onChanged: (val) {
                                           setState(() {
                                            name = val;
                                              });
                                          },
                                                        validator: (val) {
                                                                    if (val!.isEmpty){
                                                                      return 'Le nom offer ne peut pas être vide ';
                                                                    }
                                                                        if (!RegExp(
                                             r'^[a-z- A-Z]+$')
                                                                              .hasMatch(val)) {
                                                                                return 'Veuillez entrer un nom offer valide';
                                                                              }
                                                                    return null;
                                                                        },
                                decoration: InputDecoration(
                                  labelStyle: TextStyle(
                                    color: Color.fromARGB(255, 0, 0, 0)
                                  ),
                                  hintStyle: TextStyle(
                                    color: Colors.grey)
                                  ,
                                  hintText: "Name parcelle",
                                  labelText: "Name parcelle",
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                    color:
                                    Color.fromARGB(255, 88, 88, 88),
                                    width: 1.3),
                                    borderRadius: BorderRadius.circular(13),
                                  ), prefixIcon:  Padding(
                                       padding: const EdgeInsets.only(left: 12,bottom: 10),
                                       child: SizedBox(
                                        width: 8,
                                        child:  Image.asset("assets/par.png",
                                  height: 5.h,width: 5.w,),
                                          ),
                                          ),
                                          
                                   focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                    color:
                                    Color.fromARGB(255, 88, 88, 88),
                                    width: 1.3)
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                   color: Color(0x88FF2600) ,
                                    width: 1.5)
                                ),
                                  border: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                    Color.fromARGB(255, 88, 88, 88),
                                    width: 1.3),
                                    borderRadius: BorderRadius.circular(13),
                                  )
                                ),
                              ),
                            ), 
                            ),
                              
                            
                            SizedBox(height: 4,),
                             Padding(
                               padding: EdgeInsets.symmetric(horizontal: 32),
                               child: Container(
                                height: 60,
                                width: 400,
                                 child: InputQty(
                                 boxDecoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border(
                          top: BorderSide(
                            color: Color.fromARGB(255, 88, 88, 88),
                            width: 1.5
                          ),
                            left: BorderSide(
                            color: Color.fromARGB(255, 88, 88, 88),
                            width: 1.5
                          ) ,
                            bottom: BorderSide(
                            color: Color.fromARGB(255, 88, 88, 88),
                            width: 1.5
                          ) ,
                            right: BorderSide(
                            color: Color.fromARGB(255, 88, 88, 88),
                            width: 1.5
                          )      
                              
                               
                              )
                                 ),
                                               maxVal: 4,
                                               initVal: 0,
                                               minVal: -50,
                                               steps: 0.1,
                                               borderShape: BorderShapeBtn.none,
                                               plusBtn: const Icon(Icons.add_box),
                                               minusBtn: const Icon(Icons.indeterminate_check_box),
                                               btnColor1: Colors.teal,
                                               btnColor2: Colors.red,
                                               onQtyChanged: (val) {
                                                 if (kDebugMode) {
                                                  surface = val as num;
                                                 }
                                               },
                                             ),
                               ),
                             ),
                           
                            SizedBox(height: 11,),
                           Padding(padding:EdgeInsets.symmetric(horizontal: 32),
                            child: Container(
                              height: 72,
                              child: TextFormField(
                                style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                              
                                  onChanged: (val) {
                                           setState(() {
                                            culture = val;
                                              });
                                          },
                                                        validator: (val) {
                                                                    if (val!.isEmpty){
                                                                      return 'Le nom offer ne peut pas être vide ';
                                                                    }
                                                                        if (!RegExp(
                                             r'^[a-z- A-Z]+$')
                                                                              .hasMatch(val)) {
                                                                                return 'Veuillez entrer un nom offer valide';
                                                                              }
                                                                    return null;
                                                                        },
                                decoration: InputDecoration(
                                  labelStyle: TextStyle(
                                    color: Color.fromARGB(255, 0, 0, 0)
                                  ),
                                  hintStyle: TextStyle(
                                    color: Colors.grey)
                                  ,
                                  hintText: "Culture",
                                  labelText: "Culture",
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                    color:
                                    Color.fromARGB(255, 88, 88, 88),
                                    width: 1.3),
                                    borderRadius: BorderRadius.circular(13),
                                  ), prefixIcon:  Padding(
                                       padding: const EdgeInsets.only(left: 12,bottom: 10),
                                       child: SizedBox(
                                        width: 8,
                                        child:  Image.asset("assets/culture.png",
                                  height: 5.h,width: 5.w,),
                                          ),
                                          ),
                                          
                                   focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                    color:
                                    Color.fromARGB(255, 88, 88, 88),
                                    width: 1.3)
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                   color: Color(0x88FF2600) ,
                                    width: 1.5)
                                ),
                                  border: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                    Color.fromARGB(255, 88, 88, 88),
                                    width: 1.3),
                                    borderRadius: BorderRadius.circular(13),
                                  )
                                ),
                              ),
                            ), 
                            ),
              
                            SizedBox(height: 22,),
                            Padding(
                            padding: EdgeInsets.symmetric(horizontal: 32),
                            child: Container(
                              height: 50,
                              width: 367,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(13),
                                color: Color(0xFF0C6E30),
                                boxShadow: [
                                    BoxShadow(
                                      color: Color.fromARGB(21, 165, 155, 255),
                                      offset: Offset(-5,-5),
                                      spreadRadius: 1,
                                      blurRadius: 15
                                    ),
                                    BoxShadow(
                                      color: Color.fromARGB(25, 137, 129, 231),
                                      offset: Offset(5,5),
                                      blurRadius: 15,
                                      spreadRadius: 1
                                    )
                                  ],
                                                             
                                                              
                                                              
                                                              ),
                                  child: CupertinoButton(
                                    child:Text("Add", style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16),) ,
                                        onPressed: () async {
                                          void onSubmit(context, keyForm, file, ) async{
                        if(keyForm.currentState!.validate()) {
                          
                            
                          const snackBar = SnackBar(
                                              backgroundColor: Color(0xFF0C6E30),
                           content: Text("Ajouter parcelle avec succès"));
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(snackBar);
                                  
                          String _imageUrl = await _authServiceServAgriculteur.uploadImage(file);
                          
                          Parcelle parcelle = Parcelle(
                          nomParcelle: name,
                          surface:  surface,
                          culture: culture,
                          imageUrl: _imageUrl,
                          uid:  _firebaseAuth.currentUser!.uid
                          );
                          _authServiceServAgriculteur.createParcelle(
                            _firebaseAuth.currentUser!.uid  , parcelle);
                     Navigator.pushReplacement(context, 
                                  MaterialPageRoute(builder: (context)=>home1()));
                    
                              
                          
                        
                      }
                                          }
                      onSubmit(context, registerKey, widget._file);
                              }),
                                                            ),
                                                    ),
                                                   
                              SizedBox(height: 40,)
                              ],
                            ),
                           ),
                    ),
                  ),
                  ]
                ),
              ),
            )
          ),
        ),
      ),
      )
    );
   } else {
             return Center(
                    child: SizedBox(
                      height: 43,
                      width: 43,
                      
                    ),
                  );
        }
        }
    );
  }
}