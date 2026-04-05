import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:russku_application/navbar_pages/e_wallet.dart';
import 'package:russku_application/section_pages/search_flight.dart';
import 'package:table_calendar/table_calendar.dart';

import '../constants.dart';


class MedicalServicesSelect extends StatefulWidget {
  const MedicalServicesSelect({super.key});

  @override
  State<MedicalServicesSelect> createState() => _MedicalServicesSelectState();
}

class _MedicalServicesSelectState extends State<MedicalServicesSelect> {
  int _selectedIndex = 0;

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
        padding: EdgeInsets.only(left: 15, right: 15,),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: shadowContainer(
                    230, double.infinity,
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                                width: 80,
                                height: 80,
                                margin: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.grey,
                                  image: DecorationImage(
                                    image: AssetImage(
                                    "images/doctor_image.png"),
                                    fit: BoxFit.cover,),
                                    borderRadius: BorderRadius.circular(70)),
                              ),
                              Column(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text(
                                             "Dentist",
                                             style: mainText(11, Colors.grey, FontWeight.w300),
                                             ),
                                      Text(
                                             "Dr.Alan C.Braverman",
                                             style: mainText(14, Colors.black, FontWeight.w400),
                                             ),
                                    ],
                                  ),
              
                              Padding(
                                padding: const EdgeInsets.only(left:15.0, top: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                                   "About",
                                                   style: mainText(11, Colors.black, FontWeight.w400),
                                                   ),
                                
                                    Text(
                                               "Dr. Alan C. Braverman, Russian dentist, specializes in cosmetic dentistry and implants, with 15 years of experience.",
                                               style: mainText(11, Colors.grey, FontWeight.w300),
                                               ),
                                  ],
                                ),
                              ),
                      ],
                    ),
                  ),
            ),
                Expanded(
                  child: shadowContainer(
                    230, 300,
                    TableCalendar(
                        firstDay: DateTime.utc(2010, 10, 16),
                        lastDay: DateTime.utc(2030, 3, 14),
                        focusedDay: DateTime.now(),
                        rowHeight: 35,
                        shouldFillViewport: true,
                      ),
                  ),
                ),
                   Container(
                    height: 40,
                                          padding: EdgeInsets.only(left: 8, right: 8, top: 2, bottom: 2),
                                          margin: EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: secondColorBlue,
                                            gradient: linearGradBlue,
                                            borderRadius: BorderRadius.circular(15),
                                            boxShadow: [
                                              BoxShadow(
                                              color: Colors.black45,
                                              blurRadius: 1.5,
                                              offset: Offset.fromDirection(2.0))
                                            ]
                                          ),
                                          child: Center(child: Text("Appintment", style: mainText(14, bgColorWhite, FontWeight.w300),)),
                                        ),
          ],
        ),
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
        child: Container(
          width: 130,
          height: 130,
                  margin: EdgeInsets.all(8),
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                            color: secondColorBlue,
                            borderRadius: BorderRadius.circular(15),
                              ),
                       
                  child: Column(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: secondColorBlue,
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(
                                image: AssetImage("images/$iconText.png"))),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          labelText,
                          style: mainText(14, bgColorWhite, FontWeight.w300),))
                    ],
                  ),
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