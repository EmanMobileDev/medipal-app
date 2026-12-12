import 'package:cmpanyapp/Screens/HomeScreen.dart';
import 'package:cmpanyapp/Screens/login.dart';
import 'package:cmpanyapp/fierbase/firebaseFirestor.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loader_overlay/loader_overlay.dart';
import '../fierbase/fireAuth.dart';

class SignUp extends StatefulWidget {
  const SignUp({Key? key}) : super(key: key);

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {

  TextEditingController _email=TextEditingController();
  TextEditingController _password=TextEditingController();
  TextEditingController _username=TextEditingController();


  @override
  void initState() {
    // TODO: implement initState

    _email=TextEditingController();
    _password=TextEditingController();
    _username=TextEditingController();
    super.initState();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    _email.dispose();
    _password.dispose();
    _username.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoaderOverlay(
      child: Scaffold(
        backgroundColor: Color(0xffECF1FA),

        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(

              children: [
                SizedBox(height: 194.5,),
                Center(child: Image.asset('images/logo.png')),
                SizedBox(height: 79,),
                Text('تسجيل الدخول' , style: GoogleFonts.almarai(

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
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          color: Color(0xff2A2AC0),
                          size: 20,
                        ),
                        hintText: 'البريد الإلكتروني ',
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
                      controller: _password,

                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.lock_outline,
                          color: Color(0xff2A2AC0),
                          size: 20,
                        ),
                        hintText: ' كلمة المرور ',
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
                      controller: _username,
                      keyboardType: TextInputType.name,
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.person_2_outlined,
                          color: Color(0xff2A2AC0),
                          size: 20,
                        ),
                        hintText: '  اسم المسوؤل ',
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
                await  getData();
                 // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>HomeScreen()));


                },
                  child: Text(' انشا ء حساب  ',  style: GoogleFonts.almarai(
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
                SizedBox(height: 40,),
                InkWell(
                  onTap: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()));
                  },
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      textDirection: TextDirection.rtl,
                      children: [
                        Text(
                          ' هل تمتلك حساب؟',
                          style: GoogleFonts.almarai(
                              fontSize: 14,
                              fontWeight: FontWeight.w300,
                              color: Color(0xff181461)),
                        ),
                        Text(
                          ' تسجيل الدخول',
                          style: GoogleFonts.almarai(
                              fontSize: 14,
                              fontWeight: FontWeight.w300,
                              color: Color(0xff181461)),
                        ),
                      ],
                    ),
                  ),
                ),


              ],
            ),
          ),
        ),

      ),
    );
  }

  Future<void> getData() async {
    String email = _email.text;
    String password = _password.text;
    String userName = _username.text;

    if (email.isNotEmpty && password.isNotEmpty && userName.isNotEmpty) {
      context.loaderOverlay.show();
      await signUp(email: email, password: password);
      context.loaderOverlay.hide();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text(
                ' فشلت عملية تسجيل الدخول '),
            behavior: SnackBarBehavior.floating,
          )

      );
    }
  }

  Future<void> signUp(
      {required String email, required String password }) async {
    FireAuthController fireAuthController = FireAuthController();
    bool status =
    await fireAuthController.signUp(email: email, password: password);

    if (status) {
      await addUser();
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => HomeScreen()));
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.green,
            content: Text(
                ' the SignUp process is scussfall'),
            behavior: SnackBarBehavior.floating,
          )

      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text(
                ' the SignUp process is fails'),
            behavior: SnackBarBehavior.floating,
          )

      );
    }
  }


  Future<void> addUser() async {
    FireStoreController fireStoreController = FireStoreController();
    bool status = await fireStoreController.addUser(
        userName: _username.text, email: _email.text);

    if (status) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.fixed,
        content: Text(
          ' تم انشاء الحساب بنجاح',
          textAlign: TextAlign.end,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.fixed,
        content: Text(
          'فشلت عملية إنشاء الحساب',
          textAlign: TextAlign.end,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ));
      // قم بإظهار رسالة خطأ
    }
  }
}
