import 'package:cv_builder/view/1_screen.dart';
import 'package:cv_builder/view/pdf1_screen.dart';
import 'package:cv_builder/view/pdf2_screen.dart';
import 'package:cv_builder/view/pdf3_screen.dart';
import 'package:cv_builder/view/pdf4_screen.dart';
import 'package:cv_builder/view/pdf5_screen.dart';
import 'package:cv_builder/view/pdf6_screen.dart';
import 'package:cv_builder/view/pdf_screen.dart';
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
      home: PdfResumeScreen(),
      //  Pdf6Screen(),
      // PdfResumeScreen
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
