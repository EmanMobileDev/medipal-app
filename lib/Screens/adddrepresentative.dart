import 'package:cmpanyapp/Screens/HomeScreen.dart';
import 'package:cmpanyapp/Screens/representative.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loader_overlay/loader_overlay.dart';

import '../fierbase/firebaseFirestor.dart';

class AddRepersnt extends StatefulWidget {
  const AddRepersnt({Key? key}) : super(key: key);

  @override
  State<AddRepersnt> createState() => _AddRepersntState();
}

class _AddRepersntState extends State<AddRepersnt> {
  TextEditingController _email=TextEditingController();
  TextEditingController _phone=TextEditingController();
  TextEditingController _username=TextEditingController();
  TextEditingController _workPlace=TextEditingController();


  @override
  void initState() {
    // TODO: implement initState

    _email=TextEditingController();
    _username=TextEditingController();
    _workPlace=TextEditingController();
    _phone=TextEditingController();
    super.initState();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    _email.dispose();
    _phone.dispose();
    _username.dispose();
    _workPlace.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return LoaderOverlay(
      child: Scaffold(
       body: SingleChildScrollView(
         child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(

              children: [
                SizedBox(height: 126,),

                Text(' إضافة مندوب' , style: GoogleFonts.almarai(

                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff181461)
                ),),
                SizedBox(height: 56,),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Container(

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius
                          .circular(10),
                      color: Colors.white,

                    ),
                    child: TextField(

                      controller: _username,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.person_2_outlined,
                          color: Color(0xff2A2AC0),
                          size: 20,
                        ),
                        hintText: 'اسم المندوب ',
                        hintStyle:  GoogleFonts.almarai(
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Color(0xff181461)
                        ),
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
                SizedBox(height: 16,),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Container(

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius
                          .circular(10),
                      color: Colors.white,

                    ),
                    child: TextField(
                      controller: _email,

                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          color: Color(0xff2A2AC0),
                          size: 20,
                        ),
                        hintText: '  البريد الإلكتروني  ',
                        hintStyle:  GoogleFonts.almarai(
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Color(0xff181461)
                        ),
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
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Container(

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius
                          .circular(10),
                      color: Colors.white,

                    ),
                    child: TextField(
                      controller: _phone,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.phone_android_sharp,
                          color: Color(0xff2A2AC0),
                          size: 20,
                        ),
                        hintText: ' رقم الهاتف ',
                        hintStyle:  GoogleFonts.almarai(
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Color(0xff181461)
                        ),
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
                SizedBox(height: 16,),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Container(

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius
                          .circular(10),
                      color: Colors.white,

                    ),
                    child: TextField(
                      controller: _workPlace,

                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.work_outline,
                          color: Color(0xff2A2AC0),
                          size: 20,
                        ),
                        hintText: 'منطقة العمل ',
                        hintStyle:  GoogleFonts.almarai(
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Color(0xff181461)
                        ),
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


                SizedBox(height: 46,),
                ElevatedButton(onPressed: ()async{
                  await checkData();

                },
                  child: Text(' إنشاء حساب ',  style: GoogleFonts.almarai(
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                      color: Colors.white
                  )),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff2A2AC0),
                      minimumSize: Size(334, 43),
                      shadowColor: Color(0xff000000).withOpacity(.8) ,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(7),

                      )
                  ),
                ),



              ],
            ),
          ),
       ),
      ),
    );
  }




  Future <void> checkData() async {
    if (_phone.text.isNotEmpty && _email.text.isNotEmpty
        &&_username.text.isNotEmpty && _workPlace.text.isNotEmpty) {
      context.loaderOverlay.show();
      await addRepersntive() ;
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

  Future<void> addRepersntive() async {

    FireStoreController controller = FireStoreController();
    bool status = await controller.addReperntive(name: _username.text, email: _email.text,
        phone: _phone.text, uidUser: FirebaseAuth.instance.currentUser!.uid, workPlace: _workPlace.text);

    if (status) {
      if (status) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.fixed,
          content: Text(
            'تم اضافة المندوب بنجاح',
            textAlign: TextAlign.end,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ));

        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => Representative ()
    ));
        // تم انشاء حساب يرجى تخزين البيانات والنقل على شاشة  الرئيسي
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.fixed,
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

}

