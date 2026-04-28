import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:g_agricole/pages/ajouterParcelle.dart';
import 'package:g_agricole/pages/login.dart';
import 'package:g_agricole/pages/parcelleDetail.dart';
import 'package:g_agricole/services/Agriculteur_services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:input_quantity/input_quantity.dart';

final parcelleKey = GlobalKey<FormState>();
TextEditingController name = TextEditingController();
TextEditingController culture = TextEditingController();

ServAgriculteur _authServiceServAgriculteur =ServAgriculteur();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
User user = _firebaseAuth.currentUser!;
// ignore: must_be_immutable
class listParcelle extends StatefulWidget{
   User user = _firebaseAuth.currentUser!;
   listParcelle(user);
   num surface=0;
  @override
  State<listParcelle> createState() => _listParcelleState();
  
  void showpostDialog(BuildContext context, ImageSource source) async{
   XFile? _pickedFile = await ImagePicker().pickImage(source: source);
    File _file = File(_pickedFile!.path);
     
    showDialog(context: context, builder: (BuildContext context) {
     
 

      return ajouterrestaux(User,_file);
          
    } 
    );
  }
}

class _listParcelleState extends State<listParcelle> {
  
 void showAlert(){
   
                            showDialog(context: context, builder: (BuildContext context) {
                return AlertDialog(
                  
                  title: Center(
                    child: Text("Choose option",
                    style: TextStyle(fontWeight: FontWeight.w600,
                    color: Color(0xFF0C6E30),
                    ),),
                  ),
                  content: SingleChildScrollView(
                  child:
                  ListBody(children: [
                  SizedBox(height: 20,),
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 50
                      ),
                      child: InkWell(
                       
                         onTap: () => showpostDialog2(context, user),
                        
                        splashColor: Color(0xFF013C42),
                      child: Row(children: [
                        Padding(padding: const EdgeInsets.all(8.0),
                        child:Icon(Icons.camera,
                        color: Color(0xFF0C6E30),
                        ),
                        ),
                        Text('Camera',style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Color.fromARGB(255, 0, 0, 0)
                        ),)
                      ]),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 50
                      ),
                      child: InkWell(
                        onTap: () => showpostDialog1(context, user),
                        
                        
                        splashColor: Color(0xFF0C6E30),
                      child: Row(children: [
                        Padding(padding: const EdgeInsets.all(8.0),
                        child:Icon(Icons.image,
                        color: Color(0xFF0C6E30),
                        ),
                        ),
                        Text('Gallery',style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Color.fromARGB(255, 0, 0, 0)
                        ),)
                      ]),),
                    ),
                    SizedBox(height: 20,),

                  ]),
                  ),
                );
                            }
                            );
 }            
    
  
  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection('Agriculteur')
              .doc(widget.user.uid)
              .snapshots(),
        builder: (context, AsyncSnapshot snapshot) {
          if(snapshot.hasData) {
            var uidRestaurant=snapshot.data!['uid'];
            return 
    Scaffold(
      backgroundColor: Color.fromARGB(255, 241, 241, 243),
       appBar: AppBar(
        backgroundColor: Color(0xFF0C6E30),
        title: Padding(
          padding:  EdgeInsets.only(
            left: 20.w
          ),
          child: Text("Parcelles",
         style: TextStyle(
          color: Colors.white),
        ),),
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
            
                  
                  child: Column(
                    children: [
                      SizedBox(height: 20,),
                      Padding(
                   padding: const EdgeInsets.only(
                    left: 200,
                    top: 20
                   ),
                   child: Container(
                    height: 55,
                    width: 120,
                    decoration: BoxDecoration(
                       color:Color(0xFF0C6E30) ,
                       borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                        BoxShadow(
                          color: Color.fromARGB(54, 13, 120, 52),
                          offset: Offset(-5,-5),
                          spreadRadius: 1,
                          blurRadius: 15
                        ),
                        BoxShadow(
                          color: Color.fromARGB(83, 11, 100, 44),
                          offset: Offset(5,5),
                          blurRadius: 15,
                          spreadRadius: 1
                        )
                      ],
                    ),
                   
                    child: CupertinoButton(
                      child: Text("Ajouter",
                      style: TextStyle(
                        color: Color.fromARGB(255, 255, 255, 255),
                        fontWeight: FontWeight.w500
                      ),),
                      onPressed: () {
                       showAlert();
                      },
                      ),
                   ),
                 ),
                      SizedBox(height: 40,),
                    
                      Container(
                        height: 513,
                        width: 370,
                        
                        child:   Container(
                    height: 648,
                   
                    child: StreamBuilder(
                                   stream: FirebaseFirestore.instance
                                   .collection('Parcelle')
                                   .where("uid", isEqualTo: uidRestaurant)
                                   .snapshots(),
                                   builder: (context, snapshot) {
                                    
                                     if(snapshot.hasData){
                        return  ListView.builder(
                          
                            itemCount: snapshot.data!.docs.length,
                            itemBuilder:(context, index) {
                    
                                   
                                                          return  Stack(
                                                            children: [
                                                              Padding(
            padding:  EdgeInsets.only(left: 20.w,
            right: 20.w,top: 30.h),
            child: InkWell(
                onTap: () {
                                                      
                                                              Navigator.push(context, MaterialPageRoute(builder: (context) => DeatailParcelel(
                                                                nomParcelle: snapshot.data!.docs[index]['nomParcelle'],
                                                                culture: snapshot.data!.docs[index]['culture'],
                                                                surface: snapshot.data!.docs[index]['surface'],
                                                                imageUrl:snapshot.data!.docs[index]['imageUrl'] ,
                                                              ),));
                                                            },
              child: Container(
                height: 220.h,
                width: 500.w,
                decoration: BoxDecoration(
                  color:  Color.fromARGB(255, 255, 255, 255),
                  borderRadius: BorderRadius.circular(10),
                   boxShadow: [
                        BoxShadow(
                          color: Color.fromARGB(73, 11, 13, 10),
                          blurRadius: 10,
                          offset: Offset(7, 7)
                        )
                      ]
                ),
                child: Column(
                  children: [
                    Container(
                          height: 170,
                          width: 400,
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 255, 255, 255),
                           borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            topRight: Radius.circular(10),
                           ),
                           
                          image: DecorationImage(
                          image: NetworkImage(snapshot.data!.docs[index]['imageUrl']),
                          fit: BoxFit.cover),
                    
                          
                          ),
                    ),
                    SizedBox(height: 0,),
                    ListTile(
                     
                      title:  Row(
                       children: [
                        SizedBox(width: 10,),
                         Icon(Icons.location_on),
                         SizedBox(width: 10,),
                       Text(snapshot.data!.docs[index]['nomParcelle'],
                       style: TextStyle(
                        fontSize: 19,
                                      color: Color(0xFF0C6E30),
                                      fontWeight: FontWeight.w600
                                    ),),
                  
                       ],
                     ),
                    )
                    
                   
                  ],
                ),
              
                                                                
                       
                     ),
            ),
                                                              ),
                                                           Positioned(
                                                            top: 50,
                                                            left: 230,
                                                             child: Row(
                                                              children: [
                                                                 IconButton(
                                icon:Icon(Icons.edit,color: Colors.green,
                               shadows: [
                                BoxShadow(
                                  color:Colors.white,
                                  blurRadius: 10,
                                  
                                  )],),
                                  onPressed: () async{
                                      var uidParcelle=snapshot.data!.docs[index].id;
                                      showDialog(
                                        context: context,
                                                         builder: (context) {
                                                          return AlertDialog(
                                                            content: Container(
                                                              height: 340,
                                                              child: StreamBuilder(
                                                               stream: FirebaseFirestore.instance
                                                                .collection('Parcelle')
                                                                .doc(uidParcelle)
                                                                 .snapshots(),
                                                                 builder: (context, AsyncSnapshot snapshot) {
                                                                 if(snapshot.hasData) {
                                                                                                      
                                                                  name.text= snapshot.data!['nomParcelle'];
                                                                  surface=snapshot.data!['surface'] as num;
                                                                  culture.text=snapshot.data!['culture'];
                                                                                                      return 
                                                                                                    Form(
                                                                                                    key: parcelleKey,
                                                                                                    child: ListView(
                                                                                                      children: [
                                                                                                      Column(
                                                                                                        children: [
                                                                                                          SizedBox(height: 30,),
                                                                                                       Padding(padding:EdgeInsets.symmetric(horizontal: 4),
                            child: Container(
                              height: 72,
                              child: TextFormField(
                                style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                              
                                 controller: name,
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
                               padding: EdgeInsets.symmetric(horizontal: 4),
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
                                               maxVal: 50,
                                               initVal: surface,
                                               minVal: -50,
                                               steps: 1,
                                               borderShape: BorderShapeBtn.none,
                                               plusBtn: const Icon(Icons.add_box),
                                               minusBtn: const Icon(Icons.indeterminate_check_box),
                                               btnColor1: Colors.teal,
                                               btnColor2: Colors.red,
                                               onQtyChanged: (val) {
                                                 if (kDebugMode) {
                                                  surface = val as num ;
                                                 }
                                               },
                                             ),
                               ),
                             ),
                           
                            SizedBox(height: 11,),
                           Padding(padding:EdgeInsets.symmetric(horizontal: 4),
                            child: Container(
                              height: 72,
                              child: TextFormField(
                                style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                              
                                 controller: culture,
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
                                                                                  SizedBox(height: 30),
                                                                                     Row(
                                                                                       children: [
                                                                                        SizedBox(width: 10,),
                                                                                         Container(
                                                                                          height: 50,
                                                                                          width: 100,
                                                                                          decoration: BoxDecoration(
                                                                                            color: Color(0xFF0C6E30),
                                                                                            borderRadius: BorderRadius.circular(13)
                                                                                          ),
                                                                                          child: CupertinoButton(
                                                                                            child: Text("Modifier",
                                                                                            style: TextStyle(
                                                                                              color: Colors.white
                                                                                            ),),
                                                                                            onPressed: ()async{
                                                                                               snapshot.data!.reference.update({
                                                                                                    "nomParcelle":name.text,
                                                                                                    "surface":surface,
                                                                                                    "culture":culture.text,
                                                                                                  }).whenComplete(() => Navigator.pop(context));
                                                                                            },
                                                                                          ),
                                                                                         ),
                                                                                         SizedBox(width: 10,),
                                                                                          Container(
                                                                                          height: 50,
                                                                                          width: 100,
                                                                                          decoration: BoxDecoration(
                                                                                            color: Color.fromARGB(255, 193, 193, 193),
                                                                                            borderRadius: BorderRadius.circular(13)
                                                                                          ),
                                                                                          child: CupertinoButton(
                                                                                            child: Text("Annuler",
                                                                                            style: TextStyle(
                                                                                              color: Colors.white
                                                                                            ),),
                                                                                            onPressed: ()async{
                                                                                              Navigator.pop(context);
                                                                                            },
                                                                                          ),
                                                                                         ),
                                                                                       ],
                                                                                     )                                      
                                                               
                                                                                 
                                                                                                       
                                                                                                      
                                                                                                        ]
                                                                                                      ),
                                                                                                      ]
                                                                                                    )
                                                                                                   );
                                                                                                    }else{
                                                                                                      return Container();
                                                                                                    }
                                                                                                  }
                                                                                                 ),
                                                            ),
                                                          );
                                                         });
                                  },),
                                                                SizedBox(width: 20,),
                                                                  IconButton(
                                icon:Icon(Icons.delete,
                               color: Colors.red,
                                 shadows: [
                                BoxShadow(
                                  color:Colors.white,
                                  blurRadius: 10,
                                  
                                  )]),
                                  onPressed: ()async {
                                    var uidParcelle=snapshot.data!.docs[index].id;
                                      showDialog(
                                        context: context,
                                                         builder: (context) {
                                                          return AlertDialog(
                                                            content: Container(
                                                              height: 200,
                                                              child: StreamBuilder(
                                                                                                    stream: FirebaseFirestore.instance
                                                                                                        .collection('Parcelle')
                                                                                                        .doc(uidParcelle)
                                                                                                        .snapshots(),
                                                                                                  builder: (context, AsyncSnapshot snapshot) {
                                                                                                    if(snapshot.hasData) {
                                                                                                      
                                                                                                     
                                                                                                      return 
                                                                                                    Form(
                                                                                                    key: parcelleKey,
                                                                                                    child: ListView(
                                                                                                      children: [
                                                                                                      Column(
                                                                                                        children: [
                                                                                                          SizedBox(height: 30,),
                                                                                                       Text("Voulez-vous supprimer ce parcelle",
                                                                                                       style: TextStyle(
                                                                                                        fontSize: 22,
                                                                                                        color: Colors.black,
                                                                                                        fontWeight: FontWeight.w500
                                                                                                       ),),
                                                                                    
                                                                                   
                                                                                   
                                                                                  SizedBox(height: 40),
                                                                                     Row(
                                                                                       children: [
                                                                                        SizedBox(width: 10,),
                                                                                         Container(
                                                                                          height: 50,
                                                                                          width: 100,
                                                                                          decoration: BoxDecoration(
                                                                                            color: Colors.red,
                                                                                            borderRadius: BorderRadius.circular(13)
                                                                                          ),
                                                                                          child: CupertinoButton(
                                                                                            child: Text("Supprimer",
                                                                                            style: TextStyle(
                                                                                              color: Colors.white
                                                                                            ),),
                                                                                            onPressed: ()async{
                                                                                              snapshot.data!.reference.delete().whenComplete(() =>  Navigator.push(context, 
                                                                 MaterialPageRoute(builder: (context)=>listParcelle(user))));
                                                                                            },
                                                                                          ),
                                                                                         ),
                                                                                         SizedBox(width: 20,),
                                                                                          Container(
                                                                                          height: 50,
                                                                                          width: 100,
                                                                                          decoration: BoxDecoration(
                                                                                            color: Color.fromARGB(255, 193, 193, 193),
                                                                                            borderRadius: BorderRadius.circular(13)
                                                                                          ),
                                                                                          child: CupertinoButton(
                                                                                            child: Text("Annuler",
                                                                                            style: TextStyle(
                                                                                              color: Colors.white
                                                                                            ),),
                                                                                            onPressed: ()async{
                                                                                              Navigator.pop(context);
                                                                                            },
                                                                                          ),
                                                                                         ),
                                                                                       ],
                                                                                     )                                      
                                                               
                                                                                 
                                                                                                       
                                                                                                      
                                                                                                        ]
                                                                                                      ),
                                                                                                      ]
                                                                                                    )
                                                                                                   );
                                                                                                    }else{
                                                                                                      return Container();
                                                                                                    }
                                                                                                  }
                                                                                                 ),
                                                            ),
                                                          );
                                                         });
                                  },),
                                                              ],
                                                             ),
                                                           )
                                                            ],
                                                          );
                                                       }
                                                  );
                                     }else{
                        return Container();
                                     }
                            }
                            ),
                    ),
                      )
                    
                  
                    ],
                  )
                 
                 
                                         
                    
                  
                 )
          ),
        ),
      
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
   void showpostDialog1(BuildContext context,  user) {
   
  listParcelle( user).showpostDialog(context, ImageSource.gallery);
  }
   void showpostDialog2(BuildContext context,  user) {
     listParcelle( user).showpostDialog(context, ImageSource.camera);
  }
}