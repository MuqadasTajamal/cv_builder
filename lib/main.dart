import 'package:cv_builder/view/1_screen.dart';
import 'package:cv_builder/view/cv3_screen.dart';
import 'package:cv_builder/view/cv5_screen.dart';
import 'package:cv_builder/view/pdf5_screen.dart';
import 'package:cv_builder/view/practice_screen.dart';
import 'package:cv_builder/view/resume.dart/resume1_screen.dart';
import 'package:cv_builder/view/resume5_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: "fonts/Roboto.ttf"),
      home: Cv5Screen(),
      // Cv3Screen(),
      // ResumeMultiPageScreen(),
      // Rf(),
      // Pdf5Screen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xffAA2C37),
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: () {
            //   Navigator.push(
            //     context,
            //     MaterialPageRoute(builder: (context) => ResumeScreen()),
            //   );
          },
          child: Text("CV Generator"),
        ),
      ),
    );
  }
}
