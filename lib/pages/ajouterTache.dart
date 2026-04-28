import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:g_agricole/pages/ListCategor%C3%A9.dart';
import 'package:g_agricole/services/Agriculteur_services.dart';

ServAgriculteur _authServiceServAgriculteur = ServAgriculteur();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
User user = _firebaseAuth.currentUser!;

// ignore: must_be_immutable
class ajouterTache extends StatefulWidget {
  ajouterTache({super.key});
  User user = _firebaseAuth.currentUser!;
  @override
  State<ajouterTache> createState() => _ajouterTacheState();
}

class _ajouterTacheState extends State<ajouterTache> {
  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF0C6E30),
        title: Padding(
          padding: EdgeInsets.only(left: 50.h),
          child: Text("Ajouter tâche", style: TextStyle(color: Colors.white)),
        ),
      ),
      body: Container(
        child: Column(
          children: [
            Container(
              height: 646,
              width: 370,
              child: Container(
                height: 648,
                child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('Parcelle')
                        .where("uid", isEqualTo: widget.user.uid)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        return ListView.builder(
                            itemCount: snapshot.data!.docs.length,
                            itemBuilder: (context, index) {
                              return InkWell(
                                onTap: () {
                                  var nomParcelle =
                                      snapshot.data!.docs[index]['nomParcelle'];

                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Categorie(
                                          nomParcelle: nomParcelle,
                                        ),
                                      ));
                                },
                                child: Stack(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: 20.w, right: 20.w, top: 30.h),
                                      child: Container(
                                        height: 200.h,
                                        width: 500.w,
                                        decoration: BoxDecoration(
                                            color: Color.fromARGB(
                                                255, 255, 255, 255),
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            image: DecorationImage(
                                                image: NetworkImage(snapshot
                                                    .data!
                                                    .docs[index]['imageUrl']),
                                                fit: BoxFit.cover),
                                            boxShadow: [
                                              BoxShadow(
                                                  color: Color.fromARGB(
                                                      73, 11, 13, 10),
                                                  blurRadius: 10,
                                                  offset: Offset(7, 7))
                                            ]),
                                      ),
                                    ),
                                    Positioned(
                                      top: 50,
                                      left: 200,
                                      child: Row(
                                        children: [
                                          Text(
                                            snapshot.data!.docs[index]
                                                ['nomParcelle'],
                                            style: TextStyle(
                                                fontSize: 19,
                                                decoration:
                                                    TextDecoration.underline,
                                                color: Color(0xFF0C6E30),
                                                fontWeight: FontWeight.w600),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            });
                      } else {
                        return Container();
                      }
                    }),
              ),
            )
          ],
        ),
      ),
    );
  }
}
