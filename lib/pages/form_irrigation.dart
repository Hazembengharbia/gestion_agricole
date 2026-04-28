import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:g_agricole/models/travail_irrigation.dart';
import 'package:g_agricole/pages/home.dart';
import 'package:g_agricole/services/Agriculteur_services.dart';

import 'package:intl/intl.dart';


ServAgriculteur _authServiceServAgriculteur =ServAgriculteur();
final FirebaseAuth _firebaseAuth =FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore =FirebaseFirestore.instance;
final irrigationkey = GlobalKey<FormState>();
// TextEditingController quantite = TextEditingController();
// TextEditingController prix_litre= TextEditingController();
// TextEditingController prix_heur_Ouvrier = TextEditingController();
// TextEditingController prix_intrant = TextEditingController();
// TextEditingController nmb_litre = TextEditingController();
// TextEditingController nbr_Ouvrier = TextEditingController();
TextEditingController date = TextEditingController();
// TextEditingController material= TextEditingController();
// TextEditingController heur_Ouvrier = TextEditingController();



String prix_litre= "";
String prix_heur_Ouvrier = "";
String prix_intrant = "";
String nmb_litre = "";
String nbr_Ouvrier = "";

String material= "";
String heur_Ouvrier = "";
class form_irrigation extends StatefulWidget {
   form_irrigation({super.key, required this.nomParcelle});
final String nomParcelle;
  @override
  State<form_irrigation> createState() => _form_irrigationState();
}

class _form_irrigationState extends State<form_irrigation> {
  String? selectedValue1;
  bool datecorrect = false;
  var type = "Irrigation";
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        backgroundColor: Color(0xFF0C6E30),
        title: Padding(
          padding:  EdgeInsets.only(
            left: 50
          ),
              child: Text("Ajouter travail",
              style: TextStyle(
          color: Colors.white)),
        ),
      ),
      body: Container(
        child: Form(
          key: irrigationkey,
          child: ListView(
            children: [
              SizedBox(height: 60,),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: Container(
                  decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(15),
                      border: Border(
                            top: BorderSide(
                              color: Color.fromARGB(255, 147, 147, 147),
                              width: 2
                            ),
                              left: BorderSide(
                              color: Color.fromARGB(255, 147, 147, 147),
                              width: 2
                            ) ,
                              bottom: BorderSide(
                              color: Color.fromARGB(255, 147, 147, 147),
                              width: 2
                            ) ,
                              right: BorderSide(
                              color: Color.fromARGB(255, 147, 147, 147),
                              width: 2
                            )      
                                
                                 
                                )
                  ),
                  height: 64,
                  child: Row(
                    
                    children: [
                       SizedBox(width: 12,),
                      Image.asset("assets/spade.png",
                                    height: 37,width: 37,),
                                    SizedBox(width: 12,),
                                    
                      Text(type,
                      style: TextStyle(
                        fontSize: 16,
                                      color: Color.fromARGB(255, 0, 0, 0)
                                    ),),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16,),
              Padding(padding:EdgeInsets.symmetric(horizontal: 29),
                            child: Container(
                              height: 64,
                              child: TextFormField(
                                controller: date,
                                style: TextStyle(
                                        color: Color(0xFF0C6E30),
                                        fontWeight: FontWeight.w500,
                                      ),
                                
                                onTap: () async{
                                  DateTime? pickedDate = 
                                  await showDatePicker(
                                    context: context, 
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime(2000),
                                    lastDate: DateTime(2101));
                                    if(pickedDate != null){
                                      String formtteDate = DateFormat("yyyy-MM-dd").format(pickedDate);
                                    setState(() {
                                      date.text=formtteDate.toString();
                                    });
                                    }else{
                                      print("Not selected");
                                    }
                                },
                                
                                                          validator: (val) {
                                                          if (val!.isEmpty){
                                                            return 'Date cannot be empty ';
                                                          }
                                                             
                                                          return null;
                                                              },
                                decoration: InputDecoration(
                                  labelStyle: TextStyle(
                                    color: Color(0xFFFFBA5F)
                                  ),
                                  hintStyle: TextStyle(
                                    color: Colors.white
                                  ),
                                  hintText: "Date",
                                  labelText: "Date",
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                    color: Color(0xFF0C6E30),
                                    width: 2),
                                    borderRadius: BorderRadius.circular(13),
                                  ), prefixIcon:  Padding(
                                       padding: const EdgeInsets.only(left: 9),
                                       child: SizedBox(
                                        width: 50,
                                        child: Icon(
                                              Icons.date_range,
                                               size: 26,
                                               color:Color(0xFF0C6E30),
                                             
                                           ),
                                          ),
                                          ),
                                 focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                    color:
                                    Colors.green,
                                    width: 2)
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                   color: Color(0xFFFF2600) ,
                                    width: 2)
                                ),
                                  border: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0xFF0C6E30),
                                    width: 2),
                                    borderRadius: BorderRadius.circular(13),
                                  )
                                ),
                              ),
                            ), 
                            ),
                              
                              
                 
                             
                              
                               SizedBox(height: 16,),
                   Padding(padding:EdgeInsets.symmetric(horizontal: 32),
                              child: Container(
                                height: 72,
                                child: TextFormField(
                                 onChanged: (val) {
                                       setState(() {
                                        nmb_litre= val;
                                          });
                                      },
                                  style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                
                                   
                                                          validator: (val) {
                                                                      if (val!.isEmpty){
                                                                        return 'Le nom offer ne peut pas être vide ';
                                                                      }
                                                                          if (!RegExp(
                                               r'^-?[0-9]+$')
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
                                    hintText: "nombre d'heur",
                                    labelText: "   nombre d'heur",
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
                                          child:  Image.asset("assets/tractor.png",
                                    height: 5,width: 5,),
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
                               SizedBox(height: 16,),
                   Padding(padding:EdgeInsets.symmetric(horizontal: 32),
                              child: Container(
                                height: 72,
                                child: TextFormField(
                                 onChanged: (val) {
                                       setState(() {
                                        prix_litre= val;
                                          });
                                      },
                                  style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                
                                   
                                                          validator: (val) {
                                                                      if (val!.isEmpty){
                                                                        return 'Le nom offer ne peut pas être vide ';
                                                                      }
                                                                          if (!RegExp(
                                               r'^([0-9]+\.?[0-9]{0,3})(.*)$')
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
                                    hintText: "Prix d'heur",
                                    labelText: "   Prix d'heur",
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
                                          child:  Image.asset("assets/tractor.png",
                                    height: 5,width: 5,),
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
                              SizedBox(height: 16,),
                   Padding(padding:EdgeInsets.symmetric(horizontal: 32),
                              child: Container(
                                height: 72,
                                child: TextFormField(
                                  onChanged: (val) {
                                       setState(() {
                                        nbr_Ouvrier = val;
                                          });
                                      },
                                  style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                
                                   
                                                          validator: (val) {
                                                                      if (val!.isEmpty){
                                                                        return 'Le nom offer ne peut pas être vide ';
                                                                      }
                                                                          if (!RegExp(
                                               r'^-?[0-9]+$')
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
                                    hintText: "Nombre Ouvriés",
                                    labelText: "   Nombre Ouvriés",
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
                                          child:  Image.asset("assets/farmer1.png",
                                    height: 5,width: 5,),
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
                              SizedBox(height: 16,),
                   Padding(padding:EdgeInsets.symmetric(horizontal: 32),
                              child: Container(
                                height: 72,
                                child: TextFormField(
                                 onChanged: (val) {
                                       setState(() {
                                        heur_Ouvrier = val;
                                          });
                                      },
                                  style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                
                                   
                                                          validator: (val) {
                                                                      if (val!.isEmpty){
                                                                        return 'Le nom offer ne peut pas être vide ';
                                                                      }
                                                                          if (!RegExp(
                                               r'^-?[0-9]+$')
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
                                    hintText: "Nombre d'heur",
                                    labelText: "   Nombre d'heur",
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
                                          child:  Icon(Icons.timelapse,color: Color(0xFF0C6E30),)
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
                              SizedBox(height: 16,),
                   Padding(padding:EdgeInsets.symmetric(horizontal: 32),
                              child: Container(
                                height: 72,
                                child: TextFormField(
                               onChanged: (val) {
                                       setState(() {
                                      prix_heur_Ouvrier = val;
                                          });
                                      },
                                  style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                
                                   
                                                          validator: (val) {
                                                                      if (val!.isEmpty){
                                                                        return 'Le nom offer ne peut pas être vide ';
                                                                      }
                                                                          if (!RegExp(
                                               r'^([0-9]+\.?[0-9]{0,3})(.*)$')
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
                                    hintText: "Prix d'heur",
                                    labelText: "Prix d'heur",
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
                                          child:  Image.asset("assets/test-tube.png",
                                    height: 5,width: 5,),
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
                              
                              SizedBox(height: 16,),
                               Padding(
                            padding: EdgeInsets.symmetric(horizontal: 29),
                            child: Container(
                              height: 65,
                              width: 367,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(13),
                                color: Color(0xFF0C6E30),
                                boxShadow: [
                          BoxShadow(
                            color: Color.fromARGB(20, 255, 186, 95),
                            offset: Offset(-5,-5),
                            spreadRadius: 1,
                            blurRadius: 15
                          ),
                          BoxShadow(
                            color: Color.fromARGB(106, 12, 110, 48),
                            offset: Offset(5,5),
                            blurRadius: 15,
                            spreadRadius: 1
                          )
                        ],
                                                             
                                                              
                                                              
                                                              ),
                                  child: CupertinoButton(
                                    child:Text("ajouter", style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16),) ,
                                        onPressed: () async {
                                          if(irrigationkey.currentState!.validate()){
                                            int result1= int.parse(heur_Ouvrier) *int.parse(prix_heur_Ouvrier) *int.parse(nbr_Ouvrier);
                                            int result2 =   int.parse(nmb_litre) * int.parse(prix_litre);
                                             
                                           int result4 = result1 + result2 ;
                                           Irrigation irrigation = Irrigation(
                                            nom: type,
                                            date: date.text,
                                            parcelle:widget.nomParcelle ,
                                            nbr_Ouvrier: nbr_Ouvrier,
                                            heur_Ouvrier: heur_Ouvrier,
                                            prix_heur_ouvrier: prix_heur_Ouvrier,
                                            nmb_litre: nmb_litre,
                                            prix_litre: prix_litre,
                                            total: result4,
                                            uid:_firebaseAuth.currentUser!.uid ,
                                          );
                                      _authServiceServAgriculteur.createIrrigation(
                                        _firebaseAuth.currentUser!.uid, irrigation);
                                         _authServiceServAgriculteur.createtravailIrrigation(
                                        _firebaseAuth.currentUser!.uid, irrigation);
                                          }
                                                                                Navigator.push(context, 
                                MaterialPageRoute(builder: (context)=>home1()));
                                          })
                                         
                                                            ),
                                                    ),
                                                    SizedBox(height: 36,),
            ],
          ),
        ),
      ),
    );
  }
}