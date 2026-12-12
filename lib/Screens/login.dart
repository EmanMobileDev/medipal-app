import 'package:cmpanyapp/Screens/HomeScreen.dart';
import 'package:cmpanyapp/Screens/sginup.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loader_overlay/loader_overlay.dart';

import '../fierbase/fireAuth.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController _email = TextEditingController();
  TextEditingController _password = TextEditingController();
  bool visiablePassword = true;

  @override
  void initState() {
    // TODO: implement initState

    _email = TextEditingController();
    _password = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _email.dispose();
    _password.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffECF1FA),
      body: LoaderOverlay(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                SizedBox(
                  height: 194.5,
                ),
                Center(child: Image.asset('images/logo.png')),
                SizedBox(
                  height: 79,
                ),
                Text(
                  'تسجيل الدخول',
                  style: GoogleFonts.almarai(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff181461)),
                ),
                SizedBox(
                  height: 56,
                ),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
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
                SizedBox(
                  height: 16,
                ),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                    ),
                    child: TextField(
                      controller: _password,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(

                        prefixIcon: Icon(
                          Icons.lock_outline,
                          color: Color(0xff2A2AC0),
                          size: 20,
                        ),

                        hintText: ' كلمة المرور ',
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
                SizedBox(
                  height: 46,
                ),
                ElevatedButton(
                  onPressed: () {
                    checkData();
                  },
                  child: Text('تسجيل دخول ',
                      style: GoogleFonts.almarai(
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                          color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff2A2AC0),
                      minimumSize: Size(334, 43),
                      shadowColor: Color(0xff000000).withOpacity(.8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(7),
                      )),
                ),

                SizedBox(height: 50,),
                InkWell(
                  onTap: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>SignUp()));
                  },
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      textDirection: TextDirection.rtl,
                      children: [
                        Text(
                          ' لا تمتلك حساب؟',
                          style: GoogleFonts.almarai(
                              fontSize: 14,
                              fontWeight: FontWeight.w300,
                              color: Color(0xff181461)),
                        ),
                        Text(
                          ' انشاء حساب',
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

  Future<void> checkData() async {
    String email = _email.text;
    String password = _password.text;

    if (email.isNotEmpty && password.isNotEmpty) {
      context.loaderOverlay.show();
      await login(email: email, password: password);
      context.loaderOverlay.hide();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.red,
        content: Text(' the SignUp process is fails'),
        behavior: SnackBarBehavior.floating,
      ));
    }
  }

  Future<void> login({required String email, required String password}) async {
    FireAuthController fireAuthController = FireAuthController();
    bool status =
        await fireAuthController.login(email: email, password: password);

    if (status) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => HomeScreen()));
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.green,
        content: Text(' the SignUp process is scussfall'),
        behavior: SnackBarBehavior.floating,
      ));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.red,
        content: Text(' the SignUp process is fails'),
        behavior: SnackBarBehavior.floating,
      ));
    }
  }
}
