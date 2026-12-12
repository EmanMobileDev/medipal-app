import 'package:cmpanyapp/Screens/prodcuts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loader_overlay/loader_overlay.dart';

import '../fierbase/firebaseFirestor.dart';

class EditProduct extends StatefulWidget {
  String nameProduct = '';
  String uidProd = '';

  EditProduct({ required this.nameProduct , required this.uidProd ,});

  @override
  State<EditProduct> createState() => _EditProductState();
}

class _EditProductState extends State<EditProduct> {
  TextEditingController _name = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return LoaderOverlay(
      child: Scaffold(
        backgroundColor: Color(0xffECF1FA),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: 194.5,
                ),
                Center(child: Image.asset('images/logo.png')),
                SizedBox(
                  height: 38,
                ),
                Text(
                  'تعديل المنتج  ',
                  style: GoogleFonts.almarai(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff181461)),
                ),
                SizedBox(
                  height: 54,
                ),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                    ),
                    child: TextField(
                      controller: _name,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.batch_prediction_rounded,
                          color: Color(0xff2A2AC0),
                          size: 20,
                        ),
                        hintText: widget.nameProduct,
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
                  height: 54,
                ),
                ElevatedButton(
                  onPressed: () async {
                    await updateProduct(uidProd: widget.uidProd);
                    print(widget.uidProd);
                  },
                  child: Text(' تعديل ',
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
              ],
            ),
          ),
        ),
      ),
    );
  }



  Future<void> updateProduct({required String uidProd}) async {
    FireStoreController controller = FireStoreController();
    bool status = await controller.updateProduct(
        name: _name.text ,uidProduct: widget.uidProd );
    print(widget.uidProd);
      if (status) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.fixed,
          content: Text(
            'تم تعديل المنتج بنجاح',
            textAlign: TextAlign.end,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ));

        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => Products()));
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

