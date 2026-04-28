import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:g_agricole/models/travail_foliaire.dart';
import 'package:g_agricole/utils/global.dart';
import 'package:g_agricole/pages/home.dart';
import 'package:g_agricole/services/Agriculteur_services.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

ServAgriculteur _authServiceServAgriculteur = ServAgriculteur();
final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
final foliairekey = GlobalKey<FormState>();
// TextEditingController quantite = TextEditingController();
// TextEditingController prix_heur_tracteur = TextEditingController();
// TextEditingController prix_heur_Ouvrier = TextEditingController();
// TextEditingController prix_intrant = TextEditingController();
// TextEditingController heur_tracteur = TextEditingController();
// TextEditingController nbr_Ouvrier = TextEditingController();
TextEditingController date = TextEditingController();
// TextEditingController material= TextEditingController();
// TextEditingController heur_Ouvrier = TextEditingController();

String quantite = "";
String prix_heur_tracteur = "";
String prix_heur_Ouvrier = "";
String prix_intrant = "";
String heur_tracteur = "";
String nbr_Ouvrier = "";

String material = "";
String heur_Ouvrier = "";

class formFolaire extends StatefulWidget {
  formFolaire({super.key, required this.nomParcelle});
  final String nomParcelle;
  @override
  State<formFolaire> createState() => _formFolaireState();
}

class _formFolaireState extends State<formFolaire> {
  String? selectedValue1;
  bool datecorrect = false;
  var type = "Traitement foliaire";
  final List<String> items1 = [
    'Decis Exp',
    'Amonitre',
    'Fosburi',
    'Lorem',
    'Lipsum',
    'Biostart',
    'EX-trait',
    'Pextrol',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF0C6E30),
        title: Padding(
          padding: EdgeInsets.only(left: 50),
          child: Text("Ajouter travail", style: TextStyle(color: Colors.white)),
        ),
      ),
      body: Container(
        child: Form(
          key: foliairekey,
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              children: [
                SizedBox(
                  height: 60,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border(
                            top: BorderSide(
                                color: Color.fromARGB(255, 147, 147, 147),
                                width: 2),
                            left: BorderSide(
                                color: Color.fromARGB(255, 147, 147, 147),
                                width: 2),
                            bottom: BorderSide(
                                color: Color.fromARGB(255, 147, 147, 147),
                                width: 2),
                            right: BorderSide(
                                color: Color.fromARGB(255, 147, 147, 147),
                                width: 2))),
                    height: 64,
                    child: Row(
                      children: [
                        SizedBox(
                          width: 12,
                        ),
                        Image.asset(
                          "assets/spade.png",
                          height: 37,
                          width: 37,
                        ),
                        SizedBox(
                          width: 12,
                        ),
                        Text(
                          type,
                          style: TextStyle(
                              fontSize: 16,
                              color: Color.fromARGB(255, 0, 0, 0)),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 16,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 29),
                  child: Container(
                    height: 64,
                    child: TextFormField(
                      controller: date,
                      style: TextStyle(
                        color: Color(0xFF0C6E30),
                        fontWeight: FontWeight.w500,
                      ),
                      onTap: () async {
                        DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2101));
                        if (pickedDate != null) {
                          String formtteDate =
                              DateFormat("dd-MM-yyyy").format(pickedDate);
                          setState(() {
                            date.text = formtteDate.toString();
                          });
                        } else {
                          print("Not selected");
                        }
                      },
                      validator: (val) {
                        if (val!.isEmpty) {
                          return 'Date cannot be empty ';
                        }

                        return null;
                      },
                      decoration: InputDecoration(
                          labelStyle: TextStyle(color: Color(0xFFFFBA5F)),
                          hintStyle: TextStyle(color: Colors.white),
                          hintText: "Date",
                          labelText: "Date",
                          enabledBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: Color(0xFF0C6E30), width: 2),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 9),
                            child: SizedBox(
                              width: 50,
                              child: Icon(
                                Icons.date_range,
                                size: 26,
                                color: Color(0xFF0C6E30),
                              ),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide:
                                  BorderSide(color: Colors.green, width: 2)),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Color(0xFFFF2600), width: 2)),
                          border: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: Color(0xFF0C6E30), width: 2),
                            borderRadius: BorderRadius.circular(13),
                          )),
                    ),
                  ),
                ),
                SizedBox(
                  height: 16,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 32,
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 69,
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton2(
                            hint: Row(
                              children: const [
                                SizedBox(
                                  width: 7,
                                ),
                                SizedBox(
                                  width: 42,
                                ),
                                Text(
                                  'Intrants',
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 255, 255, 255),
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                            items: items1
                                .map((items1) => DropdownMenuItem<String>(
                                      value: items1,
                                      child: Row(
                                        children: [
                                          SizedBox(
                                            width: 45,
                                            child: Icon(Icons.mediation),
                                          ),
                                          Text(
                                            items1,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ))
                                .toList(),
                            value: selectedValue1,
                            isExpanded: false,
                            onChanged: (value) {
                              setState(() {
                                global.select1 = value as String;
                                selectedValue1 = value;
                              });
                            },
                            icon: const Icon(
                              Icons.arrow_drop_down,
                              size: 22,
                            ),
                            iconSize: 14,
                            iconDisabledColor: Colors.grey,
                            buttonHeight: 59,
                            buttonWidth: 400,
                            buttonPadding:
                                const EdgeInsets.only(left: 14, right: 14),
                            buttonDecoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                    color: Color(0xFF0C6E30), width: 2),
                                color: Color(0xFF0C6E30)),
                            buttonElevation: 2,
                            itemHeight: 40,
                            itemPadding:
                                const EdgeInsets.only(left: 14, right: 14),
                            dropdownMaxHeight: 700,
                            dropdownWidth: 230,
                            dropdownPadding: null,
                            dropdownDecoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                      color: Color.fromARGB(62, 255, 255, 255),
                                      blurRadius: 14)
                                ],
                                borderRadius: BorderRadius.circular(14),
                                color: Color(0xFF0C6E30)),
                            dropdownElevation: 8,
                            scrollbarRadius: const Radius.circular(40),
                            scrollbarThickness: 6,
                            scrollbarAlwaysShow: true,
                            offset: const Offset(0, -8),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 16,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Container(
                    height: 72,
                    child: TextFormField(
                      onChanged: (val) {
                        setState(() {
                          quantite = val;
                        });
                      },
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                      validator: (val) {
                        if (val!.isEmpty) {
                          return 'quantité ne peut pas être vide ';
                        }
                        if (!RegExp(r'^([0-9]+\.?[0-9]{0,3})(.*)$')
                            .hasMatch(val)) {
                          return 'Veuillez entrer quantité valide';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                          labelStyle:
                              TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                          hintStyle: TextStyle(color: Colors.grey),
                          hintText: "Quantité",
                          labelText: "   Quantité",
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 88, 88, 88),
                                width: 1.3),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(
                              left: 12,
                              bottom: 10,
                            ),
                            child: SizedBox(
                              width: 8,
                              child: Image.asset(
                                "assets/test-tube.png",
                                height: 5,
                                width: 5,
                              ),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                  color: Color.fromARGB(255, 88, 88, 88),
                                  width: 1.3)),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Color(0x88FF2600), width: 1.5)),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 88, 88, 88),
                                width: 1.3),
                            borderRadius: BorderRadius.circular(13),
                          )),
                    ),
                  ),
                ),
                SizedBox(
                  height: 16,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Container(
                    height: 72,
                    child: TextFormField(
                      onChanged: (val) {
                        setState(() {
                          prix_intrant = val;
                        });
                      },
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                      validator: (val) {
                        if (val!.isEmpty) {
                          return 'le prix d intrant ne peut pas être vide ';
                        }
                        if (!RegExp(r'^([0-9]+\.?[0-9]{0,3})(.*)$')
                            .hasMatch(val)) {
                          return 'Veuillez entrer un prix valide';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                          labelStyle:
                              TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                          hintStyle: TextStyle(color: Colors.grey),
                          hintText: "prix d'intrant",
                          labelText: "   prix d'intrant",
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 88, 88, 88),
                                width: 1.3),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          prefixIcon: Padding(
                            padding:
                                const EdgeInsets.only(left: 12, bottom: 10),
                            child: SizedBox(
                              width: 8,
                              child: Image.asset(
                                "assets/test-tube.png",
                                height: 5,
                                width: 5,
                              ),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                  color: Color.fromARGB(255, 88, 88, 88),
                                  width: 1.3)),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Color(0x88FF2600), width: 1.5)),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 88, 88, 88),
                                width: 1.3),
                            borderRadius: BorderRadius.circular(13),
                          )),
                    ),
                  ),
                ),
                SizedBox(
                  height: 16,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Container(
                    height: 72,
                    child: TextFormField(
                      onChanged: (val) {
                        setState(() {
                          material = val;
                        });
                      },
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                      validator: (val) {
                        if (val!.isEmpty) {
                          return 'materiel ne peut pas être vide ';
                        }
                        if (!RegExp(r'^[a-z- A-Z]+$').hasMatch(val)) {
                          return 'Veuillez entrer un materiel valide';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                          labelStyle:
                              TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                          hintStyle: TextStyle(color: Colors.grey),
                          hintText: "Matériels",
                          labelText: "   Matériels",
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 88, 88, 88),
                                width: 1.3),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          prefixIcon: Padding(
                            padding:
                                const EdgeInsets.only(left: 12, bottom: 10),
                            child: SizedBox(
                              width: 8,
                              child: Image.asset(
                                "assets/tractor.png",
                                height: 5,
                                width: 5,
                              ),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                  color: Color.fromARGB(255, 88, 88, 88),
                                  width: 1.3)),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Color(0x88FF2600), width: 1.5)),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 88, 88, 88),
                                width: 1.3),
                            borderRadius: BorderRadius.circular(13),
                          )),
                    ),
                  ),
                ),
                SizedBox(
                  height: 16,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Container(
                    height: 72,
                    child: TextFormField(
                      onChanged: (val) {
                        setState(() {
                          heur_tracteur = val;
                        });
                      },
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                      validator: (val) {
                        if (val!.isEmpty) {
                          return 'heur ne peut pas être vide ';
                        }
                        if (!RegExp(r'^-?[0-9]+$').hasMatch(val)) {
                          return 'Veuillez entrer un heur valide';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                          labelStyle:
                              TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                          hintStyle: TextStyle(color: Colors.grey),
                          hintText: "nombre d'heur",
                          labelText: "   nombre d'heur",
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 88, 88, 88),
                                width: 1.3),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          prefixIcon: Padding(
                            padding:
                                const EdgeInsets.only(left: 12, bottom: 10),
                            child: SizedBox(
                              width: 8,
                              child: Image.asset(
                                "assets/tractor.png",
                                height: 5,
                                width: 5,
                              ),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                  color: Color.fromARGB(255, 88, 88, 88),
                                  width: 1.3)),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Color(0x88FF2600), width: 1.5)),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 88, 88, 88),
                                width: 1.3),
                            borderRadius: BorderRadius.circular(13),
                          )),
                    ),
                  ),
                ),
                SizedBox(
                  height: 16,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Container(
                    height: 72,
                    child: TextFormField(
                      onChanged: (val) {
                        setState(() {
                          prix_heur_tracteur = val;
                        });
                      },
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                      validator: (val) {
                        if (val!.isEmpty) {
                          return 'prix dheur ne peut pas être vide ';
                        }
                        if (!RegExp(r'^([0-9]+\.?[0-9]{0,3})(.*)$')
                            .hasMatch(val)) {
                          return 'Veuillez entrer un prix d heur valide';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                          labelStyle:
                              TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                          hintStyle: TextStyle(color: Colors.grey),
                          hintText: "Prix d'heur",
                          labelText: "   Prix d'heur",
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 88, 88, 88),
                                width: 1.3),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          prefixIcon: Padding(
                            padding:
                                const EdgeInsets.only(left: 12, bottom: 10),
                            child: SizedBox(
                              width: 8,
                              child: Image.asset(
                                "assets/tractor.png",
                                height: 5,
                                width: 5,
                              ),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                  color: Color.fromARGB(255, 88, 88, 88),
                                  width: 1.3)),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Color(0x88FF2600), width: 1.5)),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 88, 88, 88),
                                width: 1.3),
                            borderRadius: BorderRadius.circular(13),
                          )),
                    ),
                  ),
                ),
                SizedBox(
                  height: 16,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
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
                        if (val!.isEmpty) {
                          return 'nombre d ouvriés ne peut pas être vide ';
                        }
                        if (!RegExp(r'^-?[0-9]+$').hasMatch(val)) {
                          return 'Veuillez entrer un nombre d ouvriés valide';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                          labelStyle:
                              TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                          hintStyle: TextStyle(color: Colors.grey),
                          hintText: "Nombre Ouvriés",
                          labelText: "   Nombre Ouvriés",
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 88, 88, 88),
                                width: 1.3),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          prefixIcon: Padding(
                            padding:
                                const EdgeInsets.only(left: 12, bottom: 10),
                            child: SizedBox(
                              width: 8,
                              child: Image.asset(
                                "assets/farmer1.png",
                                height: 5,
                                width: 5,
                              ),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                  color: Color.fromARGB(255, 88, 88, 88),
                                  width: 1.3)),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Color(0x88FF2600), width: 1.5)),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 88, 88, 88),
                                width: 1.3),
                            borderRadius: BorderRadius.circular(13),
                          )),
                    ),
                  ),
                ),
                SizedBox(
                  height: 16,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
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
                        if (val!.isEmpty) {
                          return 'nombre dheur ne peut pas être vide ';
                        }
                        if (!RegExp(r'^-?[0-9]+$').hasMatch(val)) {
                          return 'Veuillez entrer un nombre dheur valide';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                          labelStyle:
                              TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                          hintStyle: TextStyle(color: Colors.grey),
                          hintText: "Nombre d'heur",
                          labelText: "   Nombre d'heur",
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 88, 88, 88),
                                width: 1.3),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          prefixIcon: Padding(
                            padding:
                                const EdgeInsets.only(left: 12, bottom: 10),
                            child: SizedBox(
                                width: 8,
                                child: Icon(
                                  Icons.timelapse,
                                  color: Color(0xFF0C6E30),
                                )),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                  color: Color.fromARGB(255, 88, 88, 88),
                                  width: 1.3)),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Color(0x88FF2600), width: 1.5)),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 88, 88, 88),
                                width: 1.3),
                            borderRadius: BorderRadius.circular(13),
                          )),
                    ),
                  ),
                ),
                SizedBox(
                  height: 16,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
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
                        if (val!.isEmpty) {
                          return 'prix dheur ne peut pas être vide ';
                        }
                        if (!RegExp(r'^([0-9]+\.?[0-9]{0,3})(.*)$')
                            .hasMatch(val)) {
                          return 'Veuillez entrer un prix dheur valide';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                          labelStyle:
                              TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                          hintStyle: TextStyle(color: Colors.grey),
                          hintText: "Prix d'heur",
                          labelText: "Prix d'heur",
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 88, 88, 88),
                                width: 1.3),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          prefixIcon: Padding(
                            padding:
                                const EdgeInsets.only(left: 12, bottom: 10),
                            child: SizedBox(
                              width: 8,
                              child: Image.asset(
                                "assets/test-tube.png",
                                height: 5,
                                width: 5,
                              ),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                  color: Color.fromARGB(255, 88, 88, 88),
                                  width: 1.3)),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Color(0x88FF2600), width: 1.5)),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 88, 88, 88),
                                width: 1.3),
                            borderRadius: BorderRadius.circular(13),
                          )),
                    ),
                  ),
                ),
                SizedBox(
                  height: 16,
                ),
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
                              offset: Offset(-5, -5),
                              spreadRadius: 1,
                              blurRadius: 15),
                          BoxShadow(
                              color: Color.fromARGB(106, 12, 110, 48),
                              offset: Offset(5, 5),
                              blurRadius: 15,
                              spreadRadius: 1)
                        ],
                      ),
                      child: CupertinoButton(
                          child: Text(
                            "ajouter",
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                          onPressed: () async {
                            if (foliairekey.currentState!.validate()) {
                              var uuid = Uuid().v4();
                              int result1 = int.parse(heur_Ouvrier) * int.parse(prix_heur_Ouvrier) * int.parse(nbr_Ouvrier);
                              int result2 = int.parse(heur_tracteur) * int.parse(prix_heur_tracteur);
                              int result3 = int.parse(quantite) * int.parse(prix_intrant);
                              int result4 = result1 + result2 + result3;
                              TravailFoliaire travailFoliaire = TravailFoliaire(
                                nom: type,
                                date: date.text,
                                parcelle: widget.nomParcelle,
                                intrant: global.select1,
                                materiel: material,
                                quantite: quantite,
                                nbr_Ouvrier: nbr_Ouvrier,
                                heur_tracteur: heur_tracteur,
                                prix_intrant: prix_intrant,
                                prix_heur_Ouvrier: prix_heur_Ouvrier,
                                prix_heur_tracteur: prix_heur_tracteur,
                                heur_Ouvrier: heur_Ouvrier,
                                total: result4,
                                uid: _firebaseAuth.currentUser!.uid,
                              );
                              _authServiceServAgriculteur.createTravail(
                                  _firebaseAuth.currentUser!.uid,
                                  travailFoliaire);
                              _authServiceServAgriculteur.createTravailFoliaire(
                                  uuid, travailFoliaire);
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => home1()));
                            }
                          })),
                ),
                SizedBox(
                  height: 36,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
