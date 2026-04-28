import 'dart:convert';


import 'package:cloud_firestore/cloud_firestore.dart';


Agriculteur agriculteurFromJson(String str) => Agriculteur.fromJson(json.decode(str));

String agriculteurToJson(Agriculteur data) => json.encode(data.toJson());

class Agriculteur{
  Agriculteur({
    this.nom,
    this.prenom,
    this.email,
    this.ville,
    this.uid,
  });

  String? nom;
  String? prenom;
  String? email;
  String? ville;
  String? uid;

  factory Agriculteur.fromJson(Map<String, dynamic> json) => Agriculteur(
        nom: json["nom"],
        prenom: json["prenom"],
        email: json["email"],
        ville: json["ville"],
        uid: json["uid"],
      );
 
  Map<String, dynamic> toJson() => {
        "nom": nom,
        "prenom": prenom,
        "email": email,
        "ville": ville,
        "uid": uid,
      };
   factory Agriculteur.fromDoc(DocumentSnapshot doc) {
     return Agriculteur(
       prenom: doc['prenom'],
       nom: doc['nom'],
       email: doc['email'],
       ville: doc['ville'],
       
       uid: doc.id,
       );
   }   
}