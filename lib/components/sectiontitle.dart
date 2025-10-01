import 'package:flutter/material.dart';

class sectiontitle extends StatelessWidget {
  var title;
  sectiontitle({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    // return  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.red,
        ),
      ),
    );
    // };
  }
}
