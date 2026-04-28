
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:g_agricole/pages/detailTravailManuelle.dart';
import 'package:g_agricole/services/Agriculteur_services.dart';



ServAgriculteur _authServiceServAgriculteur =ServAgriculteur();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
class tailleManuelle extends StatefulWidget {
  tailleManuelle({super.key, required this.uidagriculteur, });
final String uidagriculteur;

  @override
  State<tailleManuelle> createState() => _tailleManuelleState();
}

class _tailleManuelleState extends State<tailleManuelle> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF0C6E30),
        title: Padding(
          padding: const EdgeInsets.only(
            left: 100
          ),
          child: Text("Travails"),
        ),
      ),
      body: StreamBuilder(
        stream:  FirebaseFirestore.instance
                                   .collection("Taille Manuelle")
                                   .where("uid", isEqualTo: widget.uidagriculteur  )
                                   
                                   
                                   .snapshots(),
        builder: (context, snapshot) {
          if(snapshot.hasData){
          return ListView.builder(
                          
                            itemCount: snapshot.data!.docs.length,
                            itemBuilder:(context, index) {
                    
                                   
                                                          return Padding(
            padding: const EdgeInsets.only(left: 20,
            right: 20,top: 30),
            child: Stack(
              children: [
                InkWell(
                  onTap: () {
                    var uidRestaurant=snapshot.data!.docs[index].id;
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> detailTravailmanuelle(
                     uid: uidRestaurant,
                      
                    )));
                  },
                  child: Container(
                    height: 120,
                    width: 500,
                    decoration: BoxDecoration(
                      color: Color(0xFFE4F2E4),
                      borderRadius: BorderRadius.circular(10),
                       boxShadow: [
                            BoxShadow(
                              color: Color.fromARGB(73, 11, 13, 10),
                              blurRadius: 10,
                              offset: Offset(7, 7)
                            )
                          ]
                    ),
                    child: Column(children: [
                      SizedBox(height: 20,),
                      Row(
                          children: [
                           
                            
                            SizedBox(width: 110,),
                            Padding(
                              padding:  EdgeInsets.only(
                                
                              ),
                              child: Text(snapshot.data!.docs[index]['nom'],
                              style: TextStyle(
                                            color: Color(0xFF0C6E30),
                                            fontSize: 19,
                                            fontWeight: FontWeight.w500
                                           ),),
                            ),
                          ],
                        ),
                      SizedBox(height: 10,),
                       Row(
                          children: [
                            SizedBox(width: 110,),
                            Text(snapshot.data!.docs[index]['parcelle'],
                            style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 19,
                                          fontWeight: FontWeight.w500
                                         ),),
                                        
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 180,top: 10),
                          child: Text(snapshot.data!.docs[index]['date'],
                              style: TextStyle(
                                            color: Colors.red,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500
                                           ),),
                        ),
                      
                    ]),
                  ),
                ),
                Positioned(
                  top: 30,
                  left: 30,
                  child: Image.asset("assets/scissors.png",
                            height: 60,width: 60,),
                ),
                 
              ],
            ),
          );
                            }
          );
        }else{
          return Container();
        }
        }
      ),
    );
  }
}