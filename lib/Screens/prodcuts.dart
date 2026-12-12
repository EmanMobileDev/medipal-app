import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../fierbase/firebaseFirestor.dart';
import 'HomeScreen.dart';
import 'addProdcut.dart';
import 'editProdcut.dart';

class Products extends StatefulWidget {
  const Products({Key? key}) : super(key: key);

  @override
  State<Products> createState() => _ProductsState();
}

class _ProductsState extends State<Products> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffECF1FA),
      appBar: AppBar(
        toolbarHeight: 100,
        backgroundColor: Color(0xffECF1FA),
        elevation: 0,
        leading: Icon(
          Icons.person_pin_circle_outlined,
          color: Colors.black,
          size: 24,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                InkWell(
                  onTap: (){
                    Navigator.push(
                        context, MaterialPageRoute(builder: (context) => HomeScreen()));
                  },
                    child: Icon(Icons.arrow_forward_ios, color: Color(0xff181461) ,size: 15,)),
                SizedBox(
                  height: 14,
                ),
                Text(
                  ' المنتجات',
                  style: GoogleFonts.almarai(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff181461)),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 30),
        child: ListView(
          shrinkWrap: false,
          children: [
            Directionality(
              textDirection: TextDirection.rtl,
              child: Text(
                ' المنتجات',
                style: GoogleFonts.almarai(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff2A2AC0)),
              ),
            ),
            Row(
              textDirection: TextDirection.rtl,
              children: [
                Expanded(
                  child: Divider(
                    thickness: 2,
                    color: Color(0xff2A2AC0),
                  ),
                ),
                Expanded(
                  child: Divider(

                  ),
                ),
                Expanded(
                  child: Divider(

                  ),
                ),
              ],
            ),
            SizedBox(
              height: 16,
            ),
            StreamBuilder<QuerySnapshot>(
                stream: FireStoreController().getProduct(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    if (snapshot.data!.docs.isNotEmpty) {
                      List<DocumentSnapshot> product = snapshot.data!.docs;
                      return ListView.separated(
                        shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            return Container(
                              height: 40,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                textDirection: TextDirection.rtl,
                                children: [
                                  Icon(
                                    Icons.info_outline,
                                    color: Color(0xff2A2AC0),
                                    size: 12,
                                  ),
                                  SizedBox(
                                    width: 13,
                                  ),
                                  Text(
                                    product[index].get('name'),
                                    style: GoogleFonts.almarai(
                                        fontSize: 14,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Spacer(),
                                  InkWell(
                                    onTap: () {
                                      editProduct(
                                        nameProduct:  product[index].get('name'),
                                        uidPro:  product[index].id,
                                      );

                                    },
                                    child: Row(
                                      textDirection: TextDirection.rtl,
                                      children: [
                                        Text(
                                          'تعديل',
                                          style: GoogleFonts.almarai(
                                              fontSize: 14,
                                              color: Color(0xff2A2AC0),
                                              fontWeight: FontWeight.bold),
                                        ),
                                        SizedBox(
                                          width: 10,
                                        ),
                                        Icon(
                                          Icons.edit,
                                          color: Color(0xff2A2AC0),
                                          size: 12,
                                        ),
                                      ],
                                    ),
                                  ),

                                ],
                              ),
                            );
                          },
                          separatorBuilder: (BuildContext context, int index) {
                            return Divider(
                              color: Color(0xff1C1C1C).withOpacity(0.20),
                            );
                          },
                          itemCount: product.length);
                    } else {
                      return Card();
                    }
                  } else {
                    return Card();
                  }
                }),

            SizedBox(
              height: 80,
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => AddProduct()));
              },
              child: Text('إضافة منتج جديد',
                  style: GoogleFonts.almarai(
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                      color: Colors.white)),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff2A2AC0),
                  minimumSize: Size(280, 43),
                  shadowColor: Color(0xff000000).withOpacity(.8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(7),
                  )),
            ),
          ],
        ),
      ),

    );
  }

  Future<void> editProduct({required String nameProduct ,required String uidPro }) async{

    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => EditProduct(nameProduct: nameProduct,uidProd: uidPro,
            )));
  }
}
