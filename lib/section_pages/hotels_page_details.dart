import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:russku_application/navbar_pages/e_wallet.dart';

import '../constants.dart';


class HotelPageDetails extends StatefulWidget {
  final String imgUrl;
  final String hotelName;
  final String details;
  final String price;
  const HotelPageDetails({
  super.key,
  required this.imgUrl, 
  required this.hotelName, 
  required this.details, 
  required this.price});

  @override
  State<HotelPageDetails> createState() => _HotelPageDetailsState();
}

class _HotelPageDetailsState extends State<HotelPageDetails> {
  int _selectedIndex = 0;
  List<String> imageItems = [
    "images/hotel1.png",
    "images/hotel2.png",
  ];
    List<String> imageItemsText = [
    "Furnished Apartment",
    "Hotel Transylvania",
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
              flex: 3,
              child: shadowContainer(
                200, double.infinity,
                Container(
                  margin: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                      widget.imgUrl),
                      colorFilter: ColorFilter.mode(
                        Color.fromARGB(163, 128, 116, 9),
                        BlendMode.screen
                      ),
                      fit: BoxFit.cover),
                      borderRadius: BorderRadius.circular(8)),
                    
                ),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                                    padding: EdgeInsets.only(left: 6, right: 6),
                                    margin: EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: Color.fromARGB(186, 158, 158, 158),
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    child: Text("Apartment", style: mainText(16, bgColorWhite, FontWeight.w200),),
                                  ),
                  Icon(
                    Icons.bookmark_add,
                    color: mainColorYellow,
                    size: 28,)
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Container(
                margin: EdgeInsets.all(8),
                child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                                   widget.hotelName,
                                   style: mainText(12, Colors.black, FontWeight.w500),),
                            
                            Row(
                              children: [
                                Icon(Icons.star, color: Colors.yellow, size: 14,),
                                Icon(Icons.star, color: Colors.yellow, size: 14,),
                                Icon(Icons.star, color: Colors.yellow, size: 14,),
                                Icon(Icons.star, color: Colors.yellow, size: 14,),
                                Icon(Icons.star, color: Colors.yellow, size: 14,),
                              ],
                            )
                          ],
                        ),
                         Text(
                                   "Studio Apartment",
                                   style: mainText(9, Colors.black45, FontWeight.w500),),
                         Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                             Text(
                                       "23 Cross, The Snow Maiden's",
                                       style: mainText(9, Colors.black38, FontWeight.w500),),
                              Text(
                                   "\$220",
                                   style: mainText(16, mainColorYellow, FontWeight.w500),),
                            ],
                         ),
                            
                         Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                             Row(
                               children: [
                                Icon(Icons.bed, color: secondColorBlue, size: 22,),
                                 Text(
                                           "3 Bed",
                                           style: mainText(9, Colors.black54, FontWeight.w500),),
                               ],
                             ), 
                            
                              Row(
                               children: [
                                Icon(Icons.bathtub, color: secondColorBlue, size: 22,),
                                 Text(
                                           "2 Bath",
                                           style: mainText(9, Colors.black54, FontWeight.w500),),
                               ],
                             ), 
                            
                              Row(
                               children: [
                                Icon(Icons.local_parking, color: secondColorBlue, size: 22,),
                                 Text(
                                           "2 Parking",
                                           style: mainText(9, Colors.black54, FontWeight.w500),),
                               ],
                             ), 
        
                             Row(
                               children: [
                                Icon(Icons.sports_gymnastics, color: secondColorBlue, size: 22,),
                                 Text(
                                           "Gym",
                                           style: mainText(9, Colors.black54, FontWeight.w500),),
                               ],
                             ), 
        
                             Row(
                               children: [
                                Icon(Icons.wifi, color: secondColorBlue, size: 22,),
                                 Text(
                                           "Free WiFi",
                                           style: mainText(9, Colors.black54, FontWeight.w500),),
                               ],
                             ), 
                             
                             
                             ],
                         ),
                        SizedBox(height: 5,),
        
                         Expanded(
                           child: Container(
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
                                            child: Center(child: Text("Book Now", style: mainText(14, bgColorWhite, FontWeight.w300),)),
                                          ),
                         ),
                      ],
                    ),
              ),
            ),
              SizedBox(height: 10,),
             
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