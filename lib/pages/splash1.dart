import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_arc_text/flutter_arc_text.dart';

class Splash1 extends StatelessWidget {
  const Splash1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              // title: const Text("Dashboard"),
              actions: const [],
              backgroundColor: Colors.black,
            ),
            body: Center(
                child: Container(
                  child: Column(
                    children: [
                      SizedBox(height: 250,),
                      ArcText(
                        radius: 100,
                        text: 'CAMINO DEL RIO',
                        textStyle: TextStyle(
                          color: Colors.red,
                          fontSize: 40,
                          fontWeight: FontWeight.bold
                        ),
                        startAngle: 5.32,
                      ),
                      SizedBox(height: 250,),
                      Container(
                        padding: EdgeInsets.only(left: 10, right: 10),
                        child: SizedBox(
                          height: 40,
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: (){
                            //     Navigator.push(
                            //       context, 
                            //       MaterialPageRoute(builder: (context) => const Splash2()),
                            //     );
                            }, 
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15)
                              ),
                            ),
                            child: Text('Next',
                            style: TextStyle(
                              color: Colors.white
                            ),),
                            
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          );
  }
}