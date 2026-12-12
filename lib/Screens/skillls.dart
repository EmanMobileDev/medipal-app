import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cmpanyapp/Screens/addSkills.dart';
import 'package:cmpanyapp/Screens/viewSkills.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../fierbase/firebaseFirestor.dart';

class Skills extends StatefulWidget {
  const Skills({Key? key}) : super(key: key);

  @override
  State<Skills> createState() => _SkillsState();
}

class _SkillsState extends State<Skills> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0xffECF1FA),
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
                  ' المهام',
                  style: GoogleFonts.almarai(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff181461)),
                ),
              ],
            ),
          ),
        ],
        leading: Image.asset(
          'images/user.png',
          height: 26,
          width: 26,
        ),
        toolbarHeight: 126,
      ),


     body: Padding(
        padding: const EdgeInsets.all(20.0),


                  child: StreamBuilder<QuerySnapshot>(
                    stream: FireStoreController().getSkills(),
                    builder: (context, snapshot) {
                      if(snapshot.hasData&&snapshot.data!.docs.isNotEmpty){
                        List<DocumentSnapshot> skills = snapshot.data!.docs;
                        return ListView.separated(
                          itemBuilder: (BuildContext context, int index) {
                            return InkWell(
                              onTap: ()async{
                               await showData(
                                 detSkills:skills[index].get('detSkills'),
                                 addreesSkills:skills[index].get('addreesSkills'),
                                 image:skills[index].get('image'),
                                 file:skills[index].get('file'),

                               );
                              },
                              child: Container(
                                width: 280,
                                height: 206,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius
                                      .circular(10),
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      offset: Offset(0, 1),
                                      blurRadius: 5,
                                      spreadRadius: 0,
                                    )
                                  ],
                                ),

                                child:Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      SizedBox(height: 20,),
                                      Row(
                                        textDirection: TextDirection.rtl,
                                        children: [
                                          Text(skills[index].get('addreesSkills'), style: GoogleFonts.almarai(
                                              fontSize: 16 , fontWeight: FontWeight.bold , color: Color(0xff161D6F)
                                          ),),
                                          Spacer(),
                                          Stack(
                                            children: [
                                              Positioned(
                                                child: Container(
                                                  width: 24,
                                                  height: 24,
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius
                                                        .circular(20),
                                                    color: Colors.white,
                                                    border: Border.all(width: 2, color: Colors.black),

                                                  ),

                                                ),
                                              ),
                                              Positioned(
                                                top: 5,
                                                right: 5,
                                                child: Container(
                                                  width: 14,
                                                  height: 14,
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius
                                                        .circular(20),
                                                    color: Colors.green,


                                                  ),

                                                ),
                                              ),
                                            ],
                                          )


                                        ],
                                      ),
                                      SizedBox(height: 20,),

                                      Text(skills[index].get('detSkills'), style: GoogleFonts.almarai(
                                          fontSize: 13 , fontWeight: FontWeight.normal , color: Colors.black
                                      ),),

                                      Spacer(),
                                      Row(
                                        children: [
                                          Text(
                                            skills[index].get('DateTime') ,style: GoogleFonts.almarai(
                                              fontSize: 13 , fontWeight: FontWeight.normal , color: Colors.black
                                          ),),
                                        ],
                                      )

                                    ],
                                  ),
                                ) ,


                              ),
                            );
                          },

                          //itemCount: skills.length,
                          itemCount:skills.length, 
                          separatorBuilder: (BuildContext context, int index) {
                          return SizedBox(height: 20,);
                        },
                        );

                      }else{
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text('No data'),
                            ]
                            ,
                          ),
                        );
                      }

                    }
                  )

      ),




      floatingActionButton: FloatingActionButton(onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context)=>AddSkills()));
      },
        backgroundColor: Color(0xff2A2AC0),
        child:Icon(Icons.add ),

      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startDocked,
    );
  }

  Future<void> showData(
      {required String detSkills,
        required String addreesSkills,
        required String image,
        required String file}
      ) async{
    Navigator.push(context, MaterialPageRoute(builder: (context)=>ViewSkills(
      addreesSkills: addreesSkills ,
      detSkills: detSkills,
      image: image,
      file: file,

    )));

  }
}
