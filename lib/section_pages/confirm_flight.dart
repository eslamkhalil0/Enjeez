import 'package:flutter/material.dart';

import '../constants.dart';
import '../navbar_pages/e_wallet.dart';


class BookFilght extends StatefulWidget {
  const BookFilght({super.key});

  @override
  State<BookFilght> createState() => _BookFilghtState();
}

class _BookFilghtState extends State<BookFilght> {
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
      body: Center(
        child: Column(
          children: [
           Padding(
             padding: const EdgeInsets.all(8.0),
             child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
               children: [
                shadowContainer(
                  40, 40, 
                  IconButton(
                    onPressed: (){},
                    icon: Icon(Icons.arrow_back_rounded,
                    color: secondColorBlue,))
                 
                 
                    ),

                Text('Booking Confirmed ', style: mainText(18, secondColorBlue, FontWeight.w300),),
                     
                 shadowContainer(
                  40, 40, 
                  IconButton(
                    onPressed: (){},
                    icon: Icon(Icons.upload,
                    color: secondColorBlue,),
                    ),
                  ),
               ],
             ),
           ),
           Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
             
             Text(
              "SYD",
              style: mainText(18, secondColorBlue, FontWeight.w300)),
             Column(
               children: [
                 Icon(Icons.flight, color: secondColorBlue,),
                 Container(
                  height: .8,
                  width: 100,
                  margin: EdgeInsets.all(2),
                  color: secondColorBlue,
                 )
               ],
             ),
             Text(
                   "DEL",
                   style: mainText(18, secondColorBlue, FontWeight.w300)),
                  
           ],),
           Expanded(
             child: Padding(
               padding: const EdgeInsets.all(15.0),
               child: Container(
                      width: double.infinity, 
                      child: shadowContainer(
                      100, 40, 
                      Padding(
                        padding: const EdgeInsets.only(top: 15.0, left: 15.0, right: 15.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("FLIGHT No.", style: mainText(12, secondColorBlue, FontWeight.w300),),
                                  Text("CX 138", style: mainText(12, Colors.black, FontWeight.w400))
                                ],
                              ),
                            
                             Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("CLASS", style: mainText(12, secondColorBlue, FontWeight.w300),),
                                  Text("Business", style: mainText(12, Colors.black, FontWeight.w400))
                                ],
                              ),

                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("TERMINAL", style: mainText(12, secondColorBlue, FontWeight.w300),),
                                  Text("66 B", style: mainText(12, Colors.black, FontWeight.w400))
                                ],
                              ),
                            ],),

                            //second row
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("DATE", style: mainText(12, secondColorBlue, FontWeight.w300),),
                                  Text("12 fEB, 2024", style: mainText(12, Colors.black, FontWeight.w400))
                                ],
                              ),
                            
                             Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("TIME", style: mainText(12, secondColorBlue, FontWeight.w300),),
                                  Text("08:00 PM", style: mainText(12, Colors.black, FontWeight.w400))
                                ],
                              ),

                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("SEAT", style: mainText(12, secondColorBlue, FontWeight.w300),),
                                  Text("12 A, 12 B", style: mainText(12, Colors.black, FontWeight.w400))
                                ],
                              ),
                            ],),

                            //third row
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("PASSENGERS", style: mainText(12, secondColorBlue, FontWeight.w300),),
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        backgroundImage: AssetImage("images/profile_image.jpg"),
                                        radius: 15,
                                      ),
                                      SizedBox(width: 3,),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text("Person Name", style: mainText(12, Colors.black, FontWeight.w400)),
                                          Text("Male, 27 years", style: mainText(9, Colors.black54, FontWeight.w400)),
                                        ],
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ],),
                      
                            Divider(
                                thickness: 1,
                                height: 10,
                                color: const Color.fromARGB(112, 158, 158, 158),
                                indent: 0,
                                ),
                      
                           Image(
                            image: AssetImage("images/barcode.png"),
                            color: secondColorBlue,
                            height: 140,)
                      
                                        
                          ],
                        ),
                      )
                      )
                      ),
             ),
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