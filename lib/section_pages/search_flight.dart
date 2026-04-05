import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter/widgets.dart";

import "../constants.dart";
import "../navbar_pages/e_wallet.dart";


class SearchFlight extends StatefulWidget {
  const SearchFlight({super.key});

  @override
  State<SearchFlight> createState() => _SearchFlightState();
}

class _SearchFlightState extends State<SearchFlight> {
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
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.all(5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(child: Text("Search Flights", style: mainText(18, secondColorBlue, FontWeight.w400),)),
              Center(
                child: Container(
                  height: 160,
                  width: 300,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("images/airplan.png"),
                      fit: BoxFit.cover,
                      alignment: Alignment.center)),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 54,
                      width: 170,
                      decoration: BoxDecoration(
                        color: secondColorBlue,
                        borderRadius: BorderRadius.circular(50)
                      ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Icon(Icons.arrow_right_alt, color: bgColorWhite,),
                        Text("ONE WAY", style: mainText(12, bgColorWhite, FontWeight.w200),)
                      ],),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: Container(
                      height: 54,
                      width: 170,
                      decoration: BoxDecoration(
                        color: mainColorLightBlue2,
                        borderRadius: BorderRadius.circular(50),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey,
                            blurRadius: 1
                          )
                        ]
                      ),
                      child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Icon(Icons.route_rounded, color: secondColorBlue,),
                        Text("ROUND TRIP", style: mainText(12, secondColorBlue, FontWeight.w200),)
                      ],),
                    ),
                  )
                ],
              ),
             Stack(
               children: [
                 Column(
                   children: [
                     flightsContainer(Icons.flight_takeoff, "FROM", "Moscow", 60,
                     (){
                      showDialog(
              context: context,
              builder: (BuildContext context){
                return AlertDialog(
     shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(25)),
     backgroundColor: Color.fromARGB(205, 255, 164, 44),
     surfaceTintColor: mainColorYellow,
     insetPadding: EdgeInsets.zero,
     content: SizedBox(
      width: 300,
      height: 300,
       child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         crossAxisAlignment: CrossAxisAlignment.center,
         children: [
           Expanded(
            flex: 1,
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
                       'Choose Your Destination',
                       style: TextStyle(
                         fontSize: 18,
                         color: secondColorBlue,
                         fontFamily: "Inter",
                         fontWeight: FontWeight.w200,
                       ),
                       textAlign: TextAlign.center,
                     ),
                     
                   ],
                 ),
               ),
             ),
           ),

           Expanded(
                      flex: 3,
                       child: ListView.builder(
                        itemCount: airports.length,
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              ListTile(
                                title: Text(
                                  airports[index],
                                  style: mainText(14, bgColorWhite, FontWeight.w400),
                                ),
                                onTap: (){
                                  Navigator.pop(context);
                                },
                              ),
                              Divider(
                                thickness: 0.5,
                                color: bgColorWhite,
                              ),
                            ],
                          );
                        },
                       ),
                     ),
          
         ],
       ),
     ),
   );
              });
                     },
                      BoxDecoration(
                        border: Border.all(color: const Color.fromRGBO(0, 0, 0, 1)),
                        color: mainColorLightBlue2
                      ),),
                     flightsContainer(Icons.flight_takeoff, "TO", "Kuwait (KWI)", 60,
                     (){}, BoxDecoration(
                        border: Border.all(color: const Color.fromRGBO(0, 0, 0, 1)),
                        color: mainColorLightBlue2
                      ),),
                   ],
                 ),
                 Positioned(
                  top: 50,
                  right: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      color: bgColorWhite,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(color: Colors.black45)
                      ]),
                    child: IconButton(
                      onPressed: (){},
                      icon: Icon(Icons.change_circle_rounded,
                      size: 40,
                      color: secondColorBlue,),
                      ),
                  ))
               ],
             ),
             Row(
               children: [
                 Expanded(
                   child: flightsContainer(Icons.calendar_month, "DEPARTURE", "12 Feb, 2024", 70,
                   (){},
                   BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: mainColorLightBlue2,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey,
                          blurRadius: 2
                        )
                      ]
                    ),),
                 ),
          
                 SizedBox(width: 10,),
             
                  Expanded(
                    child: flightsContainer(Icons.chair, "CLASS", "Business", 70,
                    (){}, BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: mainColorLightBlue2,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey,
                          blurRadius: 2
                        )
                      ]
                    ),),
                  ),
               ],
             ),
          
             flightsContainer(Icons.chair, "TRAVELLERS", "1 Adults", 70,
             (){}, BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: mainColorLightBlue2,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey,
                          blurRadius: 2
                        )
                      ]
                    ),),

             Center(
               child: Container(
                width: 200,
                height: 40,
                margin: EdgeInsets.all(8),
                 child: ElevatedButton(
                  onPressed: (){},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: secondColorBlue
                  ),
                  child: Text("Search Flight", style: mainText(12, bgColorWhite, FontWeight.w300),)),
               ),
             )
            ],),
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
                return DialogPage();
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
}

Widget expandedContainers(
  double ht,
  double wd,
  double radus,
  Icon
){
  return Expanded(
                    child: Container(
                      height: 54,
                      width: 170,
                      decoration: BoxDecoration(
                        color: secondColorBlue,
                        borderRadius: BorderRadius.circular(50)
                      ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Icon(Icons.arrow_right_alt, color: bgColorWhite,),
                        Text("ONE WAY", style: mainText(12, bgColorWhite, FontWeight.w200),)
                      ],),
                    ),
                  );
}