import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';


Parcelle parcelleFromJson(String str) => Parcelle.fromJson(json.decode(str));

String parcelleToJson(Parcelle data) => json.encode(data.toJson());

class Parcelle{
  Parcelle({
    this.nomParcelle,
    this.surface,
    this.culture,
    this.imageUrl,
    this.uid,
  });

  String? nomParcelle;
  num? surface;
  String? culture;
  String? imageUrl;
  String? uid;

  factory Parcelle.fromJson(Map<String, dynamic> json) => Parcelle(
        nomParcelle: json["nomParcelle"],
        surface: json["surface"],
        culture: json["culture"],
        imageUrl: json["imageUrl"],
        uid: json["uid"],
      );
        
 
  Map<String, dynamic> toJson() => {
        "nomParcelle": nomParcelle,
        "surface": surface,
        "culture": culture,
        "imageUrl": imageUrl,
        "uid": uid,
      };
   factory Parcelle.fromDoc(DocumentSnapshot doc) {
     return Parcelle(
       surface: doc['surface'],
       nomParcelle: doc['nomParcelle'],
       culture: doc['culture'],
       imageUrl: doc['imageUrl'],
       uid: doc.id,
       );
   }   
}