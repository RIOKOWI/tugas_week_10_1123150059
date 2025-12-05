import 'package:flutter/material.dart';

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
            body: SingleChildScrollView(
              child: Center(
                child: Container(
                  padding: EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text('R I O',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 50
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
  }
}