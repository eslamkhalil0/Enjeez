import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:russku_application/constants.dart';
import 'package:russku_application/home_page.dart';


class BoardingPage extends StatefulWidget {
  const BoardingPage({super.key});

  @override
  State<BoardingPage> createState() => _BoardingPageState();
}

class _BoardingPageState extends State<BoardingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              height: double.infinity,
              width: double.infinity,
                 decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("images/bg1.png"),
                        opacity: .2,
                        fit: BoxFit.cover),
                        color: mainColorYellow,
                        gradient: linearGradYellow2
                    ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                  Container(
                    height: 400,
                    width: 400,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("images/flight1.png"),
                        fit: BoxFit.cover)
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 15.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Be notified about deals and\nbooking updates!",
                          style: mainText(25, bgColorWhite, FontWeight.w300),),
                        Text(
                                  "Don't miss out!",
                                  style: mainText(20, Color(0xff8FFFD9), FontWeight.w200),
                                  ),
                      ],
                    ),
                  ),
                  Container(
                    height: 56,
                    width: 358,
                    decoration: BoxDecoration(
                      gradient: linearGradBlue,
                      borderRadius: BorderRadius.circular(16)
                    ),
                    child: ElevatedButton(
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> HomePage()));},
                     style: ButtonStyle(
                                              shape: MaterialStateProperty.all(
                                                RoundedRectangleBorder(
                                                  // Change your radius here
                                                  borderRadius: BorderRadius.circular(16),
                                                ),
                                              ),
                                    backgroundColor: MaterialStateProperty.all(
                                      Colors.transparent
                                    )),
                      child: Center(
                        child: Text(
                          "Turn on Notifications",
                          style: mainText(18, bgColorWhite, FontWeight.w300),
                          ), ),
                    ),),
                  SizedBox(height: 15,),
                  GestureDetector(
                    onTap: (){
                    },
                    child: Container(
                      width: 327,
                      decoration: BoxDecoration(
                        
                        borderRadius: BorderRadius.circular(34)
                      ),
                      child: Center(
                        child: Text(
                          "Not Now",
                          style: mainText(18, bgColorWhite, FontWeight.w200),
                          ), ),),
                  ),
                                ],
                              ),
                            ],
                          ),
                  
                ),

                Padding(
              padding: const EdgeInsets.all(5.0),
              child: Row(
                children: [
                  Text("RUSSKU.COM",
                  style: mainText(16, bgColorWhite, FontWeight.w200),),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}