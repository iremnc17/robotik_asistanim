import 'package:flutter/material.dart';
import 'giris_sayfasi.dart'; 

void main() {
  runApp(RobotikUygulamam());
}

class RobotikUygulamam extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, 
      title: 'Robo-Lab Portalı',
      theme: ThemeData(
        primarySwatch: Colors.blue, 
      ),
      home: GirisSayfasi(),
    );
  }
}