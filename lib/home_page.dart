import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:russku_application/navbar_pages/e_wallet.dart';
import 'package:russku_application/section_pages/car_rental_page.dart';
import 'package:russku_application/section_pages/education_page.dart';
import 'package:russku_application/section_pages/events_page.dart';
import 'package:russku_application/section_pages/guidance_page.dart';
import 'package:russku_application/section_pages/hotels_page.dart';
import 'package:russku_application/section_pages/medical_services_page.dart';
import 'package:russku_application/section_pages/search_flight.dart';
import 'package:russku_application/section_pages/trips_page.dart';

import 'constants.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  List<String> imageItems = [
    "images/trips_1.png",
    "images/trips_2.png",
    "images/trips_3.png",
    "images/trips_4.png",
    "images/trips_5.png",
    "images/trips_6.png",
  ];
  List<String> eventsItems = [
    "images/event1.png",
    "images/event2.png",
    "images/event3.png",
    "images/event4.png",
    "images/event5.png",
    "images/event6.png",
  ];
 List<String> iconsItems = [
    "images/icon1.png",
    "images/icon2.png",
    "images/icon3.png",
    "images/icon4.png",
    "images/icon5.png",
    "images/icon6.png",
    "images/icon7.png",
    "images/icon8.png",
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
            Expanded(
              flex: 1,
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xffF6F9FF),
                  borderRadius: BorderRadius.circular(54),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black,
                      blurRadius: 3,
                      offset: Offset.fromDirection(7.7)
                    )]),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            iconsContainer(iconsItems[0], "Flights", (){
                              Navigator.push(context, MaterialPageRoute(
                                builder: (context)=> SearchFlight()));
                            }),
                            iconsContainer(iconsItems[1], "Hotels & Apartments", (){
                              Navigator.push(context, MaterialPageRoute(
                                builder: (context)=> HotelPage()));
                            }),
                            iconsContainer(iconsItems[2], "Trips", (){
                              Navigator.push(context, MaterialPageRoute(
                                builder: (context)=> TripsPage()));
                            }),
                            iconsContainer(iconsItems[3], "Education ", (){
                              Navigator.push(context, MaterialPageRoute(
                                builder: (context)=> EducationPage()));
                            }),
                        ],),
                      ),

                      Expanded(
                        child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                            iconsContainer(iconsItems[4], "Medical services", (){
                              Navigator.push(context, MaterialPageRoute(
                                builder: (context)=> MedicalServices()));
                            }),
                            iconsContainer(iconsItems[5], "Events", (){
                              Navigator.push(context, MaterialPageRoute(
                                builder: (context)=> EventsPage()));
                            }),
                            iconsContainer(iconsItems[6], "Transportation", (){
                               Navigator.push(context, MaterialPageRoute(
                                builder: (context)=> CarRentalPage()));
                            }),
                            iconsContainer(iconsItems[7], "Guidance", (){
                               Navigator.push(context, MaterialPageRoute(
                                builder: (context)=> GuidancePage()));
                            }),
                                          ],),
                      )
                    ],
                  )
              )),
              SizedBox(height: 5,),
              Text("Take a Trip!", style: mainText(19, secondColorBlue, FontWeight.w300),),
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
                      image: AssetImage(imageItems[index]),
                      fit: BoxFit.cover),
                      borderRadius: BorderRadius.circular(8)),
                );
              }))),
              SizedBox(height: 5,),
              Text("Attend an event", style: mainText(19, secondColorBlue, FontWeight.w300),),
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
                      fit: BoxFit.cover),
                      borderRadius: BorderRadius.circular(8)),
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
      padding: const EdgeInsets.all(2),
      child: GestureDetector(
        onTap: fn,
        child: Container(
          height: 80,
          width: 70,
          child: Column(
            children: [
              Container(
                                    height: 50,
                                    width: 50,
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
                                  Text(
                                  labelText, 
                                  textAlign: TextAlign.center,
                                  style: mainText(8, secondColorBlue, FontWeight.w400),)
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