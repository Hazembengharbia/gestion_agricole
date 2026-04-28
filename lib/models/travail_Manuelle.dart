// ignore_for_file: non_constant_identifier_names

import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';


TailleManuelle tailleManuelleFromJson(String str) => TailleManuelle.fromJson(json.decode(str));

String tailleManuelleToJson(TailleManuelle data) => json.encode(data.toJson());

class TailleManuelle{
  TailleManuelle({
    this.nom,
    this.date,
    this.parcelle,
    this.prix_heur_Ouvrier,
    this.nbr_Ouvrier,
    this.heur_Ouvrier,
    this.total, 
    this.uid,
  });

  String? nom;
  String? date;
  String? parcelle;
  String? nbr_Ouvrier;
  String? heur_Ouvrier;
  String? prix_heur_Ouvrier;
  int? total;
  String? uid;

  factory TailleManuelle.fromJson(Map<String, dynamic> json) => TailleManuelle(
        nom: json["nom"],
        date: json["date"],
        parcelle: json["parcelle"],
        prix_heur_Ouvrier: json["prix_heur_Ouvrier"],
        nbr_Ouvrier: json["nbr_Ouvrier"],
        heur_Ouvrier: json["heur_Ouvrier"],
        total: json["total"],
        uid: json["uid"],
      );
 
  Map<String, dynamic> toJson() => {
        "nom": nom,
        "date": date,
        "parcelle": parcelle,
        "prix_heur_Ouvrier": prix_heur_Ouvrier,
        "nbr_Ouvrier": nbr_Ouvrier,
        "total": total,
        "heur_Ouvrier": heur_Ouvrier,
        "uid": uid,
      };
   factory TailleManuelle.fromDoc(DocumentSnapshot doc) {
     return TailleManuelle(
      nom: doc['nom'],
       date: doc['date'],
       total: doc['total'],
       parcelle: doc['parcelle'],
       prix_heur_Ouvrier: doc['prix_heur_Ouvrier'],
       nbr_Ouvrier: doc['nbr_Ouvrier'],
       heur_Ouvrier: doc['heur_Ouvrier'],
       uid: doc.id,
       );
   }   
}