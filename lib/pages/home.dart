// ignore_for_file: must_be_immutable, camel_case_types, unused_element, unnecessary_import

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:g_agricole/pages/TailleManuelle.dart';
import 'package:g_agricole/pages/TravailIrrigation.dart';
import 'package:g_agricole/pages/TravailLabour.dart';
import 'package:g_agricole/pages/TravailRecolte.dart';
import 'package:g_agricole/pages/Travailfolaire.dart';
import 'package:g_agricole/pages/ajouterTache.dart';
import 'package:g_agricole/pages/listParcelle.dart';
import 'package:g_agricole/pages/listTravail.dart';
import 'package:g_agricole/services/Agriculteur_services.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

User user = _firebaseAuth.currentUser!;
ServAgriculteur _authServiceServAgriculteur = ServAgriculteur();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

class home1 extends StatefulWidget {
  home1({super.key});
  User user = _firebaseAuth.currentUser!;
  @override
  State<home1> createState() => _home1State();
}

class _home1State extends State<home1> {
  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("Agriculteur")
            .doc(widget.user.uid)
            .snapshots(),
        builder: (context, AsyncSnapshot snapshot) {
          if (snapshot.hasData) {
            return Scaffold(
                backgroundColor: Color.fromARGB(255, 241, 241, 243),
                body: Container(
                  child: Stack(
                    children: [
                      Container(
                        height: double.infinity,
                        width: double.infinity,
                      ),
                      Positioned(
                        top: -540.h,
                        left: -193.w,
                        child: Container(
                          height: 800.h,
                          width: 740.w,
                          decoration: BoxDecoration(
                            color: Color(0xFF0C6E30),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Positioned(
                        child: Image.asset(
                          "assets/nature (1).png",
                          height: 190.h,
                          width: 190.w,
                        ),
                      ),
                      Positioned(
                        top: 30.h,
                        left: 230.w,
                        child: Image.asset(
                          "assets/nature (3).png",
                          height: 40.h,
                          width: 40.w,
                        ),
                      ),
                      Positioned(
                        left: 160.w,
                        child: Image.asset(
                          "assets/nature (1).png",
                          height: 70.h,
                          width: 70.w,
                        ),
                      ),
                      Positioned(
                        top: 0.h,
                        left: 270.w,
                        child: Image.asset(
                          "assets/nature (1).png",
                          height: 50.h,
                          width: 50.w,
                        ),
                      ),
                      Positioned(
                        top: 50.h,
                        left: 200.w,
                        child: Image.asset(
                          "assets/nature (3).png",
                          height: 80.h,
                          width: 80.w,
                        ),
                      ),
                      Positioned(
                        top: 10.h,
                        left: 340.w,
                        child: Image.asset(
                          "assets/nature (2).png",
                          height: 49.h,
                          width: 49.w,
                        ),
                      ),
                      Positioned(
                        top: 120.h,
                        left: 200.w,
                        child: Image.asset(
                          "assets/nature (2).png",
                          height: 49.h,
                          width: 49.w,
                        ),
                      ),
                      Positioned(
                        top: 30.h,
                        left: 300.w,
                        child: Image.asset(
                          "assets/nature (1).png",
                          height: 40.h,
                          width: 40.w,
                        ),
                      ),
                      Positioned(
                        top: 40.h,
                        left: 300.w,
                        child: Image.asset(
                          "assets/nature (2).png",
                          height: 120.h,
                          width: 120.w,
                        ),
                      ),
                      Positioned(
                        top: 20.h,
                        left: 10.w,
                        child: Image.asset(
                          "assets/nature (2).png",
                          height: 49.h,
                          width: 49.w,
                        ),
                      ),
                      Positioned(
                        top: 60.h,
                        left: 0.w,
                        child: Image.asset(
                          "assets/nature (1).png",
                          height: 49.h,
                          width: 49.w,
                        ),
                      ),
                      //    Positioned(
                      //   top: -540,
                      //   left: -193,
                      //   child: Container(
                      //     height: 800,
                      //     width: 800,
                      //     decoration: BoxDecoration(

                      //       shape: BoxShape.circle,

                      //              ),
                      //              child:  ClipRRect(
                      //                     child:BackdropFilter(
                      //                       filter: ImageFilter.blur(
                      //                         sigmaX: 1.3,
                      //                         sigmaY: 1.3
                      //                       ),

                      //                     child: Container(
                      //                       height: 800,
                      //     width: 800,
                      //                       decoration: BoxDecoration(
                      //                         shape: BoxShape.circle,

                      //                       ),
                      //                       child: Center(
                      //                         child: Text("Traitement \n   foliaire",
                      //                         style: TextStyle(
                      //                           color: Color.fromARGB(255, 255, 255, 255),
                      //                           fontSize: 23,

                      //                         ),),
                      //                       ),
                      //                     ),
                      //                     )
                      //                   ),
                      //   ),
                      // ),
                      Positioned(
                        top: 150.h,
                        child: Padding(
                          padding: EdgeInsets.only(left: 20.w, right: 30.w),
                          child: Container(
                            height: 80.h,
                            width: 320.w,
                            decoration: BoxDecoration(
                                color: Color.fromARGB(255, 255, 255, 255),
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                      color: Color.fromARGB(160, 108, 148, 94),
                                      blurRadius: 10)
                                ]),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 20.w,
                                ),
                                Container(
                                  child: Image.asset(
                                    "assets/famer.png",
                                    height: 64.h,
                                    width: 64.w,
                                  ),
                                ),
                                SizedBox(
                                  width: 20.w,
                                ),
                                Column(
                                  children: [
                                    SizedBox(
                                      height: 15.h,
                                    ),
                                    Text(
                                      snapshot.data!['nom'],
                                      style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 17,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          right: 70.w, top: 7.w),
                                      child: const Text(
                                        "Agriculteur",
                                        style: TextStyle(
                                            color: Color.fromARGB(
                                                255, 14, 122, 53),
                                            fontSize: 17,
                                            fontWeight: FontWeight.w400),
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      ),

                      Positioned(
                        top: 220.h,
                        child: Container(
                          height: 200.h,
                          width: 430.w,
                          child: Row(
                            children: [
                              SizedBox(
                                width: 22.w,
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            listParcelle(user),
                                      ));
                                },
                                child: Container(
                                  height: 96.h,
                                  width: 96.w,
                                  decoration: BoxDecoration(
                                      color: const Color.fromARGB(
                                          255, 255, 255, 255),
                                      borderRadius: BorderRadius.circular(10),
                                      boxShadow: const [
                                        BoxShadow(
                                            color:
                                                Color.fromARGB(40, 11, 13, 10),
                                            blurRadius: 10)
                                      ]),
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 14.h,
                                      ),
                                      Image.asset(
                                        "assets/par.png",
                                        height: 50.h,
                                        width: 50.w,
                                      ),
                                      const SizedBox(
                                        height: 9,
                                      ),
                                      const Text(
                                        "Parcelles",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 15.w,
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => listTravail(),
                                      ));
                                },
                                child: Container(
                                  height: 96.h,
                                  width: 96.w,
                                  decoration: BoxDecoration(
                                      color: Color.fromARGB(255, 255, 255, 255),
                                      borderRadius: BorderRadius.circular(10),
                                      boxShadow: const [
                                        BoxShadow(
                                            color:
                                                Color.fromARGB(40, 11, 13, 10),
                                            blurRadius: 10)
                                      ]),
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 14.h,
                                      ),
                                      Image.asset(
                                        "assets/farmer2.png",
                                        height: 50.h,
                                        width: 50.h,
                                      ),
                                      SizedBox(
                                        height: 9.h,
                                      ),
                                      const Text(
                                        "Travails",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 15.w,
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ajouterTache(),
                                      ));
                                },
                                child: Container(
                                  height: 96.h,
                                  width: 96.w,
                                  decoration: BoxDecoration(
                                      color: Color.fromARGB(255, 255, 255, 255),
                                      borderRadius: BorderRadius.circular(10),
                                      boxShadow: const [
                                        BoxShadow(
                                            color:
                                                Color.fromARGB(40, 11, 13, 10),
                                            blurRadius: 10)
                                      ]),
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 14.h,
                                      ),
                                      Image.asset(
                                        "assets/farmer1.png",
                                        height: 50.h,
                                        width: 50.w,
                                      ),
                                      SizedBox(
                                        height: 9.h,
                                      ),
                                      const Text(
                                        "Tâche",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600),
                                      )
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                          top: 396.h,
                          left: 29.w,
                          child: const Text(
                            "My Fields",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 19,
                                fontWeight: FontWeight.w600),
                          )),
                      Positioned(
                        top: 420.h,
                        // ignore: sized_box_for_whitespace
                        child: Container(
                          height: 321.h,
                          width: 390.w,
                          child: ListView(
                            children: [
                              Padding(
                                padding:
                                    EdgeInsets.only(left: 20.w, right: 48.w),
                                child: InkWell(
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => travail(
                                            uidagriculteur: widget.user.uid,
                                          ),
                                        ));
                                  },
                                  child: Container(
                                    height: 200.h,
                                    width: 400.w,
                                    decoration: BoxDecoration(
                                        color: const Color.fromARGB(
                                            255, 255, 255, 255),
                                        borderRadius: BorderRadius.circular(10),
                                        image: const DecorationImage(
                                            image: AssetImage("assets/o1.png"),
                                            fit: BoxFit.cover),
                                        boxShadow: const [
                                          BoxShadow(
                                              color: Color.fromARGB(
                                                  92, 11, 13, 10),
                                              blurRadius: 10,
                                              offset: Offset(7, 7))
                                        ]),
                                    child: Stack(
                                      children: [
                                        Row(
                                          children: [
                                            SizedBox(width: 181.4.w),
                                            ClipRRect(
                                                child: BackdropFilter(
                                              filter: ImageFilter.blur(
                                                  sigmaX: 1, sigmaY: 1),
                                              child: Container(
                                                height: 200.h,
                                                width: 140.6.w,
                                                decoration: BoxDecoration(
                                                    color: const Color.fromARGB(
                                                            255, 1, 54, 21)
                                                        .withOpacity(0.5),
                                                    borderRadius:
                                                        const BorderRadius.only(
                                                      topRight:
                                                          Radius.circular(10),
                                                      bottomRight:
                                                          Radius.circular(10),
                                                    )),
                                                child: const Center(
                                                  child: Text(
                                                    "Traitement \n   foliaire",
                                                    style: TextStyle(
                                                      color: Color.fromARGB(
                                                          255, 255, 255, 255),
                                                      fontSize: 23,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            )),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 14.h,
                              ),
                              Padding(
                                padding:
                                    EdgeInsets.only(left: 20.w, right: 48.w),
                                child: InkWell(
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => tailleManuelle(
                                            uidagriculteur: widget.user.uid,
                                          ),
                                        ));
                                  },
                                  child: Container(
                                    height: 200.h,
                                    width: 400.w,
                                    decoration: BoxDecoration(
                                        color:
                                            Color.fromARGB(255, 255, 255, 255),
                                        borderRadius: BorderRadius.circular(10),
                                        image: DecorationImage(
                                            image: AssetImage("assets/h2.png"),
                                            fit: BoxFit.cover),
                                        boxShadow: [
                                          BoxShadow(
                                              color: Color.fromARGB(
                                                  92, 11, 13, 10),
                                              blurRadius: 10,
                                              offset: Offset(7, 7))
                                        ]),
                                    child: Stack(
                                      children: [
                                        Row(
                                          children: [
                                            SizedBox(width: 181.4.w),
                                            ClipRRect(
                                                child: BackdropFilter(
                                              filter: ImageFilter.blur(
                                                  sigmaX: 1, sigmaY: 1),
                                              child: Container(
                                                height: 200.h,
                                                width: 140.6.w,
                                                decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                            255, 1, 54, 21)
                                                        .withOpacity(0.5),
                                                    borderRadius:
                                                        BorderRadius.only(
                                                      topRight:
                                                          Radius.circular(10),
                                                      bottomRight:
                                                          Radius.circular(10),
                                                    )),
                                                child: Center(
                                                  child: Text(
                                                    "      Taille \n  Manuelle",
                                                    style: TextStyle(
                                                      color: Color.fromARGB(
                                                          255, 255, 255, 255),
                                                      fontSize: 23,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            )),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 14.h,
                              ),
                              Padding(
                                padding:
                                    EdgeInsets.only(left: 20.w, right: 48.w),
                                child: InkWell(
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => labour(
                                            uidagriculteur: widget.user.uid,
                                          ),
                                        ));
                                  },
                                  child: Container(
                                    height: 200.h,
                                    width: 400.w,
                                    decoration: BoxDecoration(
                                        color:
                                            Color.fromARGB(255, 255, 255, 255),
                                        borderRadius: BorderRadius.circular(10),
                                        image: DecorationImage(
                                            image: AssetImage(
                                                "assets/labour2.png"),
                                            fit: BoxFit.cover),
                                        boxShadow: [
                                          BoxShadow(
                                              color: Color.fromARGB(
                                                  92, 11, 13, 10),
                                              blurRadius: 10,
                                              offset: Offset(7, 7))
                                        ]),
                                    child: Stack(
                                      children: [
                                        Row(
                                          children: [
                                            SizedBox(width: 181.4.w),
                                            ClipRRect(
                                                child: BackdropFilter(
                                              filter: ImageFilter.blur(
                                                  sigmaX: 1, sigmaY: 1),
                                              child: Container(
                                                height: 200.h,
                                                width: 140.6.w,
                                                decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                            255, 1, 54, 21)
                                                        .withOpacity(0.5),
                                                    borderRadius:
                                                        BorderRadius.only(
                                                      topRight:
                                                          Radius.circular(10),
                                                      bottomRight:
                                                          Radius.circular(10),
                                                    )),
                                                child: Center(
                                                  child: Text(
                                                    "Labour",
                                                    style: TextStyle(
                                                      color: Color.fromARGB(
                                                          255, 255, 255, 255),
                                                      fontSize: 23,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            )),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 14.h,
                              ),
                              Padding(
                                padding:
                                    EdgeInsets.only(left: 20.w, right: 48.w),
                                child: InkWell(
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              travailIrrigation(
                                            uidagriculteur: widget.user.uid,
                                          ),
                                        ));
                                  },
                                  child: Container(
                                    height: 200.h,
                                    width: 400.w,
                                    decoration: BoxDecoration(
                                        color:
                                            Color.fromARGB(255, 255, 255, 255),
                                        borderRadius: BorderRadius.circular(10),
                                        image: DecorationImage(
                                            image: AssetImage(
                                                "assets/irrigation.png"),
                                            fit: BoxFit.cover),
                                        boxShadow: [
                                          BoxShadow(
                                              color: Color.fromARGB(
                                                  92, 11, 13, 10),
                                              blurRadius: 10,
                                              offset: Offset(7, 7))
                                        ]),
                                    child: Stack(
                                      children: [
                                        Row(
                                          children: [
                                            SizedBox(width: 181.4.w),
                                            ClipRRect(
                                                child: BackdropFilter(
                                              filter: ImageFilter.blur(
                                                  sigmaX: 1, sigmaY: 1),
                                              child: Container(
                                                height: 200.h,
                                                width: 140.6.w,
                                                decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                            255, 1, 54, 21)
                                                        .withOpacity(0.5),
                                                    borderRadius:
                                                        BorderRadius.only(
                                                      topRight:
                                                          Radius.circular(10),
                                                      bottomRight:
                                                          Radius.circular(10),
                                                    )),
                                                child: Center(
                                                  child: Text(
                                                    "  Irrigation",
                                                    style: TextStyle(
                                                      color: Color.fromARGB(
                                                          255, 255, 255, 255),
                                                      fontSize: 23,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            )),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 14.h,
                              ),
                              Padding(
                                padding:
                                    EdgeInsets.only(left: 20.w, right: 48.w),
                                child: InkWell(
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => travailRecolte(
                                            uidagriculteur: widget.user.uid,
                                          ),
                                        ));
                                  },
                                  child: Container(
                                    height: 200.h,
                                    width: 400.w,
                                    decoration: BoxDecoration(
                                        color:
                                            Color.fromARGB(255, 255, 255, 255),
                                        borderRadius: BorderRadius.circular(10),
                                        image: DecorationImage(
                                            image: AssetImage(
                                                "assets/recolte.png"),
                                            fit: BoxFit.cover),
                                        boxShadow: [
                                          BoxShadow(
                                              color: Color.fromARGB(
                                                  92, 11, 13, 10),
                                              blurRadius: 10,
                                              offset: Offset(7, 7))
                                        ]),
                                    child: Stack(
                                      children: [
                                        Row(
                                          children: [
                                            SizedBox(width: 181.4.w),
                                            ClipRRect(
                                                child: BackdropFilter(
                                              filter: ImageFilter.blur(
                                                  sigmaX: 1, sigmaY: 1),
                                              child: Container(
                                                height: 200.h,
                                                width: 140.6.w,
                                                decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                            255, 1, 54, 21)
                                                        .withOpacity(0.5),
                                                    borderRadius:
                                                        BorderRadius.only(
                                                      topRight:
                                                          Radius.circular(10),
                                                      bottomRight:
                                                          Radius.circular(10),
                                                    )),
                                                child: Center(
                                                  child: Text(
                                                    "Recolte",
                                                    style: TextStyle(
                                                      color: Color.fromARGB(
                                                          255, 255, 255, 255),
                                                      fontSize: 23,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            )),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 154.h,
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ));
          } else {
            return Container();
          }
        });
  }
}
