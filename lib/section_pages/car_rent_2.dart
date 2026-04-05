import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:russku_application/navbar_pages/e_wallet.dart';
import 'package:russku_application/section_pages/car_rent_3.dart';
import 'package:russku_application/section_pages/search_flight.dart';

import '../constants.dart';


class CarRent2 extends StatefulWidget {
  const CarRent2({super.key});

  @override
  State<CarRent2> createState() => _CarRent2State();
}

class _CarRent2State extends State<CarRent2> {
  int _selectedIndex = 0;

    List<String> imageItems = [
    "Home",
    "Bridge Farm",
    "St Michale's Church",
    "Tennis Court",
  ];

  List<String> imageItemsText = [
    "Clare Road",
    "",
    "",
    "",
  ];

  List<IconData> iconsData =[
    Icons.home,
    Icons.refresh,
    Icons.refresh,
    Icons.refresh,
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
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.grey
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 10,),

                Container(
                  margin: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black54,
                        blurRadius: 3,
                        offset: Offset.fromDirection(1.1),
                        spreadRadius: 2
                      )
                    ]
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                          Column(
                            children: [
                              Container(
                                  width: 10,
                                  height: 10,
                                  decoration: BoxDecoration(
                                    color: secondColorBlue,
                                    borderRadius: BorderRadius.circular(20)
                                  ),
                                ),
                              Container(
                                height: 60,
                                width: .4,
                                color: Colors.grey,
                              ),
                              Container(
                                  width: 10,
                                  height: 10,
                                  decoration: BoxDecoration(
                                    color: mainColorYellow,
                                    borderRadius: BorderRadius.circular(20)
                                  ),
                                ),
                            ],
                          ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                SizedBox(width: 4,),
                                Text("PICK UP",
                                style: mainText(9, Colors.grey, FontWeight.w400),)
                              ],),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("Springwood",
                                  style: mainText(10, bgColorWhite, FontWeight.w600),),
                              ),
                         Container(
                                width: 200,
                                height: .4,
                                margin: EdgeInsets.all(5),
                                color: Colors.grey,
                              ),
                              Row(
                              children: [
                                
                                SizedBox(width: 4,),
                                Text("DROP OF",
                                style: mainText(9, Colors.grey, FontWeight.w400),)
                              ],),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("Where to?",
                                  style: mainText(10, bgColorWhite, FontWeight.w600),),
                              ),
                              
                          ],),
                      ],
                    ),
                  ),
                ),
                
                Expanded(
                  flex: 2,
                  child: ListView.builder(
                    itemCount: imageItems.length,
                    itemBuilder: (context, index)
                    {
                    return Column(
                      children: [
                        ListTile(
                        title: Text(imageItems[index], style: mainText(12, bgColorWhite, FontWeight.w300),),
                        subtitle: Text(imageItemsText[index], style: mainText(11, bgColorWhite, FontWeight.w300),),
                        leading: Icon(iconsData[index], color: Colors.white,),
                                          ),
                        Divider(thickness: .3, color: Colors.white, indent: 30, endIndent: 30,)
                      ],
                    );
                  },),
                ),
                
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: GestureDetector(
              onTap: (){
                 Navigator.push(context, MaterialPageRoute(
                                builder: (context)=> CarRent3()));
              },
              child: gradientContainerBlue(
                40, 
                250, 
                Center(child: Text("Done", style: mainText(14, Colors.white, FontWeight.w400),))),
            ),
          )
                ],),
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