import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';


Recolte recolteFromJson(String str) => Recolte.fromJson(json.decode(str));

String recolteToJson(Recolte data) => json.encode(data.toJson());

class Recolte{
  Recolte({
    this.nom,
    this.date,
    this.parcelle,
    this.prix_ouvries,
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
  String? prix_ouvries;
  int? total;
  String? uid;

  factory Recolte.fromJson(Map<String, dynamic> json) => Recolte(
        nom: json["nom"],
        date: json["date"],
        parcelle: json["parcelle"],
        prix_ouvries: json["prix_ouvries"],
        nbr_Ouvrier: json["nbr_Ouvrier"],
        heur_Ouvrier: json["heur_Ouvrier"],
        total: json["total"],
        uid: json["uid"],
      );
 
  Map<String, dynamic> toJson() => {
        "nom": nom,
        "date": date,
        "parcelle": parcelle,
        "prix_ouvries": prix_ouvries,
        "nbr_Ouvrier": nbr_Ouvrier,
        "heur_Ouvrier": heur_Ouvrier,
        "total": total,
        "uid": uid,
      };
   factory Recolte.fromDoc(DocumentSnapshot doc) {
     return Recolte(
      nom: doc['nom'],
       date: doc['date'],
       total: doc['total'],
       parcelle: doc['parcelle'],
       prix_ouvries: doc['prix_ouvries'],
       nbr_Ouvrier: doc['nbr_Ouvrier'],
       heur_Ouvrier: doc['heur_Ouvrier'],
       uid: doc.id,
       );
   }   
}