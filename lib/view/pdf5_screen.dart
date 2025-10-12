// import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Pdf5Screen extends StatefulWidget {
  @override
  _Pdf5ScreenState createState() => _Pdf5ScreenState();
}

class _Pdf5ScreenState extends State<Pdf5Screen> {
  // ----------- PDF Generator ------------

  // Future<void> _printCV() async {
  //   final pdf = pw.Document();
  //   final profileImage = await _loadProfileImage();
  //   pdf.addPage(
  //     pw.Page(
  //       pageFormat: PdfPageFormat.a4,
  //       build: (context) {
  //         return _buildPdfLayout(profileImage);
  //       },
  //     ),
  //   );
  //   await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  // }

  Future<void> _printCV() async {
    final pdf = pw.Document();
    final profileImage = await _loadProfileImage();
    pdf.addPage(
      pw.MultiPage(
        margin: const pw.EdgeInsets.only(
          top: 60, // 👈 yahan top ka gap set karo
          left: 30,
          right: 30,
          bottom: 40,
        ),
        // <-- yahan MultiPage kar diya
        pageFormat: PdfPageFormat.a4,
        // margin: const pw.EdgeInsets.all(20),
        build: (pw.Context context) {
          return [_buildPdfLayout(profileImage)];
        },
      ),
    );
    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }

  Future<pw.MemoryImage> _loadProfileImage() async {
    final data = await rootBundle.load('images/m.png'); // apni photo asset
    return pw.MemoryImage(data.buffer.asUint8List());
  }

  // ----------- PDF Layout ------------
  pw.Widget _buildPdfLayout(pw.MemoryImage profileImage) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // LEFT SIDE (Dark Background)
        pw.Container(
          width: 160,
          color: PdfColors.grey800,
          padding: pw.EdgeInsets.all(12),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              pw.Container(
                child: pw.Image(profileImage, width: 100, height: 100),
              ),
              pw.SizedBox(height: 20),
              _pdfSectionTitle("CONTACT"),
              _pdfText("08135331603"),
              _pdfText("STEPHENCOL@GMAIL.COM"),
              _pdfText("NO 9 LUNGI STREET"),
              _pdfText("12/12/1990"),
              _pdfText("FEMALE"),
              _pdfText("SINGLE"),
              _pdfText("AMERICAN SAMOA"),

              pw.SizedBox(height: 20),
              _pdfSectionTitle("SKILLS"),
              _pdfSkill("Good Communication", 0.2),
              _pdfSkill("Customer Relations", 0.4),
              _pdfSkill("Programming", 0.6),
              _pdfSkill("Videographer", 0.8),

              pw.SizedBox(height: 20),
              _pdfSectionTitle("SOFTWARE"),
              _pdfSkill("Corel Draw", 0.6),
              _pdfSkill("Photoshop", 0.6),
              _pdfSkill("MS Word", 0.8),
              _pdfSkill("MS Excel", 1.0),

              pw.SizedBox(height: 20),
              _pdfSectionTitle("LANGUAGE"),
              _pdfSkill("French", 0.2),
              _pdfSkill("English", 0.4),
              _pdfSkill("Yoruba", 0.6),

              pw.SizedBox(height: 20),
              _pdfSectionTitle("HOBBIES"),
              _pdfText("Reading, Traveling, Coding"),
            ],
          ),
        ),

        // RIGHT SIDE (Content)
        pw.Expanded(
          child: pw.Container(
            padding: pw.EdgeInsets.all(16),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  "SHELAH MARIE",
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.indigo,
                  ),
                ),
                pw.Text(
                  "Web Developer",
                  style: pw.TextStyle(fontSize: 14, color: PdfColors.grey800),
                ),
                pw.SizedBox(height: 10),
                pw.Text(
                  "Experienced Web Developer with over 5 years of experience in IT. Excellent reputation for resolving problems, improving customer satisfaction, and driving operational improvements.",
                  style: pw.TextStyle(fontSize: 10),
                ),
                pw.SizedBox(height: 20),

                _pdfSectionTitle("EXPERIENCE"),
                _pdfExperience(
                  "Jan 2020 - Dec 2020",
                  "Shacara Technologies - Abuja",
                  "Web Developer",
                  "Managed documentation, audits, resolved conflicts, and negotiated agreements.",
                ),
                _pdfExperience(
                  "Apr 2020 - Jul 2020",
                  "Cyber Technologies - Abuja",
                  "Designer",
                  "Resolved conflicts, created solutions, and managed quality audits.",
                ),

                pw.SizedBox(height: 20),
                _pdfSectionTitle("EDUCATION"),
                _pdfExperience(
                  "Jan 2020 - Nov 2020",
                  "City Royal Sec",
                  "SSCE",
                  "",
                ),
                _pdfExperience(
                  "Feb 2020 - Dec 2020",
                  "Kings College",
                  "Master's",
                  "",
                ),

                pw.SizedBox(height: 20),
                _pdfSectionTitle("CERTIFICATES"),
                _pdfText("FSLC - Jan 2020"),
                _pdfText("SSLC - Jul 2020"),
                _pdfText("NYSC - Jul 2020"),

                pw.SizedBox(height: 20),
                _pdfSectionTitle("AWARDS"),
                _pdfText("Cisco Tech 2001"),
                _pdfText("Diploma in Networking 2002"),
                _pdfText("Best Staff of the Month 2004"),

                pw.SizedBox(height: 20),
                _pdfSectionTitle("PUBLICATIONS"),
                _pdfText(
                  "Published various IT-related research papers on software development and problem-solving strategies.",
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ---------- PDF Helper Widgets ----------
  pw.Widget _pdfSectionTitle(String title) {
    return pw.Padding(
      padding: pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Text(
        title,
        style: pw.TextStyle(
          fontWeight: pw.FontWeight.bold,
          color: PdfColors.purple,
          fontSize: 12,
        ),
      ),
    );
  }

  pw.Widget _pdfText(String text) {
    return pw.Padding(
      padding: pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Text(
        text,
        style: pw.TextStyle(fontSize: 9, color: PdfColors.white),
      ),
    );
  }

  pw.Widget _pdfSkill(String skill, double progress) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          skill,
          style: pw.TextStyle(fontSize: 8, color: PdfColors.white),
        ),
        pw.LinearProgressIndicator(
          value: progress,
          backgroundColor: PdfColors.grey,
          valueColor: PdfColors.blue300,
        ),
        pw.SizedBox(height: 4),
      ],
    );
  }

  pw.Widget _pdfExperience(
    String date,
    String place,
    String role,
    String desc,
  ) {
    return pw.Padding(
      padding: pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            date,
            style: pw.TextStyle(
              fontSize: 9,
              color: PdfColors.purple,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.Text(
            place,
            style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
          ),
          pw.Text(
            role,
            style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
          ),
          pw.Text(desc, style: pw.TextStyle(fontSize: 9)),
        ],
      ),
    );
  }

  // ----------- FLUTTER UI (SAME DESIGN PREVIEW) ------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Resume"),
        actions: [IconButton(icon: Icon(Icons.print), onPressed: _printCV)],
      ),
      body: Row(
        children: [
          // LEFT SIDE (UI)
          Container(
            width: 160,
            color: Colors.grey.shade800,
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('images/m.png'),
                ),
                SizedBox(height: 20),
                Text(
                  "CONTACT",
                  style: TextStyle(
                    color: Colors.purple,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text("08135331603", style: TextStyle(color: Colors.white)),
                Text(
                  "STEPHENCOL@GMAIL.COM",
                  style: TextStyle(color: Colors.white),
                ),
                Text(
                  "NO 9 LUNGI STREET",
                  style: TextStyle(color: Colors.white),
                ),
                Text("12/12/1990", style: TextStyle(color: Colors.white)),
                Text("FEMALE", style: TextStyle(color: Colors.white)),
                Text("SINGLE", style: TextStyle(color: Colors.white)),
                Text("AMERICAN SAMOA", style: TextStyle(color: Colors.white)),
                // ... baqi sections same like PDF
              ],
            ),
          ),

          // RIGHT SIDE (UI)
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "SHELAH MARIE",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),
                  Text(
                    "Web Developer",
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Experienced Web Developer with over 5 years of experience in IT...",
                  ),
                  // ... baqi sections same like PDF
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
