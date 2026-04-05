import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:russku_application/navbar_pages/e_wallet.dart';
import 'package:russku_application/section_pages/medical_services_select.dart';
import 'package:russku_application/section_pages/search_flight.dart';

import '../constants.dart';


class MedicalServices extends StatefulWidget {
  const MedicalServices({super.key});

  @override
  State<MedicalServices> createState() => _MedicalServicesState();
}

class _MedicalServicesState extends State<MedicalServices> {
  int _selectedIndex = 0;
  List<String> imageItems = [
    "images/guidence_4.png",
    "images/guidence_4.png",
    "images/guidence_4.png",
    "images/guidence_4.png",
  ];
  List<String> imageItemsText = [
    "Centeral Hospital",
    "Moscow Hospital",
    "Centeral Hospital",
    "Moscow Hospital",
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
            SizedBox(height: 15,),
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
            Expanded(
              flex: 4,
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        iconsContainer("medical_icon1", "Dermatologist", (){
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context)=> MedicalServicesSelect()));
                        }),
                        iconsContainer("medical_icon2", "Dentist", (){
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context)=> MedicalServicesSelect()));
                        }),
                      ],
                    ),
                  ),
              
                  Expanded(
                    child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        iconsContainer("medical_icon3", "Neurologists", (){
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context)=> MedicalServicesSelect()));
                        }),
                        iconsContainer("medical_icon4", "Ophthalmologist", (){
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context)=> MedicalServicesSelect()));
                        }),
                      ],
                    ),
                  ),
              
                  Expanded(
                    child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        iconsContainer("medical_icon5", "Cosmetic ", (){
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context)=> MedicalServicesSelect()));
                        }),
                        iconsContainer("medical_icon6", "Rehabilitation treatment", (){
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context)=> MedicalServicesSelect()));
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Divider(
              thickness: 1,
              color: secondColorBlue,
              indent: 20,
              endIndent: 20,),
            Row(
              children: [
                SizedBox(width: 20,),
                Text(
                  "More >",
                  style: mainText(11, secondColorBlue, FontWeight.w400),),
              
              ],
            ),
            Row(
              children: [
                SizedBox(width: 20,),
                Text(
                      "Top Hospitals in Your Area",
                      style: mainText(12, Colors.black, FontWeight.w400),),
              ],
            ),
            Expanded(
              flex: 1,
              child: ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: imageItems.length,
                itemBuilder: ((context, index)
                {
                return Padding(
                  padding: const EdgeInsets.only(top: 5.0, bottom: 5),
                  child: shadowContainer(
                    75,200,
                    Row(
                      children: [
                        Container(
                                width: 150,
                                height: 70,
                                margin: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.grey,
                                  image: DecorationImage(
                                    image: AssetImage(
                                    imageItems[index],),
                                    fit: BoxFit.cover),
                                    borderRadius: BorderRadius.circular(8)),
                                child: 
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text(
                                             imageItemsText[index],
                                             style: mainText(11, bgColorWhite, FontWeight.w300),
                                             ),
                                    ],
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
                                       Container(
                                          padding: EdgeInsets.only(left: 8, right: 8, top: 2, bottom: 2),
                                          margin: EdgeInsets.all(4),
                                          decoration: BoxDecoration(
                                            color: secondColorBlue,
                                            borderRadius: BorderRadius.circular(25)
                                          ),
                                          child: Text("Choose Your Appintment", style: mainText(11, bgColorWhite, FontWeight.w300),),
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
                );
              })),
            ),
             Divider(
              thickness: 1,
              color: secondColorBlue,
              indent: 20,
              endIndent: 20,),
            Row(
              children: [
                SizedBox(width: 20,),
                Text(
                  "More Hospitals and Health Centers >",
                  style: mainText(11, secondColorBlue, FontWeight.w400),),
              
              ],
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
          height: 120,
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
                          textAlign: TextAlign.center,
                          style: mainText(12, bgColorWhite, FontWeight.w300),))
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