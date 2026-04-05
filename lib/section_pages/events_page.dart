import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:russku_application/navbar_pages/e_wallet.dart';
import 'package:russku_application/section_pages/search_flight.dart';

import '../constants.dart';


class EventsPage extends StatefulWidget {
  const EventsPage({super.key});

  @override
  State<EventsPage> createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {
  int _selectedIndex = 0;
  List<String> imageItems = [
    "images/event1.png",
    "images/event2.png",
    "images/event3.png",
    "images/event4.png",
    "images/event5.png",
    "images/event6.png",
  ];
    List<String> imageItemsText = [
    "Music Festivals",
    "RUSSIAN PREMIER LEGUO",
    "Moscow International Event",
    "International Art Festival",
    "Moscow International Event",
    "International Art Festival",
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
              height: 40,
              width: double.infinity,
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
                  child: TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search, color: Colors.grey,),
                      suffixIcon: Icon(Icons.refresh, color: secondColorBlue,),
                      border: InputBorder.none,
                      hintText: "Search properties, area etc...",
                      hintStyle: mainText(16, Colors.grey, FontWeight.w200)
                    ),
                  ),
                )
            ),
            SizedBox(height: 10,),
            Container(
              height: 30,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                Container(
                  padding: EdgeInsets.all(5),
                  margin: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(25)
                  ),
                  child: Text("Sports events", style: mainText(11, bgColorWhite, FontWeight.w200),),
                ),
                Container(
                  padding: EdgeInsets.all(5),
                  margin: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(25)
                  ),
                  child: Text("Entertainment", style: mainText(11, bgColorWhite, FontWeight.w200),),
                ),
                Container(
                  padding: EdgeInsets.all(5),
                  margin: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(25)
                  ),
                  child: Text("Open Mic", style: mainText(11, bgColorWhite, FontWeight.w200),),
                ),
                Container(
                  padding: EdgeInsets.all(5),
                  margin: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(25)
                  ),
                  child: Text("Music Festivals", style: mainText(11, bgColorWhite, FontWeight.w200),),
                ),
              ],),
            ),
            Expanded(
              flex: 5,
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2),
                scrollDirection: Axis.vertical,
                itemCount: imageItems.length,
                itemBuilder: ((context, index)
                {
                return Container(
                  height: 300,
                              margin: EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: Color.fromARGB(163, 128, 116, 9),
                                image: DecorationImage(
                                  image: AssetImage(
                                  imageItems[index]),
                                  fit: BoxFit.cover,
                                  opacity: .5),
                                  borderRadius: BorderRadius.circular(8)),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                  Container(
                                    child: Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(15.0),
                                          child: Container(
                                            width: 150,
                                            decoration: BoxDecoration(
                                              // color: Colors.black45,
                                              borderRadius: BorderRadius.circular(3)),
                                            child: Text(
                                            imageItemsText[index],
                                            style: TextStyle(
                                                  fontFamily: "Inter",
                                                  fontSize: 12,
                                                  color: bgColorWhite,
                                                  fontWeight: FontWeight.w500
                                                )),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],),
                            );
              }))),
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