import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';


TravailFoliaire travailFoliaireFromJson(String str) => TravailFoliaire.fromJson(json.decode(str));

String travailFoliaireToJson(TravailFoliaire data) => json.encode(data.toJson());

class TravailFoliaire{
  TravailFoliaire({
    this.nom,
    this.date,
    this.parcelle,
    this.intrant,
    this.materiel,
    this.quantite,
    this.prix_heur_tracteur,
    this.prix_heur_Ouvrier,
    this.prix_intrant,
    this.heur_tracteur,
    this.nbr_Ouvrier,
    this.heur_Ouvrier,
    this.total, 
    this.uid,
  });

  String? nom;
  String? date;
  String? parcelle;
  String? intrant;
  String? materiel;
  String? quantite;
  String? heur_tracteur;
  String? prix_heur_tracteur;
  String? nbr_Ouvrier;
  String? heur_Ouvrier;
  String? prix_heur_Ouvrier;
  String? prix_intrant;
  int? total;
  String? uid;

  factory TravailFoliaire.fromJson(Map<String, dynamic> json) => TravailFoliaire(
        nom: json["nom"],
        date: json["date"],
        parcelle: json["parcelle"],
        intrant: json["intrant"],
        materiel: json["materiel"],
        quantite: json["quantite"],
        prix_intrant: json["prix_intrant"],
        heur_tracteur: json["heur_tracteur"],
        nbr_Ouvrier: json["nbr_Ouvrier"],
        heur_Ouvrier: json["heur_Ouvrier"],
        prix_heur_Ouvrier: json["prix_heur_Ouvrier"],
        prix_heur_tracteur: json["prix_heur_tracteur"],
        total: json["total"],
        uid: json["uid"],
      );
 
  Map<String, dynamic> toJson() => {
        "nom": nom,
        "date": date,
        "intrant": intrant,
        "parcelle": parcelle,
        "materiel": materiel,
        "quantite": quantite,
        "prix_intrant": prix_intrant,
        "heur_tracteur": heur_tracteur,
        "nbr_Ouvrier": nbr_Ouvrier,
        "heur_Ouvrier": heur_Ouvrier,
        "total": total,
        "prix_heur_Ouvrier": prix_heur_Ouvrier,
        "prix_heur_tracteur": prix_heur_tracteur,
        "uid": uid,
      };
   factory TravailFoliaire.fromDoc(DocumentSnapshot doc) {
     return TravailFoliaire(
      nom: doc['nom'],
       date: doc['date'],
       parcelle: doc['parcelle'],
       intrant: doc['intrant'],
       materiel: doc['materiel'],
       quantite: doc['quantite'],
       prix_intrant: doc['prix_intrant'],
       heur_tracteur: doc['heur_tracteur'],
       nbr_Ouvrier: doc['nbr_Ouvrier'],
       heur_Ouvrier: doc['heur_Ouvrier'],
       total: doc['total'],
       prix_heur_Ouvrier: doc['prix_heur_Ouvrier'],
       prix_heur_tracteur: doc['prix_heur_tracteur'],
       uid: doc.id,
       );
   }   
}