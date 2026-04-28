import 'dart:ui';
import 'package:g_agricole/utils/global.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:g_agricole/pages/home.dart';
import 'package:g_agricole/services/Agriculteur_services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';

import '../models/Agriculteur.dart';
import 'navigationAgriculteur.dart';

ServAgriculteur _authServiceAgriculteur = ServAgriculteur();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

final registerKey = GlobalKey<FormState>();
TextEditingController emailCtr = TextEditingController();
TextEditingController nomCtr = TextEditingController();
TextEditingController prenomCtr = TextEditingController();
TextEditingController adressCtr = TextEditingController();
TextEditingController motpasseCtr = TextEditingController();

class registre extends StatefulWidget {
  const registre({super.key});

  @override
  State<registre> createState() => _registreState();
}

class _registreState extends State<registre> {
  bool isEmailcorrect = false;
  bool isNomCorrect = false;
  bool isPrenomCorrect = false;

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
      body: Stack(
        children: [
          ClipRRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 2,
                sigmaY: 2,
              ),
              child: Container(
                height: double.infinity,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color.fromARGB(232, 36, 82, 86),
                        Color.fromARGB(224, 29, 21, 80),
                      ]),
                ),
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Stack(
                    children: [
                      Column(
                        children: [
                          SizedBox(
                            height: 70,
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
                          Form(
                              key: registerKey,
                              child: Column(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 40,
                                    ),
                                    child: Container(
                                      height: 50,
                                      child: TextFormField(
                                        controller: nomCtr,
                                        onChanged: (value) {
                                          setState(() {
                                            isNomCorrect =
                                                RegExp(r'^[a-z- A-Z]+$')
                                                    .hasMatch(value);
                                            /* print(val + " " + isEmail(val).toString());*/
                                          });
                                        },
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return 'Name cannot be empty';
                                          }
                                          if (!RegExp(r'^[a-z- A-Z]+$')
                                              .hasMatch(value)) {
                                            return 'Please enter correct name';
                                          } else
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
                                                    color: Color.fromARGB(
                                                        255, 7, 11, 11),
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
                                            suffixIcon: isNomCorrect == false
                                                ? Icon(
                                                    Icons.close_sharp,
                                                    color: Colors.transparent,
                                                  )
                                                : Icon(
                                                    Icons.done,
                                                    color: Colors.green,
                                                  ),
                                            prefixIcon: Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 2),
                                              child: SizedBox(
                                                width: 70,
                                                child: Icon(
                                                  Icons.person,
                                                  size: 26,
                                                  color: Color(0xFF5DCDD7),
                                                  shadows: [
                                                    BoxShadow(
                                                        color: Color.fromARGB(
                                                            255, 7, 11, 11),
                                                        offset: Offset(3, 3),
                                                        spreadRadius: 1,
                                                        blurRadius: 15),
                                                    BoxShadow(
                                                        color: Color.fromARGB(
                                                            255, 31, 62, 65),
                                                        offset: Offset(-3, -3),
                                                        blurRadius: 15,
                                                        spreadRadius: 1)
                                                  ],
                                                ),
                                              ),
                                            ),
                                            labelText: "Nom",
                                            hintText: "Nom d'tilisateur",
                                            hintStyle: TextStyle(
                                                color: Color(0xFF5DCDD7),
                                                shadows: [
                                                  BoxShadow(
                                                      color: Color.fromARGB(
                                                          255, 7, 11, 11),
                                                      offset: Offset(3, 3),
                                                      spreadRadius: 1,
                                                      blurRadius: 15),
                                                  BoxShadow(
                                                      color: Color.fromARGB(
                                                          255, 31, 62, 65),
                                                      offset: Offset(-3, -3),
                                                      blurRadius: 15,
                                                      spreadRadius: 1)
                                                ],
                                                fontWeight: FontWeight.w400,
                                                fontSize: 15),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                  color: Color.fromARGB(
                                                      255, 255, 255, 255),
                                                  width: 1),
                                            ),
                                            floatingLabelStyle: TextStyle(
                                              color: Color(0xFF5DCDD7),
                                              fontWeight: FontWeight.w400,
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color: isNomCorrect == false
                                                        ? Color.fromARGB(
                                                            128, 255, 17, 0)
                                                        : Colors.green,
                                                    width: 1))),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 40,
                                    ),
                                    child: Container(
                                      height: 50,
                                      child: TextFormField(
                                        onChanged: (value) {
                                          setState(() {
                                            isPrenomCorrect =
                                                RegExp(r'^[a-z- A-Z]+$')
                                                    .hasMatch(value);
                                            /* print(val + " " + isEmail(val).toString());*/
                                          });
                                        },
                                        controller: prenomCtr,
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return 'Name cannot be empty';
                                          }
                                          if (!RegExp(r'^[a-z- A-Z]+$')
                                              .hasMatch(value)) {
                                            return 'Please enter correct name';
                                          } else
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
                                                    color: Color.fromARGB(
                                                        255, 7, 11, 11),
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
                                            suffixIcon: isPrenomCorrect == false
                                                ? Icon(
                                                    Icons.close_sharp,
                                                    color: Colors.transparent,
                                                  )
                                                : Icon(
                                                    Icons.done,
                                                    color: Colors.green,
                                                  ),
                                            prefixIcon: Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 2),
                                              child: SizedBox(
                                                width: 70,
                                                child: Icon(
                                                  Icons.person,
                                                  size: 26,
                                                  color: Color(0xFF5DCDD7),
                                                  shadows: [
                                                    BoxShadow(
                                                        color: Color.fromARGB(
                                                            255, 7, 11, 11),
                                                        offset: Offset(3, 3),
                                                        spreadRadius: 1,
                                                        blurRadius: 15),
                                                    BoxShadow(
                                                        color: Color.fromARGB(
                                                            255, 31, 62, 65),
                                                        offset: Offset(-3, -3),
                                                        blurRadius: 15,
                                                        spreadRadius: 1)
                                                  ],
                                                ),
                                              ),
                                            ),
                                            labelText: "Prénom",
                                            hintText: "Prénom d'utilisateur",
                                            hintStyle: TextStyle(
                                                color: Color(0xFF5DCDD7),
                                                shadows: [
                                                  BoxShadow(
                                                      color: Color.fromARGB(
                                                          255, 7, 11, 11),
                                                      offset: Offset(3, 3),
                                                      spreadRadius: 1,
                                                      blurRadius: 15),
                                                  BoxShadow(
                                                      color: Color.fromARGB(
                                                          255, 31, 62, 65),
                                                      offset: Offset(-3, -3),
                                                      blurRadius: 15,
                                                      spreadRadius: 1)
                                                ],
                                                fontWeight: FontWeight.w400,
                                                fontSize: 15),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                  color: Color.fromARGB(
                                                      255, 255, 255, 255),
                                                  width: 1),
                                            ),
                                            floatingLabelStyle: TextStyle(
                                              color: Color(0xFF5DCDD7),
                                              fontWeight: FontWeight.w400,
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color:
                                                        isPrenomCorrect == false
                                                            ? Color.fromARGB(
                                                                128, 255, 17, 0)
                                                            : Colors.green,
                                                    width: 1))),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 40,
                                    ),
                                    child: Container(
                                      height: 50,
                                      child: TextFormField(
                                        controller: emailCtr,
                                        onChanged: (value) {
                                          setState(() {
                                            isEmailcorrect = RegExp(
                                                    r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))+$')
                                                .hasMatch(value);
                                            /* print(val + " " + isEmail(val).toString());*/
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
                                                    color: Color.fromARGB(
                                                        255, 7, 11, 11),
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
                                              padding: const EdgeInsets.only(
                                                  left: 2),
                                              child: SizedBox(
                                                width: 70,
                                                child: Icon(
                                                  Icons.alternate_email,
                                                  size: 26,
                                                  color: Color(0xFF5DCDD7),
                                                  shadows: [
                                                    BoxShadow(
                                                        color: Color.fromARGB(
                                                            255, 7, 11, 11),
                                                        offset: Offset(3, 3),
                                                        spreadRadius: 1,
                                                        blurRadius: 15),
                                                    BoxShadow(
                                                        color: Color.fromARGB(
                                                            255, 31, 62, 65),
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
                                                      color: Color.fromARGB(
                                                          255, 7, 11, 11),
                                                      offset: Offset(3, 3),
                                                      spreadRadius: 1,
                                                      blurRadius: 15),
                                                  BoxShadow(
                                                      color: Color.fromARGB(
                                                          255, 31, 62, 65),
                                                      offset: Offset(-3, -3),
                                                      blurRadius: 15,
                                                      spreadRadius: 1)
                                                ],
                                                fontWeight: FontWeight.w400,
                                                fontSize: 15),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                  color: Color.fromARGB(
                                                      255, 255, 255, 255),
                                                  width: 1),
                                            ),
                                            floatingLabelStyle: TextStyle(
                                              color: Color(0xFF5DCDD7),
                                              fontWeight: FontWeight.w400,
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color:
                                                        isEmailcorrect == false
                                                            ? Color.fromARGB(
                                                                128, 255, 17, 0)
                                                            : Colors.green,
                                                    width: 1))),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 40,
                                    ),
                                    child: Container(
                                      height: 50,
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton2(
                                          hint: Row(
                                            children: const [
                                              SizedBox(
                                                width: 47,
                                                child: Icon(
                                                    Icons.location_city_sharp,
                                                    size: 26,
                                                    color: Color(0xFF5DCDD7),
                                                    shadows: [
                                                      BoxShadow(
                                                          color: Color.fromARGB(
                                                              255, 7, 11, 11),
                                                          offset: Offset(3, 3),
                                                          spreadRadius: 1,
                                                          blurRadius: 15),
                                                      BoxShadow(
                                                          color: Color.fromARGB(
                                                              255, 31, 62, 65),
                                                          offset:
                                                              Offset(-3, -3),
                                                          blurRadius: 15,
                                                          spreadRadius: 1)
                                                    ]),
                                              ),
                                              SizedBox(
                                                width: 11,
                                              ),
                                              Text(
                                                'Ville',
                                                style: TextStyle(
                                                  color: Color.fromARGB(
                                                      255, 255, 255, 255),
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                            ],
                                          ),
                                          items: items
                                              .map((item) =>
                                                  DropdownMenuItem<String>(
                                                    value: item,
                                                    child: Row(
                                                      children: [
                                                        SizedBox(
                                                          width: 50,
                                                          child: Container(
                                                            child: Icon(
                                                                Icons
                                                                    .location_city_sharp,
                                                                size: 26,
                                                                color: Color(
                                                                    0xFF5DCDD7),
                                                                shadows: [
                                                                  BoxShadow(
                                                                      color: Color
                                                                          .fromARGB(
                                                                              255,
                                                                              7,
                                                                              11,
                                                                              11),
                                                                      offset:
                                                                          Offset(3,
                                                                              3),
                                                                      spreadRadius:
                                                                          1,
                                                                      blurRadius:
                                                                          15),
                                                                  BoxShadow(
                                                                      color: Color.fromARGB(
                                                                          255,
                                                                          31,
                                                                          62,
                                                                          65),
                                                                      offset:
                                                                          Offset(
                                                                              -3,
                                                                              -3),
                                                                      blurRadius:
                                                                          15,
                                                                      spreadRadius:
                                                                          1)
                                                                ]),
                                                          ),
                                                        ),
                                                        Text(
                                                          item,
                                                          style:
                                                              const TextStyle(
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ],
                                                    ),
                                                  ))
                                              .toList(),
                                          value: selectedValue,
                                          isExpanded: false,
                                          onChanged: (value) {
                                            setState(() {
                                              global.selectedsubject =
                                                  value as String;
                                              selectedValue = value as String;
                                            });
                                          },
                                          icon: const Icon(
                                            Icons.arrow_drop_down,
                                            size: 30,
                                          ),
                                          iconSize: 14,
                                          iconDisabledColor: Colors.grey,
                                          buttonHeight: 50,
                                          buttonWidth: 300,
                                          buttonPadding: const EdgeInsets.only(
                                              left: 14, right: 14),
                                          buttonDecoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                color: Color.fromARGB(
                                                    255, 255, 255, 255),
                                              ),
                                              color: Colors.transparent),
                                          buttonElevation: 2,
                                          itemHeight: 40,
                                          itemPadding: const EdgeInsets.only(
                                              left: 14, right: 14),
                                          dropdownMaxHeight: 200,
                                          dropdownWidth: 200,
                                          dropdownPadding: null,
                                          dropdownDecoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                            color:
                                                Color.fromARGB(255, 9, 13, 28),
                                          ),
                                          dropdownElevation: 8,
                                          scrollbarRadius:
                                              const Radius.circular(40),
                                          scrollbarThickness: 6,
                                          scrollbarAlwaysShow: true,
                                          offset: const Offset(0, -8),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 40,
                                    ),
                                    child: Container(
                                      height: 50,
                                      child: TextFormField(
                                        obscureText: isVisible,
                                        controller: motpasseCtr,
                                        onChanged: (value) {
                                          setState(() {
                                            isMotpasseCorrect =
                                                RegExp(r'^[a-zA-Z0-9]+$')
                                                    .hasMatch(value);
                                          });
                                        },
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return 'Password cannot be empty';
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
                                                    color: Color.fromARGB(
                                                        255, 7, 11, 11),
                                                    offset: Offset(3, 3),
                                                    spreadRadius: 1,
                                                    blurRadius: 15),
                                                BoxShadow(
                                                    color: Color.fromARGB(
                                                        255, 31, 62, 65),
                                                    offset: Offset(-3, -3),
                                                    blurRadius: 15,
                                                    spreadRadius: 1)
                                              ],
                                            ),
                                            prefixIcon: Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 2),
                                              child: SizedBox(
                                                width: 70,
                                                child: Icon(
                                                  Icons.lock,
                                                  size: 26,
                                                  color: Color(0xFF5DCDD7),
                                                  shadows: [
                                                    BoxShadow(
                                                        color: Color.fromARGB(
                                                            255, 7, 11, 11),
                                                        offset: Offset(3, 3),
                                                        spreadRadius: 1,
                                                        blurRadius: 15),
                                                    BoxShadow(
                                                        color: Color.fromARGB(
                                                            255, 31, 62, 65),
                                                        offset: Offset(-3, -3),
                                                        blurRadius: 15,
                                                        spreadRadius: 1)
                                                  ],
                                                ),
                                              ),
                                            ),
                                            suffixIcon: Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 10),
                                              child: IconButton(
                                                onPressed: () {
                                                  setState(() {
                                                    isVisible = !isVisible;
                                                  });
                                                },
                                                icon: isVisible
                                                    ? Icon(Icons.visibility,
                                                        color:
                                                            Color(0xFF5DCDD7),
                                                        shadows: [
                                                            BoxShadow(
                                                                color: Color
                                                                    .fromARGB(
                                                                        255,
                                                                        16,
                                                                        37,
                                                                        39),
                                                                offset: Offset(
                                                                    3, 3),
                                                                spreadRadius: 1,
                                                                blurRadius: 15),
                                                            BoxShadow(
                                                                color: Color
                                                                    .fromARGB(
                                                                        86,
                                                                        93,
                                                                        205,
                                                                        215),
                                                                offset: Offset(
                                                                    -3, -3),
                                                                blurRadius: 15,
                                                                spreadRadius: 1)
                                                          ])
                                                    : Icon(Icons.visibility_off,
                                                        color:
                                                            Color(0xFF5DCDD7),
                                                        shadows: [
                                                            BoxShadow(
                                                                color: Color
                                                                    .fromARGB(
                                                                        255,
                                                                        16,
                                                                        37,
                                                                        39),
                                                                offset: Offset(
                                                                    3, 3),
                                                                spreadRadius: 1,
                                                                blurRadius: 15),
                                                            BoxShadow(
                                                                color: Color
                                                                    .fromARGB(
                                                                        86,
                                                                        93,
                                                                        205,
                                                                        215),
                                                                offset: Offset(
                                                                    -3, -3),
                                                                blurRadius: 15,
                                                                spreadRadius: 1)
                                                          ]),
                                              ),
                                            ),
                                            labelText: "Mot de passe",
                                            hintText: "Mot de passe",
                                            hintStyle: TextStyle(
                                                color: Color(0xFF5DCDD7),
                                                shadows: [
                                                  BoxShadow(
                                                      color: Color.fromARGB(
                                                          255, 7, 11, 11),
                                                      offset: Offset(3, 3),
                                                      spreadRadius: 1,
                                                      blurRadius: 15),
                                                  BoxShadow(
                                                      color: Color.fromARGB(
                                                          255, 31, 62, 65),
                                                      offset: Offset(-3, -3),
                                                      blurRadius: 15,
                                                      spreadRadius: 1)
                                                ],
                                                fontWeight: FontWeight.w400,
                                                fontSize: 15),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                  color: Color.fromARGB(
                                                      255, 255, 255, 255),
                                                  width: 1),
                                            ),
                                            floatingLabelStyle: TextStyle(
                                              color: Color(0xFF5DCDD7),
                                              fontWeight: FontWeight.w400,
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color: isMotpasseCorrect ==
                                                            false
                                                        ? Color.fromARGB(
                                                            128, 255, 17, 0)
                                                        : Colors.green,
                                                    width: 1))),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 34,
                                  ),
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 40),
                                    child: Container(
                                      height: 54,
                                      width: 367,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Color.fromARGB(243, 11, 17, 26),
                                        boxShadow: [
                                          BoxShadow(
                                              color: Color.fromARGB(
                                                  0, 63, 46, 172),
                                              offset: Offset(-5, -5),
                                              spreadRadius: 1,
                                              blurRadius: 15),
                                          BoxShadow(
                                              color: Color.fromARGB(
                                                  0, 93, 205, 215),
                                              offset: Offset(5, 5),
                                              blurRadius: 15,
                                              spreadRadius: 1)
                                        ],
                                        border: const GradientBoxBorder(
                                            gradient: LinearGradient(
                                                begin: Alignment.topCenter,
                                                colors: [
                                                  Color.fromARGB(
                                                      181, 126, 195, 241),
                                                  Color.fromARGB(
                                                      255, 75, 47, 253),
                                                ],
                                                stops: [
                                                  0.1,
                                                  0.6
                                                ]),
                                            width: 2),
                                      ),
                                      child: CupertinoButton(
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          child: Text("s'inscrire",
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 16)),
                                          onPressed: () async {
                                            if (registerKey.currentState!
                                                .validate()) {
                                              dynamic credentials =
                                                  await _authServiceAgriculteur
                                                      .registerUser(
                                                          emailCtr.text.trim(),
                                                          motpasseCtr.text
                                                              .trim());
                                              if (credentials == null) {
                                                const snackBar = SnackBar(
                                                    content: Text(
                                                        "Verifier vos coordonnées"));
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(snackBar);
                                              } else {
                                                Navigator.pushReplacement(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (contex) =>
                                                            navigationAgriculteur()));
                                                Agriculteur agriculteur = Agriculteur(
                                                    nom: nomCtr.text,
                                                    prenom: prenomCtr.text,
                                                    email: emailCtr.text,
                                                    ville:
                                                        global.selectedsubject,
                                                    uid: _firebaseAuth
                                                        .currentUser!.uid);
                                                _authServiceAgriculteur
                                                    .createAgriculteurDocument(
                                                        _firebaseAuth
                                                            .currentUser!.uid,
                                                        agriculteur);
                                              }
                                            }
                                          }),
                                    ),
                                  ),
                                ],
                              ))
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
