import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:russku_application/navbar_pages/e_wallet.dart';
import 'package:russku_application/section_pages/car_rent_2.dart';
import 'package:russku_application/section_pages/car_rent_4.dart';
import 'package:russku_application/section_pages/search_flight.dart';

import '../constants.dart';


class CarRent3 extends StatefulWidget {
  const CarRent3({super.key});

  @override
  State<CarRent3> createState() => _CarRent3State();
}

class _CarRent3State extends State<CarRent3> {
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
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("images/map.png"),
                fit: BoxFit.cover,
                opacity: .7),
                color: mainColorYellow,
            ),
          ),
      
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                height: 150,
                margin: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(25)
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Stack(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                             Stack(
                              children: [
                                Column(
                                 crossAxisAlignment: CrossAxisAlignment.center,
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(height: 20,),
                                    Container(
                                        width: 80,
                                        height: 75,
                                        decoration: BoxDecoration(
                                          color: secondColorBlue,
                                          gradient: linearGradBlue,
                                          borderRadius: BorderRadius.circular(20)
                                        ),
                                      ),
                                   SizedBox(height: 5,),
                                   Text("Economy", style: mainText(12, bgColorWhite, FontWeight.w400),)
                                  ],
                                ),
                                    Positioned(
                                    bottom: 40,
                                    child: Image(
                                    image: AssetImage("images/car_icon1.png"),
                                    ),
                                  ), 
                              ],
                            ),

                             Stack(
                              children: [
                                Column(
                                 crossAxisAlignment: CrossAxisAlignment.center,
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(height: 20,),
                                    Container(
                                        width: 80,
                                        height: 75,
                                        decoration: BoxDecoration(
                                          color: secondColorBlue,
                                          gradient: linearGradBlue,
                                          borderRadius: BorderRadius.circular(20)
                                        ),
                                      ),
                                   SizedBox(height: 5,),
                                   Text("Luxury", style: mainText(12, bgColorWhite, FontWeight.w400),)
                                  ],
                                ),
                                    Positioned(
                                    bottom: 40,
                                    child: Image(
                                    image: AssetImage("images/car_icon2.png"),
                                    ),
                                  ), 
                              ],
                            ),
                      
                            Stack(
                              children: [
                                Column(
                                 crossAxisAlignment: CrossAxisAlignment.center,
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(height: 20,),
                                    Container(
                                        width: 80,
                                        height: 75,
                                        decoration: BoxDecoration(
                                          color: secondColorBlue,
                                          gradient: linearGradBlue,
                                          borderRadius: BorderRadius.circular(20)
                                        ),
                                      ),
                                   SizedBox(height: 5,),
                                   Text("Family", style: mainText(12, bgColorWhite, FontWeight.w400),)
                                  ],
                                ),
                                    Positioned(
                                    bottom: 40,
                                    child: Image(
                                    image: AssetImage("images/car_icon3.png"),
                                    ),
                                  ), 
                              ],
                            ),
                        ],
                      ),
                    ],
                        
                  
                  ),
                ),
              ),
          
              GestureDetector(
                onTap: (){
                                 Navigator.push(context, MaterialPageRoute(
                            builder: (context)=> CarRent4()));
                },
                child: gradientContainerBlue(56, 358, 
                Center(child: Text("Send Request",
                style: mainText(13, bgColorWhite, FontWeight.w400),)
                ),
                ),
              ),
          
              SizedBox(height: 10,)
            ],),
      
          Positioned(
            top: 150,
            left: 100,
            child: iconsContainer(Icons.location_on_rounded, "", () => null),
            ),
      
        ],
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
    IconData iconText,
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
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(65),
                                  color: mainColorYellow,
                                    
                                  ),
                                  child: Icon(iconText,
                                  color: Colors.white,
                                  size: 25,)
                                ),
                                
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