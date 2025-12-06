import 'package:flutter/material.dart';
import 'package:tugas_week_10_1123150059/pages/splash3.dart';

class Splash2 extends StatelessWidget {
  const Splash2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(actions: const [], backgroundColor: Colors.black),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            child: Column(
              children: [
                SizedBox(height: 180),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'R',
                      style: TextStyle(fontSize: 50, color: Colors.red),
                    ),
                    Text(
                      'I',
                      style: TextStyle(fontSize: 45, color: Colors.red),
                    ),
                    Text(
                      'O',
                      style: TextStyle(fontSize: 40, color: Colors.red),
                    ),
                    Text(
                      'A',
                      style: TextStyle(fontSize: 35, color: Colors.red),
                    ),
                    Text(
                      'C',
                      style: TextStyle(fontSize: 33, color: Colors.red),
                    ),
                    Text(
                      'H',
                      style: TextStyle(fontSize: 35, color: Colors.red),
                    ),
                    Text(
                      'Y',
                      style: TextStyle(fontSize: 38, color: Colors.red),
                    ),
                    Text(
                      'A',
                      style: TextStyle(fontSize: 43, color: Colors.red),
                    ),
                    Text(
                      'R',
                      style: TextStyle(fontSize: 50, color: Colors.red),
                    ),
                  ],
                ),
                SizedBox(height: 250),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    padding: EdgeInsets.only(left: 10, right: 10),
                    child: SizedBox(
                      height: 40,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Splash3(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Text(
                          'Next',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
