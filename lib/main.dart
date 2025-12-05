import 'package:flutter/material.dart';
import 'package:tugas_week_10_1123150059/pages/splash1.dart';

void main() {
  runApp(const iFlix());
}

class iFlix extends StatelessWidget {
  const iFlix({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'BebasNeue'),
      title: 'Tugas Week 10',
      home: Splash1(),
    );
  }
}