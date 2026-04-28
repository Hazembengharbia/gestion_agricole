import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';


Irrigation irrigationFromJson(String str) => Irrigation.fromJson(json.decode(str));

String irrigationToJson(Irrigation data) => json.encode(data.toJson());

class Irrigation{
  Irrigation({
    this.nom,
    this.date,
    this.parcelle,
    this.nmb_litre,
    this.prix_litre,
    this.prix_heur_ouvrier,
    this.nbr_Ouvrier,
    this.heur_Ouvrier,
    this.total, 
    this.uid,
  });

  String? nom;
  String? date;
  String? parcelle;
  String? nmb_litre;
  int? total;
 
  String? prix_heur_ouvrier;
  String? nbr_Ouvrier;
  String? heur_Ouvrier;
  String? prix_litre;
  String? uid;

  factory Irrigation.fromJson(Map<String, dynamic> json) => Irrigation(
        nom: json["nom"],
        date: json["date"],
        parcelle: json["parcelle"],
        nmb_litre: json["nmb_litre"],
        prix_litre: json["prix_litre"],
        prix_heur_ouvrier: json["prix_heur_ouvrier"],
        nbr_Ouvrier: json["nbr_Ouvrier"],
        total: json["total"],
        heur_Ouvrier: json["heur_Ouvrier"],
        uid: json["uid"],
      );
 
  Map<String, dynamic> toJson() => {
        "nom": nom,
        "date": date,
        "nmb_litre": nmb_litre,
        "parcelle": parcelle,
        "total": total,
        "prix_litre": prix_litre,
        "prix_heur_ouvrier": prix_heur_ouvrier,
        "nbr_Ouvrier": nbr_Ouvrier,
        "heur_Ouvrier": heur_Ouvrier,
        "uid": uid,
      };
   factory Irrigation.fromDoc(DocumentSnapshot doc) {
     return Irrigation(
      nom: doc['nom'],
       date: doc['date'],
       total: doc['total'],
       parcelle: doc['parcelle'],
       nmb_litre: doc['nmb_litre'],
       prix_litre: doc['prix_litre'],
       prix_heur_ouvrier: doc['prix_heur_ouvrier'],
       nbr_Ouvrier: doc['nbr_Ouvrier'],
       heur_Ouvrier: doc['heur_Ouvrier'],
       uid: doc.id,
       );
   }   
}