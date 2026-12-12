import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../fierbase/firebaseFirestor.dart';
import 'adddrepresentative.dart';

class Representative extends StatefulWidget {

  const Representative({Key? key}) : super(key: key);

  @override
  State<Representative> createState() => _RepresentativeState();
}

class _RepresentativeState extends State<Representative> {

  String phoneNumber ='';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Icon(Icons.menu, color: Color(0xff181461)),
                SizedBox(
                  height: 14,
                ),
                Text(
                  ' المناديب',
                  style: GoogleFonts.almarai(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff181461)),
                ),
              ],
            ),
          ),
        ],
        // leading: Icon(Icons.person_pin,color:Color(0xff181461), size: 26,),
        leading: Image.asset(
          'images/user.png',
          height: 26,
          width: 26,
        ),
        toolbarHeight: 126,
      ),
      body: ListView(
        shrinkWrap: false,
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: StreamBuilder<QuerySnapshot>(
                stream: FireStoreController().getReparative(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    if (snapshot.data!.docs.isNotEmpty) {
                      List<DocumentSnapshot> representative =
                          snapshot.data!.docs;
                      return ListView.separated(
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context, int index) {
                          return Container(
                            child: Row(
                              textDirection: TextDirection.rtl,
                              children: [
                                Container(
                                    width: 69,
                                    height: 69,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.red,
                                      image: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: AssetImage('images/img.png')),
                                    )),
                                SizedBox(
                                  width: 13,
                                ),
                                Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    textDirection: TextDirection.rtl,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        representative[index].get('name'),
                                        style: GoogleFonts.almarai(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xff1C1C1C)),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Text(
                                        representative[index].get('email'),
                                        style: GoogleFonts.almarai(
                                            fontSize: 12,
                                            fontWeight: FontWeight.normal,
                                            color: Color(0xff181461)),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Text(
                                        representative[index].get('workPlace'),
                                        style: GoogleFonts.almarai(
                                            fontSize: 12,
                                            fontWeight: FontWeight.normal,
                                            color: Color(0xff181461)),
                                      ),
                                    ],
                                  ),
                                ),
                                Spacer(),
                                InkWell(
                                  onTap: () async {
                                    phoneNumber=representative[index].get('phone');
                                    print(phoneNumber);
                                    await callNumber( phoneNumber: phoneNumber);
                                  },
                                  child: Icon(
                                    Icons.phone,
                                    size: 20,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(
                                  width: 13,
                                ),
                                Icon(
                                  Icons.more_vert,
                                  size: 20,
                                  color: Colors.black,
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
                        itemCount: representative.length,
                      );
                    } else {
                      return Card();
                    }
                  } else {
                    return Card();
                  }
                }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xff2A2AC0),
        onPressed: () {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => AddRepersnt()));
        },
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startDocked,
    );
  }
  Future<void>  callNumber({required String phoneNumber}) async {
    String url = "tel://$phoneNumber";
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not call $phoneNumber';
    }
  }

}
