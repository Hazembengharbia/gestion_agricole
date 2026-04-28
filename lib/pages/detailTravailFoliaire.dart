import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:g_agricole/pages/home.dart';
import 'package:g_agricole/utils/global.dart';
import 'package:intl/intl.dart';

TextEditingController quantite = TextEditingController();
TextEditingController prix_heur_tracteur = TextEditingController();
TextEditingController prix_heur_Ouvrier = TextEditingController();
TextEditingController prix_intrant = TextEditingController();
TextEditingController heur_tracteur = TextEditingController();
TextEditingController nbr_Ouvrier = TextEditingController();
TextEditingController date = TextEditingController();
TextEditingController material = TextEditingController();
TextEditingController heur_Ouvrier = TextEditingController();

class detailTravailfolaire extends StatefulWidget {
  detailTravailfolaire({
    super.key,
    required this.uid,
  });
  final String uid;
  @override
  State<detailTravailfolaire> createState() => _detailTravailfolaireState();
}

class _detailTravailfolaireState extends State<detailTravailfolaire> {
  String? selectedValue1;
  bool datecorrect = false;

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
          padding: const EdgeInsets.only(left: 40),
          child: Text(
            "Traitement Foliaire",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
      body: StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection("Travail foliaire")
              .doc(widget.uid)
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              quantite.text = snapshot.data!['quantite'];
              prix_heur_tracteur.text = snapshot.data!['prix_heur_tracteur'];
              prix_heur_Ouvrier.text = snapshot.data!['prix_heur_Ouvrier'];
              prix_intrant.text = snapshot.data!['prix_intrant'];
              heur_tracteur.text = snapshot.data!['heur_tracteur'];
              nbr_Ouvrier.text = snapshot.data!['nbr_Ouvrier'];
              date.text = snapshot.data!['date'];
              material.text = snapshot.data!['materiel'];
              heur_Ouvrier.text = snapshot.data!['heur_Ouvrier'];
              return Container(
                child: Stack(
                  children: [
                    Positioned(
                      top: 230,
                      left: 100,
                      child: Container(
                        child: Image.asset(
                          "assets/tractor.png",
                          height: 170,
                          width: 170,
                        ),
                      ),
                    ),
                    Positioned(
                        child: ClipRRect(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
                        child: Container(
                          height: double.infinity,
                          width: double.infinity,
                          color:
                              Color.fromARGB(255, 57, 88, 32).withOpacity(0.2),
                          child: Column(
                            children: [
                              SizedBox(
                                height: 20,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 30),
                                child: Row(
                                  children: [
                                    Text(
                                      "Tâche :",
                                      style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 10, 91, 39),
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    Text(
                                      snapshot.data!["nom"],
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 23,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 30),
                                child: Row(
                                  children: [
                                    Text(
                                      "Parcelle:",
                                      style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 10, 91, 39),
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    Text(
                                      snapshot.data!["parcelle"],
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 23,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 30),
                                child: Row(
                                  children: [
                                    Text(
                                      "Intrant:",
                                      style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 10, 91, 39),
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 60),
                                child: Row(
                                  children: [
                                    Text(
                                      "Nom intrant:",
                                      style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 10, 91, 39),
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    Text(
                                      snapshot.data!['intrant'],
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 60),
                                child: Row(
                                  children: [
                                    Text(
                                      "Prix d'intrant:",
                                      style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 10, 91, 39),
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    Text(
                                      "${snapshot.data!['prix_intrant']}DT",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 30),
                                child: Row(
                                  children: [
                                    Text(
                                      "Tracteur:",
                                      style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 10, 91, 39),
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 60),
                                child: Row(
                                  children: [
                                    Text(
                                      "Nombre d'heur:",
                                      style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 10, 91, 39),
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    Text(
                                      "${snapshot.data!['heur_tracteur']} h",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 60),
                                child: Row(
                                  children: [
                                    Text(
                                      "Prix d'heur:",
                                      style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 10, 91, 39),
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    Text(
                                      "${snapshot.data!['prix_heur_tracteur']} Dt",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 30),
                                child: Row(
                                  children: [
                                    Text(
                                      "Ouvriés:",
                                      style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 10, 91, 39),
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 60),
                                child: Row(
                                  children: [
                                    Text(
                                      "Nombre d'ouvriés:",
                                      style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 10, 91, 39),
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    Text(
                                      snapshot.data!['nbr_Ouvrier'],
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 60),
                                child: Row(
                                  children: [
                                    Text(
                                      "Nombre d'heur :",
                                      style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 10, 91, 39),
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    Text(
                                      "${snapshot.data!['heur_Ouvrier']} h",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 60),
                                child: Row(
                                  children: [
                                    Text(
                                      "Prix d'heur:",
                                      style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 10, 91, 39),
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    Text(
                                      "${snapshot.data!['prix_heur_Ouvrier']} DT",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 40,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 170),
                                child: Row(
                                  children: [
                                    Text(
                                      "Total:",
                                      style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 10, 91, 39),
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    Text(
                                      "${snapshot.data!['total']} DT",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 23,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 40,
                              ),
                              Row(
                                children: [
                                  SizedBox(
                                    width: 40,
                                  ),
                                  Container(
                                    height: 50,
                                    width: 140,
                                    decoration: BoxDecoration(
                                        color: Color(0xFF0C6E30),
                                        borderRadius:
                                            BorderRadius.circular(13)),
                                    child: CupertinoButton(
                                      child: Text(
                                        "Modifier",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      onPressed: () async {
                                        showDialog(
                                            context: context,
                                            builder: (context) {
                                              return Scaffold(
                                                body: Container(
                                                  child: ListView(
                                                    children: [
                                                      Form(
                                                        child: Column(
                                                            children: [
                                                              SizedBox(
                                                                height: 10,
                                                              ),
                                                              SizedBox(
                                                                height: 16,
                                                              ),
                                                              Padding(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                        horizontal:
                                                                            29),
                                                                child:
                                                                    Container(
                                                                  height: 64,
                                                                  child:
                                                                      TextFormField(
                                                                    controller:
                                                                        date,
                                                                    style:
                                                                        TextStyle(
                                                                      color: Color(
                                                                          0xFF0C6E30),
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                    onTap:
                                                                        () async {
                                                                      DateTime? pickedDate = await showDatePicker(
                                                                          context:
                                                                              context,
                                                                          initialDate: DateTime
                                                                              .now(),
                                                                          firstDate: DateTime(
                                                                              2000),
                                                                          lastDate:
                                                                              DateTime(2101));
                                                                      if (pickedDate !=
                                                                          null) {
                                                                        String
                                                                            formtteDate =
                                                                            DateFormat("dd-MM-yyyy").format(pickedDate);
                                                                        setState(
                                                                            () {
                                                                          date.text =
                                                                              formtteDate.toString();
                                                                        });
                                                                      } else {
                                                                        print(
                                                                            "Not selected");
                                                                      }
                                                                    },
                                                                    validator:
                                                                        (val) {
                                                                      if (val!
                                                                          .isEmpty) {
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
                                                                          borderSide: BorderSide(
                                                                              color: Color(0xFF0C6E30),
                                                                              width: 2),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        ),
                                                                        prefixIcon: Padding(
                                                                          padding:
                                                                              const EdgeInsets.only(left: 9),
                                                                          child:
                                                                              SizedBox(
                                                                            width:
                                                                                50,
                                                                            child:
                                                                                Icon(
                                                                              Icons.date_range,
                                                                              size: 26,
                                                                              color: Color(0xFF0C6E30),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Colors.green, width: 2)),
                                                                        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Color(0xFFFF2600), width: 2)),
                                                                        border: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color(0xFF0C6E30),
                                                                              width: 2),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        )),
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                height: 16,
                                                              ),
                                                              Padding(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                  horizontal:
                                                                      32,
                                                                ),
                                                                child: Column(
                                                                  children: [
                                                                    Container(
                                                                      height:
                                                                          69,
                                                                      child:
                                                                          DropdownButtonHideUnderline(
                                                                        child:
                                                                            DropdownButton2(
                                                                          hint:
                                                                              Row(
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
                                                                          value:
                                                                              selectedValue1,
                                                                          isExpanded:
                                                                              false,
                                                                          onChanged:
                                                                              (value) {
                                                                            setState(() {
                                                                              global.select1 = value as String;
                                                                              selectedValue1 = value;
                                                                            });
                                                                          },
                                                                          icon:
                                                                              const Icon(
                                                                            Icons.arrow_drop_down,
                                                                            size:
                                                                                22,
                                                                          ),
                                                                          iconSize:
                                                                              14,
                                                                          iconDisabledColor:
                                                                              Colors.grey,
                                                                          buttonHeight:
                                                                              59,
                                                                          buttonWidth:
                                                                              400,
                                                                          buttonPadding: const EdgeInsets.only(
                                                                              left: 14,
                                                                              right: 14),
                                                                          buttonDecoration: BoxDecoration(
                                                                              borderRadius: BorderRadius.circular(10),
                                                                              border: Border.all(color: Color(0xFF0C6E30), width: 2),
                                                                              color: Color(0xFF0C6E30)),
                                                                          buttonElevation:
                                                                              2,
                                                                          itemHeight:
                                                                              40,
                                                                          itemPadding: const EdgeInsets.only(
                                                                              left: 14,
                                                                              right: 14),
                                                                          dropdownMaxHeight:
                                                                              700,
                                                                          dropdownWidth:
                                                                              230,
                                                                          dropdownPadding:
                                                                              null,
                                                                          dropdownDecoration: BoxDecoration(
                                                                              boxShadow: [
                                                                                BoxShadow(color: Color.fromARGB(62, 255, 255, 255), blurRadius: 14)
                                                                              ],
                                                                              borderRadius: BorderRadius.circular(14),
                                                                              color: Color(0xFF0C6E30)),
                                                                          dropdownElevation:
                                                                              8,
                                                                          scrollbarRadius:
                                                                              const Radius.circular(40),
                                                                          scrollbarThickness:
                                                                              6,
                                                                          scrollbarAlwaysShow:
                                                                              true,
                                                                          offset: const Offset(
                                                                              0,
                                                                              -8),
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
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                        horizontal:
                                                                            32),
                                                                child:
                                                                    Container(
                                                                  height: 72,
                                                                  child:
                                                                      TextFormField(
                                                                    controller:
                                                                        quantite,
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                    validator:
                                                                        (val) {
                                                                      if (val!
                                                                          .isEmpty) {
                                                                        return 'quantité ne peut pas être vide ';
                                                                      }
                                                                      if (!RegExp(
                                                                              r'^([0-9]+\.?[0-9]{0,3})(.*)$')
                                                                          .hasMatch(
                                                                              val)) {
                                                                        return 'Veuillez entrer quantité valide';
                                                                      }
                                                                      return null;
                                                                    },
                                                                    decoration: InputDecoration(
                                                                        labelStyle: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                                                                        hintStyle: TextStyle(color: Colors.grey),
                                                                        hintText: "Quantité",
                                                                        labelText: "   Quantité",
                                                                        enabledBorder: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color.fromARGB(255, 88, 88, 88),
                                                                              width: 1.3),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        ),
                                                                        prefixIcon: Padding(
                                                                          padding: const EdgeInsets.only(
                                                                              left: 12,
                                                                              bottom: 10),
                                                                          child:
                                                                              SizedBox(
                                                                            width:
                                                                                8,
                                                                            child:
                                                                                Image.asset(
                                                                              "assets/test-tube.png",
                                                                              height: 5,
                                                                              width: 5,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Color.fromARGB(255, 88, 88, 88), width: 1.3)),
                                                                        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Color(0x88FF2600), width: 1.5)),
                                                                        border: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color.fromARGB(255, 88, 88, 88),
                                                                              width: 1.3),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        )),
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                height: 16,
                                                              ),
                                                              Padding(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                        horizontal:
                                                                            32),
                                                                child:
                                                                    Container(
                                                                  height: 72,
                                                                  child:
                                                                      TextFormField(
                                                                    controller:
                                                                        prix_intrant,
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                    validator:
                                                                        (val) {
                                                                      if (val!
                                                                          .isEmpty) {
                                                                        return 'le prix d intrant ne peut pas être vide ';
                                                                      }
                                                                      if (!RegExp(
                                                                              r'^([0-9]+\.?[0-9]{0,3})(.*)$')
                                                                          .hasMatch(
                                                                              val)) {
                                                                        return 'Veuillez entrer un prix valide';
                                                                      }
                                                                      return null;
                                                                    },
                                                                    decoration: InputDecoration(
                                                                        labelStyle: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                                                                        hintStyle: TextStyle(color: Colors.grey),
                                                                        hintText: "prix d'intrant",
                                                                        labelText: "   prix d'intrant",
                                                                        enabledBorder: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color.fromARGB(255, 88, 88, 88),
                                                                              width: 1.3),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        ),
                                                                        prefixIcon: Padding(
                                                                          padding: const EdgeInsets.only(
                                                                              left: 12,
                                                                              bottom: 10),
                                                                          child:
                                                                              SizedBox(
                                                                            width:
                                                                                8,
                                                                            child:
                                                                                Image.asset(
                                                                              "assets/test-tube.png",
                                                                              height: 5,
                                                                              width: 5,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Color.fromARGB(255, 88, 88, 88), width: 1.3)),
                                                                        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Color(0x88FF2600), width: 1.5)),
                                                                        border: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color.fromARGB(255, 88, 88, 88),
                                                                              width: 1.3),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        )),
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                height: 16,
                                                              ),
                                                              Padding(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                        horizontal:
                                                                            32),
                                                                child:
                                                                    Container(
                                                                  height: 72,
                                                                  child:
                                                                      TextFormField(
                                                                    controller:
                                                                        material,
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                    validator:
                                                                        (val) {
                                                                      if (val!
                                                                          .isEmpty) {
                                                                        return 'materiel ne peut pas être vide ';
                                                                      }
                                                                      if (!RegExp(
                                                                              r'^[a-z- A-Z]+$')
                                                                          .hasMatch(
                                                                              val)) {
                                                                        return 'Veuillez entrer un materiel valide';
                                                                      }
                                                                      return null;
                                                                    },
                                                                    decoration: InputDecoration(
                                                                        labelStyle: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                                                                        hintStyle: TextStyle(color: Colors.grey),
                                                                        hintText: "Matériels",
                                                                        labelText: "   Matériels",
                                                                        enabledBorder: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color.fromARGB(255, 88, 88, 88),
                                                                              width: 1.3),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        ),
                                                                        prefixIcon: Padding(
                                                                          padding: const EdgeInsets.only(
                                                                              left: 12,
                                                                              bottom: 10),
                                                                          child:
                                                                              SizedBox(
                                                                            width:
                                                                                8,
                                                                            child:
                                                                                Image.asset(
                                                                              "assets/tractor.png",
                                                                              height: 5,
                                                                              width: 5,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Color.fromARGB(255, 88, 88, 88), width: 1.3)),
                                                                        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Color(0x88FF2600), width: 1.5)),
                                                                        border: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color.fromARGB(255, 88, 88, 88),
                                                                              width: 1.3),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        )),
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                height: 16,
                                                              ),
                                                              Padding(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                        horizontal:
                                                                            32),
                                                                child:
                                                                    Container(
                                                                  height: 72,
                                                                  child:
                                                                      TextFormField(
                                                                    controller:
                                                                        heur_tracteur,
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                    validator:
                                                                        (val) {
                                                                      if (val!
                                                                          .isEmpty) {
                                                                        return 'heur ne peut pas être vide ';
                                                                      }
                                                                      if (!RegExp(
                                                                              r'^-?[0-9]+$')
                                                                          .hasMatch(
                                                                              val)) {
                                                                        return 'Veuillez entrer un heur valide';
                                                                      }
                                                                      return null;
                                                                    },
                                                                    decoration: InputDecoration(
                                                                        labelStyle: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                                                                        hintStyle: TextStyle(color: Colors.grey),
                                                                        hintText: "nombre d'heur",
                                                                        labelText: "   nombre d'heur",
                                                                        enabledBorder: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color.fromARGB(255, 88, 88, 88),
                                                                              width: 1.3),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        ),
                                                                        prefixIcon: Padding(
                                                                          padding: const EdgeInsets.only(
                                                                              left: 12,
                                                                              bottom: 10),
                                                                          child:
                                                                              SizedBox(
                                                                            width:
                                                                                8,
                                                                            child:
                                                                                Image.asset(
                                                                              "assets/tractor.png",
                                                                              height: 5,
                                                                              width: 5,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Color.fromARGB(255, 88, 88, 88), width: 1.3)),
                                                                        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Color(0x88FF2600), width: 1.5)),
                                                                        border: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color.fromARGB(255, 88, 88, 88),
                                                                              width: 1.3),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        )),
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                height: 16,
                                                              ),
                                                              Padding(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                        horizontal:
                                                                            32),
                                                                child:
                                                                    Container(
                                                                  height: 72,
                                                                  child:
                                                                      TextFormField(
                                                                    controller:
                                                                        prix_heur_tracteur,
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                    validator:
                                                                        (val) {
                                                                      if (val!
                                                                          .isEmpty) {
                                                                        return 'prix dheur ne peut pas être vide ';
                                                                      }
                                                                      if (!RegExp(
                                                                              r'^([0-9]+\.?[0-9]{0,3})(.*)$')
                                                                          .hasMatch(
                                                                              val)) {
                                                                        return 'Veuillez entrer un prix d heur valide';
                                                                      }
                                                                      return null;
                                                                    },
                                                                    decoration: InputDecoration(
                                                                        labelStyle: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                                                                        hintStyle: TextStyle(color: Colors.grey),
                                                                        hintText: "Prix d'heur",
                                                                        labelText: "   Prix d'heur",
                                                                        enabledBorder: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color.fromARGB(255, 88, 88, 88),
                                                                              width: 1.3),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        ),
                                                                        prefixIcon: Padding(
                                                                          padding: const EdgeInsets.only(
                                                                              left: 12,
                                                                              bottom: 10),
                                                                          child:
                                                                              SizedBox(
                                                                            width:
                                                                                8,
                                                                            child:
                                                                                Image.asset(
                                                                              "assets/tractor.png",
                                                                              height: 5,
                                                                              width: 5,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Color.fromARGB(255, 88, 88, 88), width: 1.3)),
                                                                        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Color(0x88FF2600), width: 1.5)),
                                                                        border: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color.fromARGB(255, 88, 88, 88),
                                                                              width: 1.3),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        )),
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                height: 16,
                                                              ),
                                                              Padding(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                        horizontal:
                                                                            32),
                                                                child:
                                                                    Container(
                                                                  height: 72,
                                                                  child:
                                                                      TextFormField(
                                                                    controller:
                                                                        nbr_Ouvrier,
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                    validator:
                                                                        (val) {
                                                                      if (val!
                                                                          .isEmpty) {
                                                                        return 'nombre d ouvriés ne peut pas être vide ';
                                                                      }
                                                                      if (!RegExp(
                                                                              r'^-?[0-9]+$')
                                                                          .hasMatch(
                                                                              val)) {
                                                                        return 'Veuillez entrer un nombre d ouvriés valide';
                                                                      }
                                                                      return null;
                                                                    },
                                                                    decoration: InputDecoration(
                                                                        labelStyle: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                                                                        hintStyle: TextStyle(color: Colors.grey),
                                                                        hintText: "Nombre Ouvriés",
                                                                        labelText: "   Nombre Ouvriés",
                                                                        enabledBorder: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color.fromARGB(255, 88, 88, 88),
                                                                              width: 1.3),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        ),
                                                                        prefixIcon: Padding(
                                                                          padding: const EdgeInsets.only(
                                                                              left: 12,
                                                                              bottom: 10),
                                                                          child:
                                                                              SizedBox(
                                                                            width:
                                                                                8,
                                                                            child:
                                                                                Image.asset(
                                                                              "assets/farmer1.png",
                                                                              height: 5,
                                                                              width: 5,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Color.fromARGB(255, 88, 88, 88), width: 1.3)),
                                                                        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Color(0x88FF2600), width: 1.5)),
                                                                        border: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color.fromARGB(255, 88, 88, 88),
                                                                              width: 1.3),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        )),
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                height: 16,
                                                              ),
                                                              Padding(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                        horizontal:
                                                                            32),
                                                                child:
                                                                    Container(
                                                                  height: 72,
                                                                  child:
                                                                      TextFormField(
                                                                    controller:
                                                                        heur_Ouvrier,
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                    validator:
                                                                        (val) {
                                                                      if (val!
                                                                          .isEmpty) {
                                                                        return 'nombre dheur ne peut pas être vide ';
                                                                      }
                                                                      if (!RegExp(
                                                                              r'^-?[0-9]+$')
                                                                          .hasMatch(
                                                                              val)) {
                                                                        return 'Veuillez entrer un nombre dheur valide';
                                                                      }
                                                                      return null;
                                                                    },
                                                                    decoration: InputDecoration(
                                                                        labelStyle: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                                                                        hintStyle: TextStyle(color: Colors.grey),
                                                                        hintText: "Nombre d'heur",
                                                                        labelText: "   Nombre d'heur",
                                                                        enabledBorder: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color.fromARGB(255, 88, 88, 88),
                                                                              width: 1.3),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        ),
                                                                        prefixIcon: Padding(
                                                                          padding: const EdgeInsets.only(
                                                                              left: 12,
                                                                              bottom: 10),
                                                                          child: SizedBox(
                                                                              width: 8,
                                                                              child: Icon(
                                                                                Icons.timelapse,
                                                                                color: Color(0xFF0C6E30),
                                                                              )),
                                                                        ),
                                                                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Color.fromARGB(255, 88, 88, 88), width: 1.3)),
                                                                        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Color(0x88FF2600), width: 1.5)),
                                                                        border: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color.fromARGB(255, 88, 88, 88),
                                                                              width: 1.3),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        )),
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                height: 16,
                                                              ),
                                                              Padding(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                        horizontal:
                                                                            32),
                                                                child:
                                                                    Container(
                                                                  height: 72,
                                                                  child:
                                                                      TextFormField(
                                                                    controller:
                                                                        prix_heur_Ouvrier,
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                    validator:
                                                                        (val) {
                                                                      if (val!
                                                                          .isEmpty) {
                                                                        return 'prix dheur ne peut pas être vide ';
                                                                      }
                                                                      if (!RegExp(
                                                                              r'^([0-9]+\.?[0-9]{0,3})(.*)$')
                                                                          .hasMatch(
                                                                              val)) {
                                                                        return 'Veuillez entrer un prix dheur valide';
                                                                      }
                                                                      return null;
                                                                    },
                                                                    decoration: InputDecoration(
                                                                        labelStyle: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                                                                        hintStyle: TextStyle(color: Colors.grey),
                                                                        hintText: "Prix d'heur",
                                                                        labelText: "Prix d'heur",
                                                                        enabledBorder: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color.fromARGB(255, 88, 88, 88),
                                                                              width: 1.3),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        ),
                                                                        prefixIcon: Padding(
                                                                          padding: const EdgeInsets.only(
                                                                              left: 12,
                                                                              bottom: 10),
                                                                          child:
                                                                              SizedBox(
                                                                            width:
                                                                                8,
                                                                            child:
                                                                                Image.asset(
                                                                              "assets/test-tube.png",
                                                                              height: 5,
                                                                              width: 5,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Color.fromARGB(255, 88, 88, 88), width: 1.3)),
                                                                        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Color(0x88FF2600), width: 1.5)),
                                                                        border: OutlineInputBorder(
                                                                          borderSide: BorderSide(
                                                                              color: Color.fromARGB(255, 88, 88, 88),
                                                                              width: 1.3),
                                                                          borderRadius:
                                                                              BorderRadius.circular(13),
                                                                        )),
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                height: 16,
                                                              ),
                                                              Row(
                                                                children: [
                                                                  SizedBox(
                                                                    width: 30,
                                                                  ),
                                                                  Container(
                                                                    height: 50,
                                                                    width: 140,
                                                                    decoration: BoxDecoration(
                                                                        color: Color(
                                                                            0xFF0C6E30),
                                                                        borderRadius:
                                                                            BorderRadius.circular(13)),
                                                                    child:
                                                                        CupertinoButton(
                                                                      child:
                                                                          Text(
                                                                        "Modifier",
                                                                        style: TextStyle(
                                                                            color:
                                                                                Colors.white),
                                                                      ),
                                                                      onPressed:
                                                                          () async {
                                                                        int result1 = int.parse(heur_Ouvrier.text) *
                                                                            int.parse(prix_heur_Ouvrier.text) *
                                                                            int.parse(nbr_Ouvrier.text);
                                                                        int result2 =
                                                                            int.parse(heur_tracteur.text) *
                                                                                int.parse(prix_heur_tracteur.text);
                                                                        int result3 =
                                                                            int.parse(quantite.text) *
                                                                                int.parse(prix_intrant.text);
                                                                        int result4 = result1 +
                                                                            result2 +
                                                                            result3;
                                                                        snapshot
                                                                            .data!
                                                                            .reference
                                                                            .update({
                                                                          "total":
                                                                              result4,
                                                                          "quantite":
                                                                              quantite.text,
                                                                          "prix_heur_tracteur":
                                                                              prix_heur_tracteur.text,
                                                                          "prix_heur_Ouvrier":
                                                                              prix_heur_Ouvrier.text,
                                                                          "prix_intrant":
                                                                              prix_intrant.text,
                                                                          "heur_tracteur":
                                                                              heur_tracteur.text,
                                                                          "nbr_Ouvrier":
                                                                              nbr_Ouvrier.text,
                                                                          "intrant":
                                                                              global.select1,
                                                                          "date":
                                                                              date.text,
                                                                          "materiel":
                                                                              material.text,
                                                                          "heur_Ouvrier":
                                                                              heur_Ouvrier.text,
                                                                        }).whenComplete(() =>
                                                                                Navigator.pop(context));
                                                                      },
                                                                    ),
                                                                  ),
                                                                  SizedBox(
                                                                    width: 30,
                                                                  ),
                                                                  Container(
                                                                    height: 50,
                                                                    width: 140,
                                                                    decoration: BoxDecoration(
                                                                        color: Color.fromARGB(
                                                                            255,
                                                                            193,
                                                                            193,
                                                                            193),
                                                                        borderRadius:
                                                                            BorderRadius.circular(13)),
                                                                    child:
                                                                        CupertinoButton(
                                                                      child: Text(
                                                                          "Cancel"),
                                                                      onPressed:
                                                                          () async {
                                                                        Navigator.pop(
                                                                            context);
                                                                      },
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              SizedBox(
                                                                height: 36,
                                                              ),
                                                            ]),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            });
                                      },
                                    ),
                                  ),
                                  SizedBox(
                                    width: 30,
                                  ),
                                  Container(
                                    height: 50,
                                    width: 140,
                                    decoration: BoxDecoration(
                                        color: const Color.fromARGB(
                                            255, 145, 37, 29),
                                        borderRadius:
                                            BorderRadius.circular(13)),
                                    child: CupertinoButton(
                                      child: Text(
                                        "Supprimer",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      onPressed: () async {
                                        showDialog(
                                            context: context,
                                            builder: (context) {
                                              return Scaffold(
                                                backgroundColor: Color.fromARGB(
                                                    255, 237, 229, 229),
                                                body: Container(
                                                  child: Column(children: [
                                                    SizedBox(
                                                      height: 240,
                                                    ),
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 30),
                                                      child: Container(
                                                        height: 200,
                                                        width: 300,
                                                        decoration:
                                                            BoxDecoration(
                                                                color: Color
                                                                    .fromARGB(
                                                                        255,
                                                                        237,
                                                                        229,
                                                                        229),
                                                                boxShadow: [
                                                              BoxShadow(
                                                                color: Color
                                                                    .fromARGB(
                                                                        69,
                                                                        0,
                                                                        0,
                                                                        0),
                                                                blurRadius: 30,
                                                              )
                                                            ]),
                                                        child: Column(
                                                          children: [
                                                            SizedBox(
                                                              height: 30,
                                                            ),
                                                            Text(
                                                              "  Voulez-vous supprimer\n     ce Travail",
                                                              style: TextStyle(
                                                                  fontSize: 22,
                                                                  color: Colors
                                                                      .black,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500),
                                                            ),
                                                            SizedBox(
                                                                height: 20),
                                                            Row(
                                                              children: [
                                                                SizedBox(
                                                                  width: 40,
                                                                ),
                                                                Container(
                                                                  height: 50,
                                                                  width: 100,
                                                                  decoration: BoxDecoration(
                                                                      color: Colors
                                                                          .red,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              13)),
                                                                  child:
                                                                      CupertinoButton(
                                                                    child: Text(
                                                                      "Delet",
                                                                      style: TextStyle(
                                                                          color:
                                                                              Colors.white),
                                                                    ),
                                                                    onPressed:
                                                                        () async {
                                                                      snapshot
                                                                          .data!
                                                                          .reference
                                                                          .delete()
                                                                          .whenComplete(() => Navigator.push(
                                                                              context,
                                                                              MaterialPageRoute(builder: (context) => home1())));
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
                                                                      color: Color.fromARGB(
                                                                          255,
                                                                          193,
                                                                          193,
                                                                          193),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              13)),
                                                                  child:
                                                                      CupertinoButton(
                                                                    child: Text(
                                                                      "Cancel",
                                                                      style: TextStyle(
                                                                          color:
                                                                              Colors.white),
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
                                                        ),
                                                      ),
                                                    ),
                                                  ]),
                                                ),
                                              );
                                            });
                                      },
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ))
                  ],
                ),
              );
            } else {
              return Container();
            }
          }),
    );
  }
}
