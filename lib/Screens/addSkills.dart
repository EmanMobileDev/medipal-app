import 'dart:io';

import 'package:cmpanyapp/Screens/skillls.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loader_overlay/loader_overlay.dart';

import '../fierbase/fireStorage.dart';
import '../fierbase/firebaseFirestor.dart';

class AddSkills extends StatefulWidget {
  const AddSkills({Key? key}) : super(key: key);

  @override
  State<AddSkills> createState() => _AddSkillsState();
}

class _AddSkillsState extends State<AddSkills> {

  TextEditingController _addrees = TextEditingController();
  TextEditingController _detalies = TextEditingController();
  XFile? image;
  XFile? _file;
  PlatformFile ?file ;


  @override
  void initState() {
    // TODO: implement initState
    _addrees = TextEditingController();
    _detalies = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _addrees.dispose();
    _detalies.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoaderOverlay(
      child: Scaffold(
        backgroundColor: Color(0xffECF1FA),
        body: ListView(
          shrinkWrap: false,
          children: [
            SizedBox(
              height: 70,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                textDirection: TextDirection.rtl,
                children: [
                  Text(
                    'إضافة مهمة ',
                    style: GoogleFonts.almarai(
                        fontSize: 20,
                        color: Color(0xff181461),
                        fontWeight: FontWeight.normal),
                  ),
                  Spacer(),
                  Icon(
                    Icons.arrow_back_ios_outlined,
                    color: Color(0xff181461),
                    size: 14,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Stack(
              children: [
                Positioned(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                              topRight: Radius.circular(20),
                              topLeft: Radius.circular(20))
                      ),

                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          textDirection: TextDirection.rtl,
                          children: [
                            SizedBox(height: 12,),
                            Center(
                              child: Container(
                                width: 60,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100)
                                ),
                                child: Divider(
                                  color: Color(0xff161D6F).withOpacity(.20),
                                  thickness: 4,),
                              ),
                            ),

                            SizedBox(height: 14,),
                            Text(
                              'عنوان المهمة ',
                              style: GoogleFonts.almarai(
                                  fontSize: 14,
                                  color: Color(0xff58595B).withOpacity(.50),
                                  fontWeight: FontWeight.normal),
                            ),
                            SizedBox(height: 14,),
                            Directionality(
                              textDirection: TextDirection.rtl,
                              child: Container(
                                width: 316,
                                height: 50,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Color(0xffF5F6F9)
                                ),
                                child: TextField(
                                  controller: _addrees,
                                  keyboardType: TextInputType.emailAddress,
                                  decoration: InputDecoration(
                                    hintText: '  عنوان',
                                    hintStyle: GoogleFonts.almarai(
                                        fontSize: 14,
                                        fontWeight: FontWeight.normal,
                                        color: Color(0xff181461)),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 26,),
                            Text(
                              'تفاصيل المهمة  ',
                              style: GoogleFonts.almarai(
                                  fontSize: 14,
                                  color: Color(0xff58595B).withOpacity(.50),
                                  fontWeight: FontWeight.normal),
                            ),
                            SizedBox(height: 14,),
                            Directionality(
                              textDirection: TextDirection.rtl,
                              child: Container(
                                width: 316,
                                height: 200,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Color(0xffF5F6F9)
                                ),
                                child: TextField(
                                  controller: _detalies,
                                  keyboardType: TextInputType.multiline,
                                  maxLines: null,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    hintText: ' تفاصيل  ',
                                    hintStyle: GoogleFonts.almarai(
                                        fontSize: 14,
                                        fontWeight: FontWeight.normal,
                                        color: Color(0xff181461)),

                                  ),
                                ),
                              ),
                            ),

                            SizedBox(height: 31,),
                            Text(
                              'إرفاق صورة ',
                              style: GoogleFonts.almarai(
                                  fontSize: 14,
                                  color: Color(0xff58595B).withOpacity(.50),
                                  fontWeight: FontWeight.normal),
                            ),
                            SizedBox(height: 14,),

                            InkWell(
                              onTap: () {
                                selectImage();
                              },
                              child: image != null
                                  ? Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.file(
                                    //to show image, you type like this.
                                    File(image!.path),
                                    fit: BoxFit.fill,
                                    width: MediaQuery
                                        .of(context)
                                        .size
                                        .width,
                                    height: 300,
                                  ),
                                ),
                              )
                                  : Directionality(
                                textDirection: TextDirection.rtl,
                                child: Container(
                                  width: 316,
                                  height: 80,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: Color(0xffF5F6F9)
                                  ),
                                  child: Image.asset('images/image.png'),
                                ),
                              ),
                            ),
                            SizedBox(height: 30,),
                            Text(
                              'إرفاق ملف  ',
                              style: GoogleFonts.almarai(
                                  fontSize: 14,
                                  color: Color(0xff58595B).withOpacity(.50),
                                  fontWeight: FontWeight.normal),
                            ),
                            SizedBox(height: 14,),
                            InkWell(
                              onTap: () {
                                selectFile();
                              },
                              child: Directionality(
                                textDirection: TextDirection.rtl,
                                child:file != null ? Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Text(
                                      //to show image, you type like this.
                                     '${ File(file!.name)}',

                                    ),
                                  ),
                                ) :
                                Container(
                                  width: 316,
                                  height: 80,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: Color(0xffF5F6F9)
                                  ),
                                  child: Image.asset('images/image.png'),
                                ),
                              ),
                            ),
                            SizedBox(height: 60,),
                            ElevatedButton(
                              onPressed: () async{
                             await  checkData();
                              },
                              child: Text(' إضافة مهمة  ',
                                  style: GoogleFonts.almarai(
                                      fontSize: 14,
                                      fontWeight: FontWeight.normal,
                                      color: Colors.white)),
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xff2A2AC0),
                                  minimumSize: Size(334, 43),
                                  shadowColor: Color(0xff000000).withOpacity(
                                      .8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(7),
                                  )),
                            ),


                          ],
                        ),
                      ),

                    ))
              ],
            ),

          ],
        ),
      ),
    );
  }

  Future <void> checkData() async {
    if (_addrees.text.isNotEmpty && _detalies.text.isNotEmpty) {
      context.loaderOverlay.show();
      await addProduct();
      context.loaderOverlay.hide();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.fixed,
        content: Text(
          'يرحى التأكد من البيانات',
          textAlign: TextAlign.end,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ));
    }
  }

  Future<void> addProduct() async {
    String url = image != null ? await uploadImage() : '';
    String urlFile = file != null ? await uploadfile() : '';
    FireStoreController controller = FireStoreController();
    bool status = await controller.addSkills(
        uidUser: FirebaseAuth.instance.currentUser!.uid,
        addreesSkills: _addrees.text,
        detSkills: _detalies.text,
        DateTime: DateTime.now().toString().substring(0,10),
        image: url,
        file: urlFile);

    if (status) {
      if (status) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          content: Text(
            'تم اضافة المهمة  بنجاح',
            textAlign: TextAlign.end,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ));

        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => Skills()
        ));
        // تم انشاء حساب يرجى تخزين البيانات والنقل على شاشة  الرئيسي
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          content: Text(
            'فشلت العملية',
            textAlign: TextAlign.end,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ));
        // قم بإظهار رسالة خطأ
      }
    }
  }

  void selectImage() async {
    final ImagePicker picker = ImagePicker();
    image = await picker.pickImage(source: ImageSource.gallery);
    setState(() {});
  }

  Future<String> uploadImage() async {
    // رفع الصورة على الفايرستورج وتجلب downloadUrl
    FireStorageController fireStorageController = FireStorageController();
    return await fireStorageController.uploadImage(
        imageName: image!.name, file: File(image!.path));
  }
  //
  Future<void> selectFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();
   setState(() {
     if (result != null) {
       file = result.files.first ;
       file == null ? false : File(file!.path!);


     }
   });
  }


    Future<String> uploadfile() async {
      FireStorageController fireStorageController = FireStorageController();
      return await fireStorageController.uploadFile(
          FileName: file!.name,  file: File(file!.path!));

    }
  }



