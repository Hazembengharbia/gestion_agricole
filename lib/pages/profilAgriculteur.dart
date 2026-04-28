

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:g_agricole/pages/home.dart';

import 'package:g_agricole/pages/login.dart';
import 'package:g_agricole/pages/modifierProfil.dart';
import 'package:g_agricole/services/Agriculteur_services.dart';
import 'package:google_fonts/google_fonts.dart';

ServAgriculteur _authServiceAgriculteur= ServAgriculteur();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

TextEditingController emailCtr = TextEditingController();
  TextEditingController nomCtr = TextEditingController();
  TextEditingController prenomCtr = TextEditingController();
  TextEditingController adressCtr = TextEditingController(); 
  TextEditingController motpasseCtr = TextEditingController();
final _regisKey = GlobalKey<FormState>();
 
class profil extends StatefulWidget {

   profil({super.key});
  User user = _firebaseAuth.currentUser!;
  @override
  State<profil> createState() => _profileAgriculteurState();
}

class _profileAgriculteurState extends State<profil> {
   bool isEmailcorrect = false;
  bool isNomCorrect = false;
  bool isPrenomCorrect = false;
  bool isAdreesCorrect = false;
  bool isMotpasseCorrect = false;
  bool isVisible = true;
String? selectedValue;
 final List<String> items = [
  ' Nabeul',
  ' Souse',
  ' Bizert',
  
];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Color.fromARGB(255, 37, 162, 62),
      appBar: AppBar(backgroundColor: Color(0xFF0C6E30),
       title: Text(" Profil",style: TextStyle(color:Color.fromARGB(255, 255, 255, 255)),),centerTitle: true,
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
              color: Color.fromARGB(255, 255, 255, 255),))
        ],
      shadowColor: Colors.transparent,),
      body:  StreamBuilder(
        stream: FirebaseFirestore.instance
        .collection("Agriculteur")
        .doc(widget.user.uid)
        .snapshots(),
        builder: (context,AsyncSnapshot snapshot) {
        if(snapshot.hasData){
        return  Stack(
          children: [
            Column(
              children: [
                Container(
                  height: 200,
                     decoration: BoxDecoration(
                      
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors:[
                            
                            Color.fromARGB(255, 254, 255, 254),
Color.fromARGB(255, 173, 238, 173),                          
                          ] ),
                          // borderRadius: BorderRadius.only(
                          //   bottomLeft: Radius.circular(90)
                          // )
                          ),
                          
                    ),
                     
                  Container(
              height: 400,
                 decoration: BoxDecoration(
                      
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors:[
                            
                            Color.fromARGB(255, 254, 255, 254),
Color.fromARGB(255, 173, 238, 173),                          
                          ] ),
                          // borderRadius: BorderRadius.only(
                          //   bottomLeft: Radius.circular(90)
                          // )
                          ),
                   child: Column(
                    children: [
                      SizedBox(height: 90,),
                      Row(
                        children: [
                          SizedBox(width: 120,),
                          Text(snapshot.data!['nom'], style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w500
                                   ),),
                          SizedBox(width: 5,),
                          Text(snapshot.data!['prenom'], style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w500
                                   ),),
                        ],
                      ),
                       Text(snapshot.data!['email'], style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w500
                                   ),),
                      SizedBox(height: 40,),
                      Row(
                        children: [
                          SizedBox(width: 20,),
                          Container(
                            height: 50,
                            width: 150,
                            decoration: BoxDecoration(
                             gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                         
                                          Color.fromARGB(255, 22, 174, 9),
                               Color.fromARGB(255, 22, 174, 9),
            
            
                                        ]
                                      ),
                               borderRadius: BorderRadius.circular(4),
                                boxShadow: [
                                        BoxShadow(
                                          color: Color.fromARGB(255, 255, 255, 255),
                                          blurRadius: 10.0,
                                          offset: Offset(0, 5)
                                        ),
                                         BoxShadow(
                                          color: Color.fromARGB(255, 117, 222, 157),
                                          blurRadius: 10.0,
                                          offset: Offset(-10, 0)
                                        ),
                                         BoxShadow(
                                         color: Color.fromARGB(255, 117, 222, 157),
                                          blurRadius: 10.0,
                                          offset: Offset(10, 0)
                                        )
                                      ]
                            ),
                            child: CupertinoButton(
                              child:Text("Modifier",
                              style: TextStyle(
                        color: Colors.white,
                                                  fontSize:20,
                                                 fontWeight: FontWeight.w400
                                               )),
                              onPressed: () {
                                Navigator.push(context, 
                                MaterialPageRoute(builder: (context) => ModifierProfile()));
                              }, ),
                          ),
                           SizedBox(width: 20,),



        Container(
           height: 50,
                            width: 150,
                            decoration: BoxDecoration(
                             gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                         
                                          Color.fromARGB(255, 22, 174, 9),
                               Color.fromARGB(255, 22, 174, 9),
            
            
                                        ]
                                      ),
                              borderRadius: BorderRadius.circular(4),
                                boxShadow: [
                                        BoxShadow(
                                          color: Color.fromARGB(220, 246, 247, 246),
                                          blurRadius: 10.0,
                                          offset: Offset(0, 5)
                                        ),
                                         BoxShadow(
                                          color: Color.fromARGB(255, 117, 222, 157),
                                          blurRadius: 10.0,
                                          offset: Offset(-10, 0)
                                        ),
                                         BoxShadow(
                                         color: Color.fromARGB(255, 117, 222, 157),
                                          blurRadius: 10.0,
                                          offset: Offset(10, 0)
                                        )
                                      ]
                            ),
          child: OutlinedButton(
          
          onPressed: () {
             bool _isVisible = false;
                        showModalBottomSheet(
                            isScrollControlled: true,
                            
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(20))),
                            context: context,
                            builder: (context) => SingleChildScrollView(
                                  child: Container(
                                    
                                    margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                                    padding: EdgeInsets.only(
                                        bottom: MediaQuery.of(context)
                                            .viewInsets
                                            .bottom),
                                    child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Form(
                                            key: _regisKey,
                                            child: Column(
                                              children: [
                                                
                                                SizedBox(height: 40,),
                                                Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 35, ),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                           height: 50,
                                          child: TextFormField(
                                            controller:emailCtr,
                                              onChanged: (value){
                                              setState(() {
                                                isEmailcorrect=RegExp(
                                            r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))+$')
                                        .hasMatch(value);
                                               /* print(val + " " + isEmail(val).toString());*/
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
                                    color: Colors.green,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  decoration: InputDecoration(
                                   
                                    labelStyle: TextStyle(
                                    color: Colors.green,
                                    
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                     
                                    ),
                                    suffixIcon:
                                     isEmailcorrect == false ?
                                     Icon(Icons.close_sharp,
                                    color: Colors.transparent,)
                                    : Icon(Icons.done,
                                    color: Colors.green,),
                                    prefixIcon:  Padding(
                                      padding: const EdgeInsets.only(left: 2),
                                      child: SizedBox(
                                        width: 70,
                                      child: Icon(
                                            Icons.alternate_email,
                                            size: 26,
                                            color: Colors.green,
                                          
                                           ),
                                      ),
                                    ),
                                   
                                    labelText: "Email",
                                    
                                    hintText: "nom@gmail.com",
                                    hintStyle: TextStyle(
                                      color:  Colors.green,
                                       
                                      fontWeight: FontWeight.w400,
                                      fontSize: 15),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide(
                                        
                                        color:Colors.green,
                                        width: 2 ),
                                    ),
                                    floatingLabelStyle: TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                     borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide(
                                        color:isEmailcorrect == false 
                                        ? Color.fromARGB(128, 255, 17, 0)
                                        : Colors.green,
                                        width: 2)
                                    )
                        
                                  ),
                                               
                                          ),
                                        ),
                                      ),
                                                SizedBox(height: 10),
                                                 Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 35, ),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                           height: 50,
                                          child: TextFormField(
                                            controller:motpasseCtr,
                                            obscureText: isVisible,
                                               validator: (value) {
                                                  if (value!.isEmpty) {
                                                    return 'Password cannot be empty';
                                                  }
                                                  return null;
                                                
                                                  },
                                    
                                         style: TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  decoration: InputDecoration(
                                   prefixIcon:  Padding(
                                      padding: const EdgeInsets.only(left: 2),
                                      child: SizedBox(
                                        width: 70,
                                      child: Icon(
                                            Icons.lock,
                                            size: 26,
                                            color: Colors.green,
                                          
                                           ),
                                      ),
                                    ),
                                    labelStyle: TextStyle(
                                    color: Colors.green,
                                    
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                     
                                    ),
                                    suffixIcon:
                                    IconButton(
                                   onPressed: () {
                          setState(() {
                            isVisible = !isVisible;
                          });
                        },
                        icon: isVisible ? Icon(Icons.visibility,
                        color: Colors.green,
                       )  
                        : Icon(Icons.visibility_off,
                        color:  Colors.green,
                      ) 
                               ,),
                        
                               
                                    
                                  
                                   
                                    labelText: "Mot de passse",
                                    
                                    hintText: "mot de passe",
                                    hintStyle: TextStyle(
                                      color: Colors.green,
                                       
                                      fontWeight: FontWeight.w400,
                                      fontSize: 15),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide(
                                        
                                        color:Colors.green,
                                        width: 2 ),
                                    ),
                                    floatingLabelStyle: TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                     borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide(
                                        color:isEmailcorrect == false 
                                        ? Color.fromARGB(128, 255, 17, 0)
                                        : Colors.green,
                                        width: 2)
                                    )
                        
                                  ),
                                               
                                          ),
                                        ),
                                      ),
                                                SizedBox(height: 20),
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 35, ),
                                                  child: Container(
                                                    height: 50,
                              width: 190,
                              decoration: BoxDecoration(
                               gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                           
                                            Colors.green,
                                 Color.fromARGB(198, 4, 181, 57),
              
              
                                          ]
                                        ),
                                borderRadius: BorderRadius.circular(13),
                                  boxShadow: [
                                          BoxShadow(
                                            color: Color.fromARGB(220, 7, 138, 50),
                                            blurRadius: 10.0,
                                            offset: Offset(0, 5)
                                          ),
                                           BoxShadow(
                                            color: Colors.white,
                                            blurRadius: 10.0,
                                            offset: Offset(-10, 0)
                                          ),
                                           BoxShadow(
                                           color: Colors.white,
                                            blurRadius: 10.0,
                                            offset: Offset(10, 0)
                                          )
                                        ]
                              ),
                                                    child: Row(children: [
                                                      Expanded(
                                                        child: Container(
                                                          
                                                          child: CupertinoButton(
                                                            child: Text(
                                                              "Désactiver",
                                                              style: TextStyle(
                                                                 
                                                                  
                                                                  color: Color(
                                                                          0xFFFFFDFD)
                                                                      ),
                                                            ),
                                                           
                                                                
                                                            /*borderRadius:
                                                                BorderRadius.circular(
                                                                    50),*/
                                                            onPressed: () async {
                                                              if (_regisKey
                                                                  .currentState!
                                                                  .validate()) {
                                                                _authServiceAgriculteur
                                                                    .deleteUserAccount(
                                                                       emailCtr.text.trim(),
                                                                       motpasseCtr.text.trim());
                                                                       
                                                                    
                                                                                
                                                            _authServiceAgriculteur.deleteAgriculteur(
                                                               _firebaseAuth.currentUser!.uid,
                                                            ).then((value) => Navigator
                                                                        .pushReplacement(
                                                                            context,
                                                                            CupertinoPageRoute(
                                                                                builder: (contex) =>
                                                                                home1())));
                                                                                
                                                              }
                                                            },
                                                          ),
                                                        ),
                                                        )
                                                      
                                                    ]),
                                                  ),
                                                ),
                                                SizedBox(height: 20),
                                              ],
                                            ),
                                          ),
                                        ]),
                                  ),
                                ));
          },
          child: Container(
            
            child: const Text('Désactiver',
              style: TextStyle(
                        color: Colors.white,
                                                  fontSize:20,
                                                 fontWeight: FontWeight.w400
                                               ))),
      ),
        ),
                        //   Container(
                        //     height: 60,
                        //     width: 150,
                        //     decoration: BoxDecoration(
                        //     gradient: LinearGradient(
                        //                 begin: Alignment.topLeft,
                        //                 end: Alignment.bottomRight,
                        //                 colors: [
                                         
                        //                   Color.fromARGB(255, 126, 195, 241),
                        //        Color.fromARGB(199, 75, 47, 253),
            
            
                        //                 ]
                        //               ),
                        //       borderRadius: BorderRadius.circular(13),
                        //       boxShadow: [
                        //                 BoxShadow(
                        //                   color: Color.fromARGB(220, 75, 47, 253),
                        //                   blurRadius: 10.0,
                        //                   offset: Offset(0, 5)
                        //                 ),
                        //                  BoxShadow(
                        //                   color: Colors.white,
                        //                   blurRadius: 10.0,
                        //                   offset: Offset(-10, 0)
                        //                 ),
                        //                  BoxShadow(
                        //                  color: Colors.white,
                        //                   blurRadius: 10.0,
                        //                   offset: Offset(10, 0)
                        //                 )
                        //               ]
                        //     ),
                        //      child: CupertinoButton(
                        //       child:Text("Désactiver",
                        //       style: TextStyle(
                        // color: Colors.white,
                        //                           fontSize:20,
                        //                          fontWeight: FontWeight.w400
                        //                        )),
                        //       onPressed: () {
                                
                        //       }, ),
                        //   )
                        ],
                      )
                    ],
                   ),   
                ),
              ],
            ),
              
                 Positioned(
              left: 103,
              top: 120,
              child:  Container(
                height:150 ,
                width: 150,
                decoration: BoxDecoration(
                  
                gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors:[
                            
                            Color.fromARGB(255, 57, 164, 3),
                            Color.fromARGB(255, 75, 188, 101),
                            
                          ] ),
                shape: BoxShape.circle,
                 boxShadow: [
                                        BoxShadow(
                                          color: Color.fromARGB(255, 241, 243, 241),
                                          blurRadius: 10.0,
                                          offset: Offset(0, 5)
                                        ),
                                         BoxShadow(
                                          color: Color.fromARGB(255, 242, 243, 242),
                                          blurRadius: 10.0,
                                          offset: Offset(-10, 0)
                                        ),
                                         BoxShadow(
                                         color: Color.fromARGB(255, 75, 188, 101),
                                          blurRadius: 10.0,
                                          offset: Offset(10, 0)
                                        )
                                      ]
                ),
                child: Column(
                  children: [
                    SizedBox(height: 10,),
                    Image.asset("assets/famer.png", height: 120,width: 120,),
                  ],
                )))
            
          ],
        );
        
        }else{
          return Container(
            color: Colors.green,
          );
        }
        }
      ),
     
    );
  }
}