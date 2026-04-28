import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';


Labour labourFromJson(String str) => Labour.fromJson(json.decode(str));

String labourToJson(Labour data) => json.encode(data.toJson());

class Labour{
  Labour({
    this.nom,
    this.date,
    this.parcelle,
    this.materiel,
    this.prix_heur_tracteur,
    this.prix_heur_Ouvrier,
    this.heur_tracteur,
    this.nbr_Ouvrier,
    this.heur_Ouvrier,
    this.total, 
    this.uid,
  });

  String? nom;
  String? date;
  String? parcelle;
  String? materiel;
  String? heur_tracteur;
  String? prix_heur_tracteur;
  String? nbr_Ouvrier;
  String? heur_Ouvrier;
  String? prix_heur_Ouvrier;
  int? total;
  String? uid;

  factory Labour.fromJson(Map<String, dynamic> json) => Labour(
        nom: json["nom"],
        date: json["date"],
        parcelle: json["parcelle"],
        materiel: json["materiel"],
        total: json["total"],
        heur_tracteur: json["heur_tracteur"],
        nbr_Ouvrier: json["nbr_Ouvrier"],
        heur_Ouvrier: json["heur_Ouvrier"],
        prix_heur_Ouvrier: json["prix_heur_Ouvrier"],
        prix_heur_tracteur: json["prix_heur_tracteur"],
        uid: json["uid"],
      );
 
  Map<String, dynamic> toJson() => {
        "nom": nom,
        "date": date,
        "parcelle": parcelle,
        "materiel": materiel,
        "heur_tracteur": heur_tracteur,
        "total": total,
        "nbr_Ouvrier": nbr_Ouvrier,
        "heur_Ouvrier": heur_Ouvrier,
        "prix_heur_Ouvrier": prix_heur_Ouvrier,
        "prix_heur_tracteur": prix_heur_tracteur,
        "uid": uid,
      };
   factory Labour.fromDoc(DocumentSnapshot doc) {
     return Labour(
      nom: doc['nom'],
       date: doc['date'],
       parcelle: doc['parcelle'],
       total: doc['total'],
       materiel: doc['materiel'],
       heur_tracteur: doc['heur_tracteur'],
       nbr_Ouvrier: doc['nbr_Ouvrier'],
       heur_Ouvrier: doc['heur_Ouvrier'],
       prix_heur_Ouvrier: doc['prix_heur_Ouvrier'],
       prix_heur_tracteur: doc['prix_heur_tracteur'],
       uid: doc.id,
       );
   }   
}