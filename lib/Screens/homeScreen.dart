import 'package:cmpanyapp/Screens/prodcuts.dart';
import 'package:cmpanyapp/Screens/representative.dart';
import 'package:cmpanyapp/Screens/skillls.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../model/grid_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;
  List list = [
    Skills(),
    Representative(),
    Products()
  ];



  List<Grid> gridList = [
    Grid(picture: SvgPicture.asset('images/task.svg') , NameGrid:'المهام ' ),
    Grid(picture: SvgPicture.asset('images/customer.svg') , NameGrid:'إضافة مندوب' ),
    Grid(picture:  SvgPicture.asset('images/prodcut.svg'), NameGrid: 'المنتجات '),
    Grid(picture:  SvgPicture.asset('images/doctor.svg'), NameGrid:'الأطباء' ),

  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffECF1FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,

                children: [
                  Icon(Icons.menu ,  color: Color(0xff181461)),
                  SizedBox(height: 14,),
                  Text(' الرئيسية' , style: GoogleFonts.almarai(

                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff181461)
                  ),),
                ],
              ),
            ),
          ],
        leading:  Image.asset('images/user.png' , height: 26 , width: 26,),

        toolbarHeight: 126,
      ),

      body:  Container(
          child: Padding(
              padding: const EdgeInsets.all(16.0),
              child:
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: GridView.builder(
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        childAspectRatio: 157 /280,
                        crossAxisCount: 2,
                        crossAxisSpacing: 25,
                        mainAxisSpacing: 29),
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: (){
                          setState(() {
                            clickIndex(index);
                          });

                        },
                        child: SizedBox(
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            elevation: 3,
                            shadowColor: Colors.white,
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 22,
                                ),

                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    textDirection: TextDirection.rtl,
                                    children: [

                                      Text(
                                       ' ${gridList[index].NameGrid}',
                                         textAlign: TextAlign.right ,
                                         style: GoogleFonts.almarai(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xff181461)
                                          ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 45,
                                ),

                                Container(
                                  child: gridList[index].picture,
                                )

                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    itemCount: 4,
                  ),
                )
          ))
        );


  }

  void clickIndex(index) {

    switch(index){
      case 0 : Navigator.push(context, MaterialPageRoute(builder: (context)=>Skills()));break;
      case 1: Navigator.push(context, MaterialPageRoute(builder: (context)=>Representative()));break;
      case 2 : Navigator.push(context, MaterialPageRoute(builder: (context)=>Products()));break;
    }
  }
}
