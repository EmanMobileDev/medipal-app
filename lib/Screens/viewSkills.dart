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

class ViewSkills extends StatefulWidget {
  String addreesSkills = '';
  String detSkills = '';
  String image = '';
  String file = '';

  ViewSkills(
      {required this.detSkills,
      required this.addreesSkills,
      required this.image,
      required this.file});

  @override
  State<ViewSkills> createState() => _ViewSkillsState();
}

class _ViewSkillsState extends State<ViewSkills> {
  TextEditingController _addrees = TextEditingController();
  TextEditingController _detalies = TextEditingController();
  XFile? image;
  PlatformFile? file;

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


              IconButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Skills()));
              }, icon:  Icon(
                Icons.arrow_back_ios_outlined,
                color: Color(0xff181461),
                size: 14,
              ),)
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
                          topLeft: Radius.circular(20))),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      textDirection: TextDirection.rtl,
                      children: [
                        SizedBox(
                          height: 12,
                        ),
                        Center(
                          child: Container(
                            width: 60,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100)),
                            child: Divider(
                              color: Color(0xff161D6F).withOpacity(.20),
                              thickness: 4,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 14,
                        ),
                        Text(
                          'عنوان المهمة ',
                          style: GoogleFonts.almarai(
                              fontSize: 14,
                              color: Color(0xff58595B).withOpacity(.50),
                              fontWeight: FontWeight.normal),
                        ),
                        SizedBox(
                          height: 14,
                        ),
                        Directionality(
                          textDirection: TextDirection.rtl,
                          child: Container(
                            width: 316,
                            height: 50,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Color(0xffF5F6F9)),
                            child: TextField(
                              controller: _addrees,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                hintText: widget.addreesSkills,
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
                          height: 26,
                        ),
                        Text(
                          'تفاصيل المهمة  ',
                          style: GoogleFonts.almarai(
                              fontSize: 14,
                              color: Color(0xff58595B).withOpacity(.50),
                              fontWeight: FontWeight.normal),
                        ),
                        SizedBox(
                          height: 14,
                        ),
                        Directionality(
                          textDirection: TextDirection.rtl,
                          child: Container(
                            width: 316,
                            height: 200,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Color(0xffF5F6F9)),
                            child: TextField(
                              controller: _detalies,
                              keyboardType: TextInputType.multiline,
                              maxLines: null,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: widget.detSkills,
                                hintStyle: GoogleFonts.almarai(
                                    fontSize: 14,
                                    fontWeight: FontWeight.normal,
                                    color: Color(0xff181461)),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 31,
                        ),
                        Text(
                          'إرفاق صورة ',
                          style: GoogleFonts.almarai(
                              fontSize: 14,
                              color: Color(0xff58595B).withOpacity(.50),
                              fontWeight: FontWeight.normal),
                        ),
                        SizedBox(
                          height: 14,
                        ),
                      Image.network('${widget.image}' , width: 300,height: 300,)
                      // Padding(
                      //           padding:
                      //               const EdgeInsets.symmetric(horizontal: 20),
                      //           child: ClipRRect(
                      //             borderRadius: BorderRadius.circular(8),
                      //             child: Image.file(
                      //               //to show image, you type like this
                      //               File(widget.image),
                      //               fit: BoxFit.fill,
                      //               width: 300,
                      //               height: 300,
                      //             ),
                      //           ),
                      //         ),


                        ,SizedBox(
                          height: 30,
                        ),
                        // Text(
                        //   'إرفاق ملف  ',
                        //   style: GoogleFonts.almarai(
                        //       fontSize: 14,
                        //       color: Color(0xff58595B).withOpacity(.50),
                        //       fontWeight: FontWeight.normal),
                        // ),
                        // SizedBox(
                        //   height: 14,
                        // ),
                        // Directionality(
                        //   textDirection: TextDirection.rtl,
                        //   child: Padding(
                        //           padding: const EdgeInsets.symmetric(
                        //               horizontal: 20),
                        //           child: ClipRRect(
                        //             borderRadius: BorderRadius.circular(8),
                        //             child: Text(
                        //               //to show image, you type like this.
                        //               '${widget.file}',
                        //             ),
                        //           ),
                        //         )
                        //
                        // ),
                        SizedBox(
                          height: 60,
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
}
