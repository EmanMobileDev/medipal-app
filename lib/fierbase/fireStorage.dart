
import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';

class FireStorageController{
  final FirebaseStorage _firebaseStorage = FirebaseStorage.instance;

  Future<String> uploadImage(
      {required String imageName, required File file}) async {
    var storage = await _firebaseStorage.ref('images/$imageName');
    await storage.putFile(file);
    String url = await storage.getDownloadURL();
    return url;
  }

  Future<String> uploadFile(
      {required String FileName, required File file}) async {
    var storage = await _firebaseStorage.ref('files/$FileName');
    await storage.putFile(file);
    String urlFile = await storage.getDownloadURL();
    return urlFile;
  }


}