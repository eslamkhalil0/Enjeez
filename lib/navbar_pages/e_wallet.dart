import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../constants.dart';

class E_Wallet_page extends StatefulWidget {
  const E_Wallet_page({super.key});

  @override
  State<E_Wallet_page> createState() => _E_Wallet_pageState();
}

class _E_Wallet_pageState extends State<E_Wallet_page> {
  int _selectedIndex = 0;
  List<String> cardsItems = [
    "images/credit_card.png",
    "images/credit_card.png",
    "images/credit_card.png",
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
                  color: bgColorWhite,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey,
                      blurRadius: 3,
                      offset: Offset.fromDirection(7.7)
                    )]),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: ListView(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "YOUR ACCOUNTS",
                              style: mainText(15, secondColorBlue, FontWeight.w300),),
                            Icon(Icons.more_horiz_rounded, color: Colors.blueGrey,)
                        ],),
                        SizedBox(height: 10,),
                        userWalletAccounts("User Name",  "*62396", "\$20,000", (){}),
                        Divider(thickness: 0.5, color: Colors.grey,),
                        userWalletAccounts("User Name",  "*64563", "\$158,000", (){})

                      ],
                    ),
                  )
              )),
              SizedBox(height: 5,),
              Expanded(
              flex: 1,
              child: Container(
                padding: EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: bgColorWhite,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey,
                      blurRadius: 3,
                      offset: Offset.fromDirection(7.7)
                    )]),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  coloredButtons("", "Pay", 0xff49D17C, Icons.money, (){}),
                  coloredButtons("", "Transform", 0xff4CABCE, Icons.transform_rounded, (){}),
                  coloredButtons("", "Desposit", 0xffF7893A, Icons.add, (){}),
                  coloredButtons("", "Currency", 0xff735FDA, Icons.currency_exchange, (){}),
                ],),
              )),
              SizedBox(height: 5,),
              Text("YOUR CARDS", style: mainText(15, secondColorBlue, FontWeight.w300),),
              Expanded(
              flex: 1,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: cardsItems.length,
                itemBuilder: ((context, index)
                {
                return Container(
                        height: 204,
                        width: 240,
                  child: Column(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Container(
                          margin: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: mainColorLightBlue,
                            image: DecorationImage(
                              image: AssetImage(
                              cardsItems[index]),
                              fit: BoxFit.contain),
                              borderRadius: BorderRadius.circular(8)),
                        ),
                      ),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.credit_card, color: secondColorBlue,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 2.0),
                                    child: Text("Digital card", style: mainText(9, secondColorBlue, FontWeight.w200),),
                                  )
                                ],
                              ),
                              //deactivate row
                              Row(
                                children: [
                                  Text("Deactivate", style: mainText(9, secondColorBlue, FontWeight.w200),),
                                  Container(
                                    height: 20,
                                    child: FittedBox(
                                      fit: BoxFit.fill,
                                      child: Switch(
                                        value: false,
                                        onChanged: (value){},
                                        focusColor: secondColorBlue,),
                                    ),
                                  )
                                ],
                              ),
                              ],),
                        )
                    ],
                  ),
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

  Widget coloredButtons(
    String imgName,
    String labelText,
    int clr,
    IconData icn,
    Function() fn
  ){
    return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: fn,
                        child: Container(
                          height: 65,
                          width: 65,
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration (
                            color: Color(clr),
                            borderRadius: BorderRadius.circular(65)
                          ),
                        child: 
                        imgName != "" ? 
                        Image(
                          image: AssetImage("images/$imgName.png"),)
                          : Icon(icn, size: 34, color: Colors.white,),
                        ),
                      ),
                      Text(
                      labelText,
                      style: mainText(12, Colors.black87, FontWeight.w200),)
                    ],
                  );
  }

  Widget userWalletAccounts(
    String userName,
    String accountNum,
    String walletBudget,
    Function() fn
  ){
    return Padding(
      padding: const EdgeInsets.all(2),
      child: GestureDetector(
        onTap: fn,
        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  userName,
                                  style: mainText(15, secondColorBlue, FontWeight.w200),),
                                Text(
                                  accountNum,
                                  style: mainText(15, secondColorBlue, FontWeight.w200),),
                              ],
                            ),
                              SizedBox(width: 40,),
                              Text(
                              walletBudget,
                              style: mainText(15, secondColorBlue, FontWeight.w200),),
                            Icon(Icons.arrow_right_rounded, color: Colors.blueGrey,)
                        ],),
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