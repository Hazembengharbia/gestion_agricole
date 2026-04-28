


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:g_agricole/models/parcelle.dart';
import 'package:g_agricole/models/travail_Manuelle.dart';
import 'package:g_agricole/models/travail_foliaire.dart';
import 'package:g_agricole/models/travail_irrigation.dart';
import 'package:g_agricole/models/travail_labour.dart';
import 'package:g_agricole/models/travail_recolte.dart';
import 'package:g_agricole/utils/global.dart';

import '../models/Agriculteur.dart';



class ServAgriculteur{
 final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
 final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
 final FirebaseStorage _storage = FirebaseStorage.instance;

  Agriculteur _userFirebaseUser(User? firebaseUser) {
    return Agriculteur(uid: firebaseUser!.uid);
  }
  Parcelle _userFirebaseParcelle(User? firebaseUser){
    return Parcelle();
  }
   Labour _userFirebaseLabour(User? firebaseUser){
    return Labour();
  }
  Irrigation _userFirebaseIrrigation(User? firebaseUser){
    return Irrigation();
  }
   TravailFoliaire _userFirebaseTravailFoliaire(User? firebaseUser){
    return TravailFoliaire(uid: firebaseUser!.uid);
  }
  TailleManuelle _userFirebaseTailleManuelle(User? firebaseUser){
    return TailleManuelle(uid: firebaseUser!.uid);
  }
  Recolte _userFirebaseRecolte(User? firebaseUser){
    return Recolte(uid: firebaseUser!.uid);
  }
  Stream<Recolte>? get recolte {
    return _firebaseAuth.authStateChanges().map(_userFirebaseRecolte);
  }
  Stream<Labour>? get labour {
    return _firebaseAuth.authStateChanges().map(_userFirebaseLabour);
  }
  Stream<Irrigation>? get irrigation {
    return _firebaseAuth.authStateChanges().map(_userFirebaseIrrigation);
  }
   Stream<TravailFoliaire>? get travailFoliaire {
    return _firebaseAuth.authStateChanges().map(_userFirebaseTravailFoliaire);
  }
  Stream<TailleManuelle>? get tailleManuelle {
    return _firebaseAuth.authStateChanges().map(_userFirebaseTailleManuelle);
  }
   Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();
   Stream<Parcelle>? get parcelle {
    return _firebaseAuth.authStateChanges().map(_userFirebaseParcelle);
  }
  Future registerUser(String email, String password) async {
    try {
      UserCredential endUserCredentials = await _firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);
      User firebaseUser = endUserCredentials.user!;
      //createUserDocument();
      return _userFirebaseUser(firebaseUser);
    } catch (e) {
      print("Account creation failed, reason: " + e.toString());
      return null;
    }
  }
  Future loginUser(String login, String password) async {
    try {
      UserCredential endUserCredentials = await _firebaseAuth
          .signInWithEmailAndPassword(email: login, password: password);
      User firebaseUser = endUserCredentials.user!;
      return _userFirebaseUser(firebaseUser);
    } catch (e) {
      print("Account login failed, reason: " + e.toString());
      return null;
    }
  }
  
 Future<String> uploadImage(file) async {
    Reference reference =_storage.ref().child('Parcelle/${DateTime.now()}.png');
    UploadTask uploadTask = reference.putFile(file);
    TaskSnapshot taskSnapshot = await uploadTask;
    return await taskSnapshot.ref.getDownloadURL();
  }

  Future createAgriculteurDocument(String uid, Agriculteur muser) async {
    try {
      await _firebaseFirestore
      .collection('Agriculteur').
      doc(uid).set(muser.toJson());
    } catch (e) {
      print(e);
    }
  }

  Future<void> deleteUserAccount(String email, String password) async {
    User? user = await _firebaseAuth.currentUser;
    AuthCredential credential =
        EmailAuthProvider.credential(email: email, password: password);
    await user
        ?.reauthenticateWithCredential(credential)
        .then((value) => value.user?.delete());
  }
Future deleteAgriculteur(String uid,) async {
    try {
      _firebaseFirestore
          .collection('Agriculteur')
          .doc(uid)
          .delete();
    } catch (e) {
      print(e);
    }
  }
  Future createParcelle(String uid, Parcelle muser) async {
    try {
      await _firebaseFirestore
          .collection('Parcelle')
        .add(muser.toJson());
    } catch (e) {
      print(e);
    }
  }

  Future createTravail(String uid, TravailFoliaire muser) async {
    try {
      await _firebaseFirestore
          .collection('Tache')
          .doc()
         .set(muser.toJson());
    } catch (e) {
      print(e);
    }
  }
  Future createTravailFoliaire(String uid, TravailFoliaire muser) async {
    try {
      await _firebaseFirestore
          .collection('Travail foliaire')
        .add(muser.toJson());
    } catch (e) {
      print(e);
    }
  }
 Future createLabour(String uid, Labour muser) async {
    try {
      await _firebaseFirestore
          .collection('Tache')
        .add(muser.toJson());
    } catch (e) {
      print(e);
    }
  }
  Future createtravailLabour(String uid, Labour muser) async {
    try {
      await _firebaseFirestore
          .collection('Labour')
        .add(muser.toJson());
    } catch (e) {
      print(e);
    }
  }
  Future createIrrigation(String uid, Irrigation muser) async {
    try {
      await _firebaseFirestore
          .collection('Tache')
        .add(muser.toJson());
    } catch (e) {
      print(e);
    }
  }
  Future createtravailIrrigation(String uid, Irrigation muser) async {
    try {
      await _firebaseFirestore
          .collection('Irrigation')
        .add(muser.toJson());
    } catch (e) {
      print(e);
    }
  }
  Future createRecolte(String uid, Recolte muser) async {
    try {
      await _firebaseFirestore
          .collection('Tache')
        .add(muser.toJson());
    } catch (e) {
      print(e);
    }
  }
  
  Future createTravailRecolte(String uid, Recolte muser) async {
    try {
      await _firebaseFirestore
          .collection('Recolte')
        .add(muser.toJson());
    } catch (e) {
      print(e);
    }
  }
  Future createTailleManuelle(String uid, TailleManuelle muser) async {
    try {
      await _firebaseFirestore
          .collection('Tache')
        .add(muser.toJson());
    } catch (e) {
      print(e);
    }
  }
   Future createManuelle(String uid, TailleManuelle muser) async {
    try {
      await _firebaseFirestore
          .collection('Taille Manuelle')
        .add(muser.toJson());
    } catch (e) {
      print(e);
    }
  }
   Future<QuerySnapshot> fetchVotreParcelle(String  uidPatient, ) async {

    print('to str: ${_firebaseFirestore.
     collection('Parcelle')
     .where("uid", isEqualTo: global.uid,)
     .get()
     .toString()}');
    return  _firebaseFirestore.
    collection('Parcelle')
    .where("uid", isEqualTo: global.uid)
    .get();
  }
  
    }

  