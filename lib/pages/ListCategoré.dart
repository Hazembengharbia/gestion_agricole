import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:g_agricole/pages/form_foliaire.dart';
import 'package:g_agricole/pages/form_irrigation.dart';
import 'package:g_agricole/pages/form_labour.dart';
import 'package:g_agricole/pages/form_manuelle.dart';
import 'package:g_agricole/pages/form_recolte.dart';
import 'package:g_agricole/utils/global.dart';

class Categorie extends StatefulWidget {
  Categorie({super.key, required this.nomParcelle});
  final String nomParcelle;
  @override
  State<Categorie> createState() => _CategorieState();
}

class _CategorieState extends State<Categorie> {
  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Scaffold(
      body: Container(
        child: ListView(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 20.w, right: 20.w),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => formFolaire(
                                nomParcelle: widget.nomParcelle,
                              )));
                },
                child: Container(
                  height: 200.h,
                  width: 530.w,
                  decoration: BoxDecoration(
                      color: Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                          image: AssetImage("assets/o1.png"),
                          fit: BoxFit.cover),
                      boxShadow: [
                        BoxShadow(
                            color: Color.fromARGB(92, 11, 13, 10),
                            blurRadius: 10,
                            offset: Offset(7, 7))
                      ]),
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          SizedBox(width: 179.4.w),
                          ClipRRect(
                              child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                            child: Container(
                              height: 200.h,
                              width: 140.6.w,
                              decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 1, 54, 21)
                                      .withOpacity(0.5),
                                  borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(10),
                                    bottomRight: Radius.circular(10),
                                  )),
                              child: Center(
                                child: Text(
                                  "Traitement \n   foliaire",
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 255, 255, 255),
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
              padding: EdgeInsets.only(left: 20.w, right: 20.w),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => form_manuelle(
                                nomParcelle: widget.nomParcelle,
                              )));
                },
                child: Container(
                  height: 200.h,
                  width: 400.w,
                  decoration: BoxDecoration(
                      color: Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                          image: AssetImage("assets/h2.png"),
                          fit: BoxFit.cover),
                      boxShadow: [
                        BoxShadow(
                            color: Color.fromARGB(92, 11, 13, 10),
                            blurRadius: 10,
                            offset: Offset(7, 7))
                      ]),
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          SizedBox(width: 179.4.w),
                          ClipRRect(
                              child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                            child: Container(
                              height: 200.h,
                              width: 140.6.w,
                              decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 1, 54, 21)
                                      .withOpacity(0.5),
                                  borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(10),
                                    bottomRight: Radius.circular(10),
                                  )),
                              child: Center(
                                child: Text(
                                  "      Taille \n  Manuelle",
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 255, 255, 255),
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
              padding: EdgeInsets.only(left: 20.w, right: 20.w),
              child: InkWell(
                onTap: () {
                  global.nomParcelle;
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => form_labour(
                                nomParcelle: widget.nomParcelle,
                              )));
                },
                child: Container(
                  height: 200.h,
                  width: 400.w,
                  decoration: BoxDecoration(
                      color: Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                          image: AssetImage("assets/labour2.png"),
                          fit: BoxFit.cover),
                      boxShadow: [
                        BoxShadow(
                            color: Color.fromARGB(92, 11, 13, 10),
                            blurRadius: 10,
                            offset: Offset(7, 7))
                      ]),
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          SizedBox(width: 179.4.w),
                          ClipRRect(
                              child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                            child: Container(
                              height: 200.h,
                              width: 140.6.w,
                              decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 1, 54, 21)
                                      .withOpacity(0.5),
                                  borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(10),
                                    bottomRight: Radius.circular(10),
                                  )),
                              child: Center(
                                child: Text(
                                  "Labour",
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 255, 255, 255),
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
              padding: EdgeInsets.only(left: 20.w, right: 20.w),
              child: InkWell(
                onTap: () {
                  global.nomParcelle;
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => form_irrigation(
                                nomParcelle: widget.nomParcelle,
                              )));
                },
                child: Container(
                  height: 200.h,
                  width: 400.w,
                  decoration: BoxDecoration(
                      color: Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                          image: AssetImage("assets/irrigation.png"),
                          fit: BoxFit.cover),
                      boxShadow: [
                        BoxShadow(
                            color: Color.fromARGB(92, 11, 13, 10),
                            blurRadius: 10,
                            offset: Offset(7, 7))
                      ]),
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          SizedBox(width: 179.4.w),
                          ClipRRect(
                              child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                            child: Container(
                              height: 200.h,
                              width: 140.6.w,
                              decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 1, 54, 21)
                                      .withOpacity(0.5),
                                  borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(10),
                                    bottomRight: Radius.circular(10),
                                  )),
                              child: Center(
                                child: Text(
                                  "Irrigation",
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 255, 255, 255),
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
              padding: EdgeInsets.only(left: 20.w, right: 20.w),
              child: InkWell(
                onTap: () {
                  global.nomParcelle;
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => form_recolte(
                                nomParcelle: widget.nomParcelle,
                              )));
                },
                child: Container(
                  height: 200.h,
                  width: 400.w,
                  decoration: BoxDecoration(
                      color: Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                          image: AssetImage("assets/recolte.png"),
                          fit: BoxFit.cover),
                      boxShadow: [
                        BoxShadow(
                            color: Color.fromARGB(92, 11, 13, 10),
                            blurRadius: 10,
                            offset: Offset(7, 7))
                      ]),
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          SizedBox(width: 179.4.w),
                          ClipRRect(
                              child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                            child: Container(
                              height: 200.h,
                              width: 140.6.w,
                              decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 1, 54, 21)
                                      .withOpacity(0.5),
                                  borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(10),
                                    bottomRight: Radius.circular(10),
                                  )),
                              child: Center(
                                child: Text(
                                  "Recolte",
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 255, 255, 255),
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
    );
  }
}
