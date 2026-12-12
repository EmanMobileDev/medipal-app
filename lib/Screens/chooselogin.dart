import 'package:cmpanyapp/Screens/login.dart';
import 'package:cmpanyapp/Screens/sginup.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ChooseLoginScreen extends StatefulWidget {
  const ChooseLoginScreen({Key? key}) : super(key: key);

  @override
  State<ChooseLoginScreen> createState() => _ChooseLoginScreenState();
}

class _ChooseLoginScreenState extends State<ChooseLoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffECF1FA),

      body: Column(

        children: [
          SizedBox(height: 194.5,),
          Center(child: Image.asset('images/logo.png')),
          SizedBox(height: 79,),
          Text('أهلا بك ' , style: GoogleFonts.almarai(

            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xff181461)
          ),),
          SizedBox(height: 15,),
          Text('تسجيل الدخول للاستمرار ',
            style: GoogleFonts.almarai(

                fontSize: 14,
                fontWeight: FontWeight.normal,
                color: Color(0xff1C1C1C)
            ),),
          SizedBox(height: 46,),
          ElevatedButton(onPressed: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()));


          },
              child: Text('تسجيل دخول ',  style: GoogleFonts.almarai(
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
          SizedBox(height: 20,),
          Text('  أو ',
            style: GoogleFonts.almarai(
                fontSize: 14,
                fontWeight: FontWeight.normal,
                color: Color(0xff1C1C1C)
            ),),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: (){

            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>SignUp()));

          },
            child: Text('إنشاء حساب',  style: GoogleFonts.almarai(
                fontSize: 14,
                fontWeight: FontWeight.normal,
                color: Colors.white
            )),
            style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xff3A559F),
                minimumSize: Size(334, 43),
                shadowColor: Color(0xff000000).withOpacity(.8) ,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),

                )
            ),
          )

        ],
      ),


    );
  }
}
