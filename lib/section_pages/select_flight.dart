import 'package:flutter/material.dart';

import '../constants.dart';
import '../navbar_pages/e_wallet.dart';


class SelectFilght extends StatefulWidget {
  const SelectFilght({super.key});

  @override
  State<SelectFilght> createState() => _SelectFilghtState();
}

class _SelectFilghtState extends State<SelectFilght> {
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
                 Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     Text('SYD ', style: mainText(18, secondColorBlue, FontWeight.w300),),
                     Text(' to ', style: mainText(18, secondColorBlue, FontWeight.w300),),
                     Text(' DEL', style: mainText(18, secondColorBlue, FontWeight.w300),),
                   ],
                 ),
                 shadowContainer(
                  40, 40, 
                  IconButton(
                    onPressed: (){},
                    icon: Icon(Icons.filter_list_alt,
                    color: secondColorBlue,),
                    ),
                  ),
               ],
             ),
           ),
           Expanded(
             child: Padding(
               padding: const EdgeInsets.all(8.0),
               child: Container(
                      width: double.infinity, 
                      child: ListView(
                        children: [
                          shadowContainer(
                    100, 40, 
                    Padding(
                      padding: const EdgeInsets.only(top: 5.0, left: 5.0, right: 5.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("SYD, MON", style: mainText(12, secondColorBlue, FontWeight.w300),),
                                Text("08:00 PM", style: mainText(12, Colors.black, FontWeight.w400))
                              ],
                            ),
                          
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.flight),
                                Divider(
                                  thickness: 5,
                                  height: 3,
                                  color: Colors.black,
                                  indent: 0,
                                  ),
                                Row(
                                  children: [
                                    Text(
                                      "28h 55m",
                                      style: mainText(12, Colors.black, FontWeight.w300)),
                                      Text(
                                      " 1 STOP",
                                      style: mainText(12, secondColorBlue, FontWeight.w300)),
                                  ],
                                )
                              ],
                            ),
                          
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("KFU, MON", style: mainText(12, secondColorBlue, FontWeight.w300),),
                                Text("10:15 PM", style: mainText(12, Colors.black, FontWeight.w400))
                              ],
                            ),
                          ],),

                          Divider(
                              thickness: 1,
                              height: 10,
                              color: const Color.fromARGB(112, 158, 158, 158),
                              indent: 0,
                              ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                      children: [
                                        Text(
                                          "Airplan logo",
                                          style: mainText(12, Colors.black, FontWeight.w300)),
                                          Text(
                                          " CX 138",
                                          style: mainText(12, Colors.black, FontWeight.w400)),
                                      ],
                                    ),

                                     Text(
                                          "\$242",
                                          style: mainText(14, secondColorBlue, FontWeight.w400)),
                         
                            ],
                          ),

                                      
                        ],
                      ),
                    )
                    ),
                        ],)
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