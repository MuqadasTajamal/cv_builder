// import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Pdf1Screen extends StatelessWidget {
  Pdf1Screen({super.key});
  final String fullName = "Ishaan Agarwal";
  final String location = "New Delhi, India 110034";
  final String phone = "+91 22 5555 3245";
  final String email = "i.agrawal@example.in";

  final String summary =
      "Customer-focused Retail & Sales professional with in-depth understanding of sales, account management, and training. Offering 6 years of experience in related roles and a deep knowledge of management and customer service. Considered a top-performer and consistently exceeds goals. Recognized for exceptional communication and customer relationship management skills.";

  final List<String> coreQualifications = [
    "POS systems operation",
    "Cash register operation",
    "Bank deposits",
    "Customer-focused",
    "Detail-oriented",
    "Retail merchandising expertise",
  ];

  final List<String> languages = ["Hindi", "English"];

  final String additionalInfo =
      "Taught lifesaving skills and CPR\nRed Cross volunteerOrganized community blood donation camps\nVolunteered at local NGO for underprivileged children\nCertified in First Aid and Emergency Response\nParticipated in tree plantation drives\nMentored junior staff during training session";

  final List<Map<String, dynamic>> experiences = [
    {
      "title": "Retail Sales Associate  ZARA",
      "date": "February 2021 _ Current",
      "location": "New Delhi, India",
      "points": [
        "Increased monthly sales 10% by effectively upselling and cross-selling products to maximize profitability",
        "Prevented store losses by leveraging awareness, attention to detail and integrity to identify and investigate concerns",
        "Processed payments and maintained accurate drawers to meet financial targets",
      ],
    },

    {
      "title": "Barista  Dunkin' Donuts",
      "date": "March 2019 _ January 2021",
      "location": "New Delhi, India",
      "points": [
        "Upsold seasonal drinks and pastries, boosting average store sales by 15%",
        "Managed morning rush of over 300 customers daily with efficiency and customer service",
        "Involved new staff in barista training",
        "Developed creative and appealing latte art techniques and instructed other baristas",
      ],
    },
    {
      "title": "Cashier  Burger King",
      "date": "July 2017 _ February 2019",
      "location": "New Delhi, India",
      "points": [
        "Processed sales transactions accurately and promptly to prevent long customer wait times",
        "Entered sales in POS terminal, modifying with discounts or promotions",
        "Helped customers complete purchases, locate items and join reward programs",
        "Monitored and restocked food stock and supplies to reorder on time",
        "Kept checkout area clean and well-organized for maximum efficiency",
      ],
    },
  ];

  final String education =
      " Bachelor in Computer Science\n University of Lahore \n(2020_2024)\n\nIntermediate \n(Pre-Engineering)Punjab Group of Colleges\n(2018_2020)\n\nMatriculation\n(Science) _ Govt. Girls High School\n (2016_2018)";

  final List<String> interests = [
    "Recreational Football League: team captain",
    "Two-time league champions",
    "Local community theatre: organized several shows and performances",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resume"),
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () => _printResume(),
          ),
        ],
      ),
      body: Row(
        children: [
          // LEFT SIDEBAR (UI)
          Column(
            children: [
              SingleChildScrollView(
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 200,
                          height: 80,
                          color: Color(0xff3F3F3F),
                          // color: PdfColor.fromHex("#3F3F3F"),
                        ),
                      ],
                    ),

                    Positioned(
                      top: 80,
                      child: Flexible(
                        child: Container(
                          width: 200,
                          // height: double.infinity,
                          color: const Color(0xFFA19089),
                          padding: const EdgeInsets.all(16),
                          child: SingleChildScrollView(child: _buildUiLeft()),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      // bottom: -30,
                      child: Container(
                        width: 70,
                        height: 90,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage("images/b.png"),
                            // image: MemoryImage(),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          // MAIN SECTION (UI)
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: _buildUiRight(),
            ),
          ),
        ],
      ),
    );
  }

  // ================== LEFT (UI) ==================
  Widget _buildUiLeft() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Text(
            location,
            style: const TextStyle(color: Colors.white, fontSize: 10),
          ),
          Text(
            phone,
            style: const TextStyle(color: Colors.white, fontSize: 10),
          ),
          Text(
            email,
            style: const TextStyle(color: Colors.white, fontSize: 10),
          ),
          const SizedBox(height: 5),
          _uiHeading("PROFESSIONAL SUMMARY"),
          Text(
            summary,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 9,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 10),
          _uiHeading("CORE QUALIFICATIONS"),
          for (var q in coreQualifications)
            Text(
              "• $q",
              style: const TextStyle(color: Colors.white, fontSize: 9),
            ),
          const SizedBox(height: 5),
          _uiHeading("LANGUAGES"),
          for (var l in languages)
            Text(
              "• $l",
              style: const TextStyle(color: Colors.white, fontSize: 9),
            ),
          const SizedBox(height: 10),
          _uiHeading("ADDITIONAL INFORMATION"),
          Text(
            additionalInfo,
            style: const TextStyle(color: Colors.white, fontSize: 9),
          ),
        ],
      ),
    );
  }

  Widget _uiHeading(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  // ================== RIGHT (UI) ==================
  Widget _buildUiRight() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          fullName,
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: Color(0xffA19089),
          ),
        ),
        const SizedBox(height: 20),
        Container(height: 2, width: double.infinity, color: Color(0xffA19089)),
        const SizedBox(height: 20),

        _uiRightHeading("EXPERIENCE"),
        for (var exp in experiences) ...[
          Text(
            exp["date"],
            style: const TextStyle(fontSize: 10, color: Colors.grey),
          ),

          Text(
            exp["title"],
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
          Text(
            exp["location"],
            style: const TextStyle(fontSize: 10, color: Colors.grey),
          ),
          const SizedBox(height: 4),
          for (var p in exp["points"])
            Text(". $p", style: const TextStyle(fontSize: 10, height: 1.2)),
          const SizedBox(height: 12),
        ],
        const SizedBox(height: 20),
        Container(height: 2, width: double.infinity, color: Color(0xffA19089)),
        const SizedBox(height: 20),
        _uiRightHeading("EDUCATION"),
        Text(education, style: const TextStyle(fontSize: 10, height: 1.2)),
        const SizedBox(height: 20),
        Container(height: 2, width: double.infinity, color: Color(0xffA19089)),
        const SizedBox(height: 20),
        _uiRightHeading("INTERESTS"),
        for (var i in interests)
          Text(". $i", style: const TextStyle(fontSize: 10, height: 1.2)),
      ],
    );
  }

  Widget _uiRightHeading(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        text,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
      ),
    );
  }

  // ================== PDF PRINT ==================
  Future<void> _printResume() async {
    final pdf = pw.Document();
    final image = await rootBundle.load("images/1.jpg");
    final imageBytes = Uint8List.view(image.buffer);

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (context) => [
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start, // 👈 top align
            children: [
              // LEFT COLUMN
              pw.Column(
                children: [
                  pw.Stack(
                    alignment: pw.Alignment.center,
                    children: [
                      pw.Column(
                        children: [
                          pw.Container(
                            width: 200,
                            height: 100,
                            color: PdfColor.fromHex("#3F3F3F"),
                          ),
                          pw.Container(
                            width: 200,
                            height: PdfPageFormat.a4.availableHeight,
                            color: PdfColor.fromHex("#A19089"),
                            padding: const pw.EdgeInsets.all(16),
                            child: _buildPdfLeft(imageBytes),
                          ),
                        ],
                      ),
                      pw.Positioned(
                        top: 40,
                        child: pw.Container(
                          width: 140,
                          height: 140,
                          decoration: pw.BoxDecoration(
                            image: pw.DecorationImage(
                              image: pw.MemoryImage(imageBytes),
                              fit: pw.BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // RIGHT COLUMN
              pw.Expanded(
                child: pw.Container(
                  alignment: pw.Alignment.topLeft, // 👈 force top start
                  padding: const pw.EdgeInsets.all(16),
                  child: _buildPdfRight(),
                ),
              ),
            ],
          ),
        ],
      ),
    );

    await Printing.layoutPdf(onLayout: (format) => pdf.save());
  }

  // ================== PDF LEFT ==================
  pw.Widget _buildPdfLeft(Uint8List imageBytes) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.SizedBox(height: 100),
        pw.Text(
          location,
          style: pw.TextStyle(color: PdfColors.white, fontSize: 10),
        ),
        pw.SizedBox(height: 7),
        pw.Text(
          phone,
          style: pw.TextStyle(color: PdfColors.white, fontSize: 10),
        ),
        pw.SizedBox(height: 7),
        pw.Text(
          email,
          style: pw.TextStyle(color: PdfColors.white, fontSize: 10),
        ),
        pw.SizedBox(height: 10),

        //  pw.SizedBox(height: 10),
        pw.Container(
          height: 2.5,
          width: 170,
          color: PdfColor.fromHex("#AFA5A1"),
        ),
        pw.SizedBox(height: 10),

        _pdfHeading("PROFESSIONAL SUMMARY"),
        pw.Text(
          summary,
          style: pw.TextStyle(color: PdfColors.white, fontSize: 8),
        ),
        pw.SizedBox(height: 10),

        pw.Container(
          height: 2.5,
          width: 170,
          color: PdfColor.fromHex("#AFA5A1"),
        ),
        pw.SizedBox(height: 10),
        _pdfHeading("CORE QUALIFICATIONS"),
        for (var q in coreQualifications)
          pw.Text(
            ". $q",
            style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
          ),
        pw.SizedBox(height: 10),
        pw.Container(
          height: 2.5,
          width: 170,
          color: PdfColor.fromHex("#AFA5A1"),
        ),
        pw.SizedBox(height: 10),
        _pdfHeading("LANGUAGES"),
        for (var l in languages)
          pw.Text(
            ". $l",
            style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
          ),
        pw.SizedBox(height: 10),
        pw.Container(
          height: 2.5,
          width: 170,
          color: PdfColor.fromHex("#AFA5A1"),
        ),
        pw.SizedBox(height: 10),
        _pdfHeading("ADDITIONAL INFORMATION"),
        pw.Text(
          additionalInfo,
          style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
        ),
      ],
    );
  }

  // ================== PDF RIGHT ==================
  pw.Widget _buildPdfRight() {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.SizedBox(height: 20),

        pw.Text(
          fullName,
          style: pw.TextStyle(
            fontSize: 40,
            font: pw.Font.timesBold(),
            fontWeight: pw.FontWeight.bold,
            color: PdfColor.fromHex("#A19089"),
          ),
        ),

        pw.SizedBox(height: 20),

        pw.Container(
          height: 2.5,
          width: double.infinity,
          color: PdfColor.fromHex("#AFA5A1"),
        ),
        pw.SizedBox(height: 5),
        _pdfRightHeading("EXPERIENCE"),
        pw.SizedBox(height: 5),

        for (var exp in experiences) ...[
          pw.Text(
            exp["date"],
            style: pw.TextStyle(
              fontSize: 9,
              //  fontWeight: pw.FontWeight.bold
            ),
          ),
          pw.Row(
            children: [
              pw.Text(
                exp["title"],
                style: pw.TextStyle(
                  fontSize: 12,
                  // fontBold: pw.Font.helveticaBold(),
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.SizedBox(width: 5),

              pw.Container(
                height: 7,
                width: 1,
                color: PdfColor.fromHex("#555551"),
              ),
              pw.SizedBox(width: 5),
              pw.Text(
                exp["location"],
                style: pw.TextStyle(
                  fontSize: 10,
                  // fontWeight: pw.FontWeight.bold,
                ),
              ),
            ],
          ),

          pw.SizedBox(height: 5),
          for (var p in exp["points"])
            pw.Text(". $p", style: pw.TextStyle(fontSize: 10)),
          pw.SizedBox(height: 20),
        ],
        pw.Container(
          height: 2.5,
          width: double.infinity,
          color: PdfColor.fromHex("#AFA5A1"),
        ),
        pw.SizedBox(height: 5),

        _pdfRightHeading("EDUCATION"),
        pw.SizedBox(height: 5),

        pw.Text(education, style: pw.TextStyle(fontSize: 10)),
        pw.SizedBox(height: 20),
        pw.Container(
          height: 2.5,
          width: double.infinity,
          color: PdfColor.fromHex("#AFA5A1"),
        ),
        pw.SizedBox(height: 5),
        _pdfRightHeading("INTERESTS"),
        pw.SizedBox(height: 5),

        for (var i in interests)
          pw.Text(
            ". $i",
            style: pw.TextStyle(
              fontSize: 10,
              //  fontWeight: pw.FontWeight.bold
            ),
          ),
      ],
    );
  }

  pw.Widget _pdfHeading(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          color: PdfColors.white,
          fontWeight: pw.FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  pw.Widget _pdfRightHeading(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 17,
          fontWeight: pw.FontWeight.bold,
          color: PdfColors.black,
        ),
      ),
    );
  }
}
