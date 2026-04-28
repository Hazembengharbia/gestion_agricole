import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:g_agricole/services/Agriculteur_services.dart';

User user = _firebaseAuth.currentUser!;
ServAgriculteur _authServiceServAgriculteur = ServAgriculteur();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

// ignore: must_be_immutable
class listTravail extends StatefulWidget {
  listTravail({super.key});
  User user = _firebaseAuth.currentUser!;
  @override
  State<listTravail> createState() => _listTravailState();
}

class _listTravailState extends State<listTravail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF0C6E30),
          title: Padding(
            padding: const EdgeInsets.only(left: 100),
            child: Text("Travaux"),
          ),
        ),
        body: StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection("Tache")
                .where("uid", isEqualTo: widget.user.uid)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return ListView.builder(
                    itemCount: snapshot.data!.docs.length,
                    itemBuilder: (context, index) {
                      DocumentSnapshot documentSnapshot =
                          snapshot.data!.docs[index];
                      var image = documentSnapshot['nom'];

                      return Padding(
                        padding:
                            const EdgeInsets.only(left: 20, right: 20, top: 30),
                        child: Stack(children: [
                          InkWell(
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
                                        offset: Offset(7, 7))
                                  ]),
                              child: Column(children: [
                                SizedBox(
                                  height: 20,
                                ),
                                Row(
                                  children: [
                                    SizedBox(
                                      width: 110,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(),
                                      child: Text(
                                        snapshot.data!.docs[index]['nom'],
                                        style: TextStyle(
                                            color: Color(0xFF0C6E30),
                                            fontSize: 19,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    SizedBox(
                                      width: 110,
                                    ),
                                    Text(
                                      snapshot.data!.docs[index]['parcelle'],
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 19,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.only(left: 160, top: 10),
                                  child: Text(
                                    snapshot.data!.docs[index]['date'],
                                    style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ]),
                            ),
                          ),
                          Positioned(
                              top: 30,
                              left: 30,
                              child: image == "Traitement foliaire"
                                  ? Image.asset(
                                      "assets/her.png",
                                      height: 60,
                                      width: 60,
                                    )
                                  : image == "Labour"
                                      ? Image.asset(
                                          "assets/tractor.png",
                                          height: 60,
                                          width: 60,
                                        )
                                      : image == "Taille Manuelle"
                                          ? Image.asset(
                                              "assets/scissors.png",
                                              height: 60,
                                              width: 60,
                                            )
                                          : Image.asset(
                                              "assets/tractor.png",
                                              height: 60,
                                              width: 60,
                                            )),
                          Positioned(
                            top: 40,
                            left: 270,
                            child: IconButton(
                                icon: Icon(Icons.delete,
                                    color: Colors.red,
                                    shadows: [
                                      BoxShadow(
                                        color: Colors.white,
                                        blurRadius: 10,
                                      )
                                    ]),
                                onPressed: () async {
                                  var nomT = snapshot.data!.docs[index]['nom'];
                                  var uidTravail =
                                      snapshot.data!.docs[index].id;
                                  showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AlertDialog(
                                            content: Container(
                                          height: 230,
                                          child: StreamBuilder(
                                              stream: FirebaseFirestore.instance
                                                  .collection('Tache')
                                                  .doc(uidTravail)
                                                  .snapshots(),
                                              builder: (context, snapshot) {
                                                return Column(
                                                  children: [
                                                    SizedBox(
                                                      height: 50,
                                                    ),
                                                    Text(
                                                      "Voulez-vous supprimer ce Travail",
                                                      style: TextStyle(
                                                          fontSize: 22,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                    SizedBox(height: 30),
                                                    Row(
                                                      children: [
                                                        SizedBox(
                                                          width: 10,
                                                        ),
                                                        Container(
                                                          height: 50,
                                                          width: 100,
                                                          decoration: BoxDecoration(
                                                              color: Colors.red,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          13)),
                                                          child:
                                                              CupertinoButton(
                                                            child: Text(
                                                              "Delet",
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .white),
                                                            ),
                                                            onPressed:
                                                                () async {
                                                              snapshot.data!
                                                                  .reference
                                                                  .delete()
                                                                  .whenComplete(() =>
                                                                      Navigator.pop(
                                                                          context));
                                                            },
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: 20,
                                                        ),
                                                        Container(
                                                          height: 50,
                                                          width: 100,
                                                          decoration: BoxDecoration(
                                                              color: Color
                                                                  .fromARGB(
                                                                      255,
                                                                      193,
                                                                      193,
                                                                      193),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          13)),
                                                          child:
                                                              CupertinoButton(
                                                            child: Text(
                                                              "Cancel",
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .white),
                                                            ),
                                                            onPressed:
                                                                () async {
                                                              Navigator.pop(
                                                                  context);
                                                            },
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                  ],
                                                );
                                              }),
                                        ));
                                      });
                                }),
                          ),
                        ]),
                      );
                    });
              } else {
                return Container();
              }
            }));
  }
}
