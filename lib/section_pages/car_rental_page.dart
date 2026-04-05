import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:russku_application/navbar_pages/e_wallet.dart';
import 'package:russku_application/section_pages/car_rent_1.dart';
import 'package:russku_application/section_pages/search_flight.dart';

import '../constants.dart';


class CarRentalPage extends StatefulWidget {
  const CarRentalPage({super.key});

  @override
  State<CarRentalPage> createState() => _CarRentalPageState();
}

class _CarRentalPageState extends State<CarRentalPage> {
  int _selectedIndex = 0;
  List<String> imageItems = [
    "images/car_image1.png",
    "images/car_image1.png",
  ];
  List<String> imageItemsText = [
    "Car Rental Reservation",
    "Public transportation subscription",
  ];

  List<String> imageItemsDetails = [
    "Start from \$40 per day",
    "Start from \$30 per day",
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
        padding: EdgeInsets.only(left: 15, right: 15,),
        child: Column(
          children: [
             Expanded(
              flex: 1,
               child: shadowContainer(
                170,400,
                Stack(
                  children: [
                    Column(
                      children: [
                        Container(
                          // height: 300,
                          width: double.infinity,
                                decoration: BoxDecoration(
                                  color: secondColorBlue,
                                  //image: DecorationImage(
                                    // image: AssetImage(
                                    // "images/car_image.png",),
                                    // fit: BoxFit.cover),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black45,
                                        blurRadius: 3)
                                    ],
                                    borderRadius: BorderRadius.only(
                                      bottomRight: Radius.circular(25),
                                      bottomLeft: Radius.circular(25))),
                                  child: Column(
                                    children: [
                                      SizedBox(height: 15,),
                                       Text(
                                         "Request An Immediate Ride",
                                         style: mainText(16, bgColorWhite, FontWeight.w400),),
                                  
                                      Image(
                                        image: AssetImage(
                                        "images/car_image.png",),),
                                    ],
                                  ),
                              ),
                      ],
                    ),

                    Positioned(
                            bottom: 27,
                            left: 30,
                            right: 30,
                            child: GestureDetector(
                              onTap: (){
                                 Navigator.push(context, MaterialPageRoute(
                              builder: (context)=> CarRent1()));
                              },
                              child: gradientContainer(
                                40, 250, 
                              Center(child: Text("Get Started", style: mainText(14, secondColorBlue, FontWeight.w400),))),
                            ),
                          )
                  ],
                ),
                           ),
             ),
            Expanded(
              child: ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: imageItems.length,
                itemBuilder: ((context, index)
                {
                return Padding(
                  padding: const EdgeInsets.only(
                    top: 15.0, bottom: 5),
                  child: gradientContainer(
                    170,200,
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          
                                    Text(
                                           imageItemsText[index],
                                           style: mainText(14, secondColorBlue, FontWeight.w400),),
                                   
                                    
                          Expanded(
                            flex: 3,
                            child: Container(
                              height: 100,
                                    margin: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.grey,
                                      image: DecorationImage(
                                        image: AssetImage(
                                        imageItems[index],),
                                        fit: BoxFit.cover),
                                        borderRadius: BorderRadius.circular(8)),
                                  ),
                          ),
                          Container(
                            margin: EdgeInsets.all(8),
                            child: Column(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                   
                                     Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                       children: [
                                         Row(
                                           children: [
                                            Text(
                                             imageItemsDetails[index],
                                             style: mainText(14, Colors.black, FontWeight.w300),),
                                    
                                            Container(
                                            padding: EdgeInsets.only(left: 8, right: 8, top: 2, bottom: 2),
                                            margin: EdgeInsets.all(4),
                                            decoration: BoxDecoration(
                                              color: secondColorBlue,
                                              borderRadius: BorderRadius.circular(25)
                                            ),
                                            child: Text("Book Now!", style: mainText(11, bgColorWhite, FontWeight.w300),),
                                          ),
                                           ],
                                         ), 
                                         ],
                                     ),
                                  ],
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              })),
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