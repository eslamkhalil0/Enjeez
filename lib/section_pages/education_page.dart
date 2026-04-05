import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:russku_application/navbar_pages/e_wallet.dart';
import 'package:russku_application/section_pages/search_flight.dart';

import '../constants.dart';


class EducationPage extends StatefulWidget {
  const EducationPage({super.key});

  @override
  State<EducationPage> createState() => _EducationPageState();
}

class _EducationPageState extends State<EducationPage> {
  int _selectedIndex = 0;
  List<String> imageItems = [
    "images/acadimic1.png",
    "images/acadimic2.png",
    "images/acadimic3.png",
  ];
    List<String> imageItemsText = [
    "Moscow State University",
    "Tomsk State University",
    "Bauman Moscow State Technical University",
  ];

  List<String> eventsItems = [
    "images/career1.png",
    "images/career2.png",
    "images/career3.png",
  ];
    List<String> eventsItemsText = [
    "Gerasimov Institute",
    " Russian Language Institute",
    "Moscow Institute of Oriental Studies",
  ];

 List<String> iconsItems = [
    "images/academic_icon1.png",
    "images/academic_icon2.png",
    "images/academic_icon3.png",
    "images/academic_icon4.png",
    "images/academic_icon5.png",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: mainColorYellow,
        actions: [
          IconButton(
            onPressed: (){},
            icon: Icon(Icons.settings, color: bgColorWhite,))
        ],
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: mainColorLightBlue,
              backgroundImage: AssetImage("images/profile_image.jpg")),
              SizedBox(width: 5,),
              Text(
                      "Person Name",
                      style: mainText(16, secondColorBlue, FontWeight.w300),
                      ), 
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 30, left: 15, right: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 110,
              decoration: BoxDecoration(
                color: Color(0xffF6F9FF),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black,
                    blurRadius: 3,
                    offset: Offset.fromDirection(7.7)
                  )]),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly
                      , children: [
                        iconsContainer(iconsItems[0], "Career Coaching", (){
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context)=> SearchFlight()));
                        }),
                        iconsContainer(iconsItems[1], "Universities", (){}),
                        iconsContainer(iconsItems[2], "Institutes", (){}),
                        iconsContainer(iconsItems[3], "Intership & Volunteering ", (){}),
                        iconsContainer(iconsItems[4], "Scholarships ", (){}),
                    ],),
                  ),
                )
            ),
              SizedBox(height: 15,),
              Text("Towards Your Academic Field", style: mainText(16, secondColorBlue, FontWeight.w300),),
              Expanded(
              flex: 1,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: imageItems.length,
                itemBuilder: ((context, index)
                {
                return Container(
                  height: 204,
                  width: 140,
                  margin: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(163, 128, 116, 9),
                    image: DecorationImage(
                      image: AssetImage(
                      imageItems[index]),
                      opacity: .5,
                      fit: BoxFit.cover),
                      borderRadius: BorderRadius.circular(8)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          imageItemsText[index],
                          textAlign: TextAlign.center,
                          style: mainText(10, bgColorWhite, FontWeight.w500),),
                        SizedBox(height: 5,)
                      ],
                    ),
                );
              }))),
              SizedBox(height: 10,),
              Text("Develop Your Career", style: mainText(16, secondColorBlue, FontWeight.w300),),
              Expanded(
              flex: 1,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: imageItems.length,
                itemBuilder: ((context, index)
                {
                return Container(
                  height: 204,
                  width: 140,
                  margin: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(eventsItems[index]),
                      colorFilter: ColorFilter.mode(
                        Color.fromARGB(163, 128, 116, 9),
                        BlendMode.screen
                      ),
                      fit: BoxFit.cover),
                      borderRadius: BorderRadius.circular(8)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          eventsItemsText[index],
                          textAlign: TextAlign.center,
                          style: mainText(10, bgColorWhite, FontWeight.w500),),
                        SizedBox(height: 5,)
                      ],
                    ),
                );
              }),),
              ),
          ],),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (value){
          setState(() {
          _selectedIndex = value;
          });
          if(value == 0){
            showDialog(
              context: context,
              builder: (BuildContext context){
                return Dialog();
              });
          }
          else if(value == 2){
            Navigator.push(
              context, 
              MaterialPageRoute(builder: ((context) => E_Wallet_page())));
          }
        },
        selectedItemColor: secondColorBlue,
        items: [
          BottomNavigationBarItem(
            icon: Icon(
            Icons.location_on,
            color: mainColorYellow,
          ), label: "Location"),
          BottomNavigationBarItem(
            icon: Icon(
            Icons.favorite,
            color: mainColorYellow,
          ), label: "Favorite" ),
          BottomNavigationBarItem(
            icon: Icon(
            Icons.wallet,
            color: mainColorYellow,
          ), label: "E-Wallet" )
        ],),
    );
  }

  Widget iconsContainer(
    String iconText,
    String labelText,
    Function() fn,
  ){
    return Padding(
      padding: const EdgeInsets.all(4),
      child: GestureDetector(
        onTap: fn,
        child: Column(
          children: [
            Container(
                                  height: 60,
                                  width: 60,
                                  decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(65),
                                  color: Color(0xffFFF675),
                                    
                                  ),
                                  child: Container(   
                                                        margin: EdgeInsets.all(15),
                                                        decoration: BoxDecoration(
                                                        image: DecorationImage(
                                  image: AssetImage(
                                    iconText),
                                  fit: BoxFit.cover),
                                  ),
                                              ),
                                ),
                                SizedBox(height: 2,),
                                Text(labelText, style: mainText(8, secondColorBlue, FontWeight.w400),)
          ],
        ),
      ),
    );
  }
}

class Dialog extends StatelessWidget {
 const Dialog({super.key});
 @override
 Widget build(BuildContext context) {
   return AlertDialog(
     shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
     backgroundColor: Color.fromARGB(136, 255, 164, 44),
     surfaceTintColor: mainColorYellow,
     insetPadding: EdgeInsets.zero,
     title: Align(
       alignment: Alignment.topRight,
       child: GestureDetector(
         child: const Icon(
           Icons.cancel_outlined,
           color: Colors.white,
         ),
         onTap: () {
           Navigator.of(context).pop();
         },
       ),
     ),
     content: SizedBox(
       width: MediaQuery.of(context).size.width,
       child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         crossAxisAlignment: CrossAxisAlignment.center,
         children: [
          Icon(
            Icons.location_on,
            size: 48,
            color: bgColorWhite,
          ),
           SizedBox(height: 12),
           GestureDetector(
            onTap: (){},
             child: Container(
              height: 48,
              width: 313,
              decoration: BoxDecoration(
                color: bgColorWhite,
                borderRadius: BorderRadius.circular(24)
              ),
               child: Center(
                 child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                   children: [
                     Text(
                       'Choose your location',
                       style: TextStyle(
                         fontSize: 18,
                         color: secondColorBlue,
                         fontFamily: "Inter",
                         fontWeight: FontWeight.w200,
                       ),
                       textAlign: TextAlign.center,
                     ),
                     Icon(
                      Icons.arrow_right,
                      color: secondColorBlue,)
                   ],
                 ),
               ),
             ),
           ),
         ],
       ),
     ),
   );
 }
}