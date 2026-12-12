import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

class FireStoreController {
  FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  Future<bool> addUser(
      {required String userName, required String email}) async {
    return await _firebaseFirestore
        .collection('Users')
        .add({"email": email, "userName": userName})
        .then((value) => value.id.isNotEmpty)
        .catchError((error) => false);
  }

  Future<bool> addReperntive({
    required String name,
    required String email,
    required String phone,
    required String uidUser,
    required String workPlace,
  }) async {
    return await _firebaseFirestore
        .collection('Reparative')
        .add({
          "name": name,
          "email": email,
          "phone": phone,
          "workPlace": workPlace,
          "uidUser": uidUser,
        })
        .then((value) => value.id.isNotEmpty)
        .catchError((error) => false);
  }

  Stream<QuerySnapshot> getReparative() async* {
    debugPrint('User Uid ${FirebaseAuth.instance.currentUser!.uid}');
    // يرجى الرجوع هنا
    yield* _firebaseFirestore
        .collection("Reparative")
        .where('uidUser', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        .snapshots();
  }

  Future<bool> addProduct({
    required String name,
    required String uidUser,
  }) async {
    return await _firebaseFirestore
        .collection('Product')
        .add({
          "name": name,
          "uidUser": uidUser,
        })
        .then((value) => value.id.isNotEmpty)
        .catchError((error) => false);
  }

  Future<bool> updateProduct({
    required String name,
    required String uidProduct,
  }) async {
    return await _firebaseFirestore
        .collection('Product')
        .doc(uidProduct)
        .update({
      "name": name,
      "uidProduct": uidProduct
        })
        .then((value) => true)
        .catchError((error) => false);
  }
  Stream<QuerySnapshot> getProduct() async* {
    // يرجى الرجوع هنا
    yield* _firebaseFirestore
        .collection("Product")
        .where('uidUser', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        .snapshots();
  }

  Future<bool> addSkills({
    required String uidUser,
    required String addreesSkills,
    required String detSkills,
    required String image,
    required String file,
    required String DateTime,
  }) async {
    return await _firebaseFirestore
        .collection('Skills')
        .add({
          "addreesSkills": addreesSkills,
          "detSkills": detSkills,
          "image": image,
          "file": file,
          "uidUser": uidUser,
          "DateTime": DateTime,
        })
        .then((value) => value.id.isNotEmpty)
        .catchError((error) => false);
  }

  Stream<QuerySnapshot> getSkills() async* {
    debugPrint('User Uid ${FirebaseAuth.instance.currentUser!.uid}');
    // يرجى الرجوع هنا
    yield* _firebaseFirestore
        .collection("Skills")
        .where('uidUser', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        .snapshots();
  }

  Future<bool> delete({required String uidDoc}) async {
    return await _firebaseFirestore
        .collection("Notes")
        .doc(uidDoc)
        .delete()
        .then((value) => true)
        .catchError((error) => false);
  }
}
