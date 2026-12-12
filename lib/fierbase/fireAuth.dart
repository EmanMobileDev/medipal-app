import 'package:firebase_auth/firebase_auth.dart';

class FireAuthController {
  FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  Future<bool> signUp({required String email, required String password}) async {
    return await _firebaseAuth
        .createUserWithEmailAndPassword(email: email, password: password)
        .then((value) => value.user != null)
        .catchError((error) => false);
  }


  Future<bool> login({required String email, required String password}) async {
    return await _firebaseAuth
        .signInWithEmailAndPassword(email: email, password: password)
        .then((value) => value.user != null)
        .catchError((error) => false);
  }




  Future<void>logout()async{
   await _firebaseAuth.signOut();
  }

}
