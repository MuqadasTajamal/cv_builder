// // // import 'dart:typed_data';
// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart' show rootBundle;
// // import 'package:pdf/pdf.dart';
// // import 'package:pdf/widgets.dart' as pw;
// // import 'package:printing/printing.dart';

// // class Pdf5Screen extends StatefulWidget {
// //   @override
// //   _Pdf5ScreenState createState() => _Pdf5ScreenState();
// // }

// // class _Pdf5ScreenState extends State<Pdf5Screen> {
// //   // ----------- PDF Generator ------------
// //   Future<void> _printResume() async {
// //     final pdf = pw.Document();
// //     final profileImage = await _loadProfileImage();

// //     pdf.addPage(
// //       pw.Page(
// //         pageFormat: PdfPageFormat.a4,
// //         build: (context) {
// //           return _buildPdfLayout(profileImage);
// //         },
// //       ),
// //     );

// //     await Printing.layoutPdf(onLayout: (format) async => pdf.save());
// //   }

// //   Future<pw.MemoryImage> _loadProfileImage() async {
// //     final data = await rootBundle.load('images/m.png'); // apni photo asset
// //     return pw.MemoryImage(data.buffer.asUint8List());
// //   }

// //   // ----------- PDF Layout ------------
// //   pw.Widget _buildPdfLayout(pw.MemoryImage profileImage) {
// //     return pw.Row(
// //       crossAxisAlignment: pw.CrossAxisAlignment.start,
// //       children: [
// //         // LEFT SIDE (Dark Background)
// //         pw.Container(
// //           width: 160,
// //           color: PdfColors.grey800,
// //           padding: pw.EdgeInsets.all(12),
// //           child: pw.Column(
// //             crossAxisAlignment: pw.CrossAxisAlignment.center,
// //             children: [
// //               pw.ClipOval(
// //                 child: pw.Image(profileImage, width: 100, height: 100),
// //               ),
// //               pw.SizedBox(height: 20),
// //               _pdfSectionTitle("CONTACT"),
// //               _pdfText("08135331603"),
// //               _pdfText("STEPHENCOL@GMAIL.COM"),
// //               _pdfText("NO 9 LUNGI STREET"),
// //               _pdfText("12/12/1990"),
// //               _pdfText("FEMALE"),
// //               _pdfText("SINGLE"),
// //               _pdfText("AMERICAN SAMOA"),

// //               pw.SizedBox(height: 20),
// //               _pdfSectionTitle("SKILLS"),
// //               _pdfSkill("Good Communication", 0.2),
// //               _pdfSkill("Customer Relations", 0.4),
// //               _pdfSkill("Programming", 0.6),
// //               _pdfSkill("Videographer", 0.8),

// //               pw.SizedBox(height: 20),
// //               _pdfSectionTitle("SOFTWARE"),
// //               _pdfSkill("Corel Draw", 0.6),
// //               _pdfSkill("Photoshop", 0.6),
// //               _pdfSkill("MS Word", 0.8),
// //               _pdfSkill("MS Excel", 1.0),

// //               pw.SizedBox(height: 20),
// //               _pdfSectionTitle("LANGUAGE"),
// //               _pdfSkill("French", 0.2),
// //               _pdfSkill("English", 0.4),
// //               _pdfSkill("Yoruba", 0.6),

// //               pw.SizedBox(height: 20),
// //               _pdfSectionTitle("HOBBIES"),
// //               _pdfText("Reading, Traveling, Coding"),
// //             ],
// //           ),
// //         ),

// //         // RIGHT SIDE (Content)
// //         pw.Expanded(
// //           child: pw.Container(
// //             padding: pw.EdgeInsets.all(16),
// //             child: pw.Column(
// //               crossAxisAlignment: pw.CrossAxisAlignment.start,
// //               children: [
// //                 pw.Text(
// //                   "SHELAH MARIE",
// //                   style: pw.TextStyle(
// //                     fontSize: 24,
// //                     fontWeight: pw.FontWeight.bold,
// //                     color: PdfColors.indigo,
// //                   ),
// //                 ),
// //                 pw.Text(
// //                   "Web Developer",
// //                   style: pw.TextStyle(fontSize: 14, color: PdfColors.grey800),
// //                 ),
// //                 pw.SizedBox(height: 10),
// //                 pw.Text(
// //                   "Experienced Web Developer with over 5 years of experience in IT. Excellent reputation for resolving problems, improving customer satisfaction, and driving operational improvements.",
// //                   style: pw.TextStyle(fontSize: 10),
// //                 ),
// //                 pw.SizedBox(height: 20),

// //                 _pdfSectionTitle("EXPERIENCE"),
// //                 _pdfExperience(
// //                   "Jan 2020 - Dec 2020",
// //                   "Shacara Technologies - Abuja",
// //                   "Web Developer",
// //                   "Managed documentation, audits, resolved conflicts, and negotiated agreements.",
// //                 ),
// //                 _pdfExperience(
// //                   "Apr 2020 - Jul 2020",
// //                   "Cyber Technologies - Abuja",
// //                   "Designer",
// //                   "Resolved conflicts, created solutions, and managed quality audits.",
// //                 ),

// //                 pw.SizedBox(height: 20),
// //                 _pdfSectionTitle("EDUCATION"),
// //                 _pdfExperience(
// //                   "Jan 2020 - Nov 2020",
// //                   "City Royal Sec",
// //                   "SSCE",
// //                   "",
// //                 ),
// //                 _pdfExperience(
// //                   "Feb 2020 - Dec 2020",
// //                   "Kings College",
// //                   "Master's",
// //                   "",
// //                 ),

// //                 pw.SizedBox(height: 20),
// //                 _pdfSectionTitle("CERTIFICATES"),
// //                 _pdfText("FSLC - Jan 2020"),
// //                 _pdfText("SSLC - Jul 2020"),
// //                 _pdfText("NYSC - Jul 2020"),

// //                 pw.SizedBox(height: 20),
// //                 _pdfSectionTitle("AWARDS"),
// //                 _pdfText("Cisco Tech 2001"),
// //                 _pdfText("Diploma in Networking 2002"),
// //                 _pdfText("Best Staff of the Month 2004"),

// //                 pw.SizedBox(height: 20),
// //                 _pdfSectionTitle("PUBLICATIONS"),
// //                 _pdfText(
// //                   "Published various IT-related research papers on software development and problem-solving strategies.",
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   // ---------- PDF Helper Widgets ----------
// //   pw.Widget _pdfSectionTitle(String title) {
// //     return pw.Padding(
// //       padding: pw.EdgeInsets.symmetric(vertical: 4),
// //       child: pw.Text(
// //         title,
// //         style: pw.TextStyle(
// //           fontWeight: pw.FontWeight.bold,
// //           color: PdfColors.purple,
// //           fontSize: 12,
// //         ),
// //       ),
// //     );
// //   }

// //   pw.Widget _pdfText(String text) {
// //     return pw.Padding(
// //       padding: pw.EdgeInsets.symmetric(vertical: 2),
// //       child: pw.Text(
// //         text,
// //         style: pw.TextStyle(fontSize: 9, color: PdfColors.white),
// //       ),
// //     );
// //   }

// //   pw.Widget _pdfSkill(String skill, double progress) {
// //     return pw.Column(
// //       crossAxisAlignment: pw.CrossAxisAlignment.start,
// //       children: [
// //         pw.Text(
// //           skill,
// //           style: pw.TextStyle(fontSize: 8, color: PdfColors.white),
// //         ),
// //         pw.LinearProgressIndicator(
// //           value: progress,
// //           backgroundColor: PdfColors.grey,
// //           valueColor: PdfColors.blue300,
// //         ),
// //         pw.SizedBox(height: 4),
// //       ],
// //     );
// //   }

// //   pw.Widget _pdfExperience(
// //     String date,
// //     String place,
// //     String role,
// //     String desc,
// //   ) {
// //     return pw.Padding(
// //       padding: pw.EdgeInsets.symmetric(vertical: 4),
// //       child: pw.Column(
// //         crossAxisAlignment: pw.CrossAxisAlignment.start,
// //         children: [
// //           pw.Text(
// //             date,
// //             style: pw.TextStyle(
// //               fontSize: 9,
// //               color: PdfColors.purple,
// //               fontWeight: pw.FontWeight.bold,
// //             ),
// //           ),
// //           pw.Text(
// //             place,
// //             style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
// //           ),
// //           pw.Text(
// //             role,
// //             style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
// //           ),
// //           pw.Text(desc, style: pw.TextStyle(fontSize: 9)),
// //         ],
// //       ),
// //     );
// //   }

// //   // ----------- FLUTTER UI (SAME DESIGN PREVIEW) ------------
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text("Resume"),
// //         actions: [IconButton(icon: Icon(Icons.print), onPressed: _printResume)],
// //       ),
// //       body: Row(
// //         children: [
// //           // LEFT SIDE (UI)
// //           Container(
// //             width: 160,
// //             color: Colors.grey.shade800,
// //             padding: EdgeInsets.all(12),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.center,
// //               children: [
// //                 CircleAvatar(
// //                   radius: 50,
// //                   backgroundImage: AssetImage('images/m.png'),
// //                 ),
// //                 SizedBox(height: 20),
// //                 Text(
// //                   "CONTACT",
// //                   style: TextStyle(
// //                     color: Colors.purple,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //                 ),
// //                 Text("08135331603", style: TextStyle(color: Colors.white)),
// //                 Text(
// //                   "STEPHENCOL@GMAIL.COM",
// //                   style: TextStyle(color: Colors.white),
// //                 ),
// //                 Text(
// //                   "NO 9 LUNGI STREET",
// //                   style: TextStyle(color: Colors.white),
// //                 ),
// //                 Text("12/12/1990", style: TextStyle(color: Colors.white)),
// //                 Text("FEMALE", style: TextStyle(color: Colors.white)),
// //                 Text("SINGLE", style: TextStyle(color: Colors.white)),
// //                 Text("AMERICAN SAMOA", style: TextStyle(color: Colors.white)),
// //                 // ... baqi sections same like PDF
// //               ],
// //             ),
// //           ),

// //           // RIGHT SIDE (UI)
// //           Expanded(
// //             child: Padding(
// //               padding: EdgeInsets.all(16),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     "SHELAH MARIE",
// //                     style: TextStyle(
// //                       fontSize: 22,
// //                       fontWeight: FontWeight.bold,
// //                       color: Colors.indigo,
// //                     ),
// //                   ),
// //                   Text(
// //                     "Web Developer",
// //                     style: TextStyle(fontSize: 14, color: Colors.black54),
// //                   ),
// //                   SizedBox(height: 10),
// //                   Text(
// //                     "Experienced Web Developer with over 5 years of experience in IT...",
// //                   ),
// //                   // ... baqi sections same like PDF
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Pdf5Screen extends StatefulWidget {
  const Pdf5Screen({Key? key}) : super(key: key);

  @override
  State<Pdf5Screen> createState() => _Pdf5ScreenState();
}

class _Pdf5ScreenState extends State<Pdf5Screen> {
  Future<void> _printResume() async {
    final pdf = pw.Document();
    final profileImage = await _loadProfileImage();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(0),
        build: (context) => [_buildPdfLayout(profileImage)],
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

  /// Load Profile Image
  Future<pw.MemoryImage> _loadProfileImage() async {
    final data = await rootBundle.load(
      'images/m.png',
    ); // 👈 اپنی image یہاں دیں
    return pw.MemoryImage(data.buffer.asUint8List());
  }

  /// ---------------- PDF Layout ----------------
  pw.Widget _buildPdfLayout(pw.MemoryImage profileImage) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // LEFT PANEL
        pw.Container(
          width: 180,
          color: PdfColors.grey900,
          padding: const pw.EdgeInsets.all(16),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              pw.ClipRRect(
                horizontalRadius: 12,
                verticalRadius: 12,
                child: pw.Image(
                  profileImage,
                  width: 140,
                  height: 140,
                  fit: pw.BoxFit.contain,
                ),
              ),
              pw.SizedBox(height: 20),
              _pdfSectionTitle("CONTACT"),
              _pdfInfo("📞 08135331603"),
              _pdfInfo("✉️ stephencol@gmail.com"),
              _pdfInfo("📍 No 9 Lungi Street"),
              _pdfInfo("🎂 12/12/1990"),
              _pdfInfo("👩 Female"),
              _pdfInfo("💍 Single"),
              _pdfInfo("🌍 American Samoa"),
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
              _pdfInfo("Reading"),
              _pdfInfo("Traveling"),
              _pdfInfo("Coding"),
            ],
          ),
        ),

        // RIGHT PANEL
        pw.Expanded(
          child: pw.Container(
            padding: const pw.EdgeInsets.all(24),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  "SHELAH MARIE",
                  style: pw.TextStyle(
                    fontSize: 26,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.purple700,
                  ),
                ),
                pw.Text(
                  "Web Developer",
                  style: pw.TextStyle(fontSize: 14, color: PdfColors.grey800),
                ),
                pw.SizedBox(height: 10),
                pw.Text(
                  "Experienced Web Developer with over 5 years of experience in IT. Excellent reputation for resolving problems, improving customer satisfaction, and driving operational improvements.",
                  style: const pw.TextStyle(fontSize: 11),
                ),
                pw.SizedBox(height: 20),
                _pdfSectionTitleRight("EXPERIENCE"),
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
                _pdfSectionTitleRight("EDUCATION"),
                _pdfExperience(
                  "Jan 2020 - Nov 2020",
                  "City Royal Sec",
                  "SSCE",
                  "Completed Senior Secondary School Certificate.",
                ),
                _pdfExperience(
                  "Feb 2020 - Dec 2020",
                  "Kings College",
                  "Master's",
                  "Master's degree with focus on software development.",
                ),
                pw.SizedBox(height: 20),
                _pdfSectionTitleRight("CERTIFICATES"),
                _pdfInfoRight("FSLC - Jan 2020"),
                _pdfInfoRight("SSLC - Jul 2020"),
                _pdfInfoRight("NYSC - Jul 2020"),
                pw.SizedBox(height: 20),
                _pdfSectionTitleRight("AWARDS"),
                _pdfInfoRight("Cisco Tech 2001"),
                _pdfInfoRight("Diploma in Networking 2002"),
                _pdfInfoRight("Best Staff of the Month 2004"),
                pw.SizedBox(height: 20),
                _pdfSectionTitleRight("PUBLICATIONS"),
                _pdfInfoRight(
                  "Published various IT-related research papers on software development and problem-solving strategies.",
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ---------- PDF HELPER ----------
  pw.Widget _pdfSectionTitle(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 6),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontWeight: pw.FontWeight.bold,
          color: PdfColors.purple300,
          fontSize: 12,
        ),
      ),
    );
  }

  pw.Widget _pdfInfo(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 3),
      child: pw.Text(
        text,
        textAlign: pw.TextAlign.center,
        style: const pw.TextStyle(fontSize: 9, color: PdfColors.white),
      ),
    );
  }

  pw.Widget _pdfSkill(String skill, double progress) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          skill,
          style: const pw.TextStyle(fontSize: 8, color: PdfColors.white),
        ),
        pw.LinearProgressIndicator(
          value: progress,
          backgroundColor: PdfColors.grey600,
          valueColor: PdfColors.purple300,
        ),
        pw.SizedBox(height: 4),
      ],
    );
  }

  pw.Widget _pdfSectionTitleRight(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 6),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontWeight: pw.FontWeight.bold,
          color: PdfColors.purple700,
          fontSize: 14,
        ),
      ),
    );
  }

  pw.Widget _pdfExperience(
    String date,
    String place,
    String role,
    String desc,
  ) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            date,
            style: pw.TextStyle(
              fontSize: 10,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.purple,
            ),
          ),
          pw.Text(
            place,
            style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
          ),
          pw.Text(
            role,
            style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
          ),
          pw.Text(desc, style: const pw.TextStyle(fontSize: 9)),
        ],
      ),
    );
  }

  pw.Widget _pdfInfoRight(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 4),
      child: pw.Text(text, style: const pw.TextStyle(fontSize: 10)),
    );
  }

  // ---------------- FLUTTER UI PREVIEW ----------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resume"),
        actions: [
          IconButton(icon: const Icon(Icons.print), onPressed: _printResume),
        ],
      ),
      body: Row(
        children: [
          // LEFT UI
          Container(
            width: 180,
            color: Colors.grey.shade900,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    "assets/m.png",
                    width: 140,
                    height: 140,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "CONTACT",
                  style: TextStyle(
                    color: Colors.purple,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  "08135331603",
                  style: TextStyle(color: Colors.white),
                ),
                const Text(
                  "STEPHENCOL@GMAIL.COM",
                  style: TextStyle(color: Colors.white),
                ),
                const Text(
                  "NO 9 LUNGI STREET",
                  style: TextStyle(color: Colors.white),
                ),
                const Text("12/12/1990", style: TextStyle(color: Colors.white)),
                const Text("FEMALE", style: TextStyle(color: Colors.white)),
                const Text("SINGLE", style: TextStyle(color: Colors.white)),
                const Text(
                  "AMERICAN SAMOA",
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          // RIGHT UI
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "SHELAH MARIE",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                    ),
                  ),
                  Text(
                    "Web Developer",
                    style: TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart' show rootBundle;
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';

// class Pdf5Screen extends StatelessWidget {
//   Future<void> _printResume() async {
//     final pdf = pw.Document();
//     final profileImage = await _loadProfileImage();

//     pdf.addPage(
//       pw.MultiPage(
//         pageFormat: PdfPageFormat.a4,
//         margin: const pw.EdgeInsets.all(16),
//         build: (context) => [_buildPageContent(profileImage)],
//       ),
//     );

//     await Printing.layoutPdf(onLayout: (format) async => pdf.save());
//   }

//   Future<pw.MemoryImage> _loadProfileImage() async {
//     final data = await rootBundle.load('images/m.png'); // apni asset image
//     return pw.MemoryImage(data.buffer.asUint8List());
//   }

//   pw.Widget _buildPageContent(pw.MemoryImage profileImage) {
//     return pw.Row(
//       crossAxisAlignment: pw.CrossAxisAlignment.start,
//       children: [
//         // Left Sidebar
//         pw.Container(
//           width: 160,
//           color: PdfColors.grey800,
//           padding: const pw.EdgeInsets.all(12),
//           child: pw.Column(
//             crossAxisAlignment: pw.CrossAxisAlignment.center,
//             children: [
//               pw.ClipOval(
//                 child: pw.Image(
//                   profileImage,
//                   width: 100,
//                   height: 100,
//                   fit: pw.BoxFit.contain,
//                 ),
//               ),
//               pw.SizedBox(height: 20),
//               _pdfSectionTitle("CONTACT"),
//               _pdfText("08135331603"),
//               _pdfText("STEPHENCOL@GMAIL.COM"),
//               _pdfText("NO 9 LUNGI STREET"),
//               pw.SizedBox(height: 20),
//               _pdfSectionTitle("SKILLS"),
//               _pdfText("Programming"),
//               _pdfText("Designing"),
//               _pdfText("Communication"),
//               pw.SizedBox(height: 20),
//               _pdfSectionTitle("LANGUAGES"),
//               _pdfText("English"),
//               _pdfText("French"),
//             ],
//           ),
//         ),

//         pw.SizedBox(width: 16),

//         // Right Main Content
//         pw.Expanded(
//           child: pw.Column(
//             crossAxisAlignment: pw.CrossAxisAlignment.start,
//             children: [
//               pw.Text(
//                 "SHELAH MARIE",
//                 style: pw.TextStyle(
//                   fontSize: 24,
//                   fontWeight: pw.FontWeight.bold,
//                   color: PdfColors.indigo,
//                 ),
//               ),
//               pw.Text(
//                 "Web Developer",
//                 style: pw.TextStyle(fontSize: 14, color: PdfColors.grey800),
//               ),
//               pw.SizedBox(height: 10),
//               pw.Text(
//                 "Experienced Web Developer with over 5 years of experience in IT. Excellent reputation for resolving problems, improving customer satisfaction, and driving operational improvements.",
//                 style: const pw.TextStyle(fontSize: 10),
//               ),
//               pw.SizedBox(height: 20),

//               _pdfSectionTitle("EXPERIENCE"),
//               _pdfExperience(
//                 "2020 - 2021",
//                 "Shacara Technologies",
//                 "Web Developer",
//                 "Worked on company websites and maintained client projects.",
//               ),
//               _pdfExperience(
//                 "2021 - 2022",
//                 "Cyber Technologies",
//                 "Designer",
//                 "Created web designs and user interfaces for apps.",
//               ),

//               pw.SizedBox(height: 20),
//               _pdfSectionTitle("EDUCATION"),
//               _pdfExperience("2016 - 2020", "Kings College", "BSc in CS", ""),
//               _pdfExperience("2020 - 2022", "City Royal Sec", "Masters", ""),

//               pw.SizedBox(height: 20),
//               _pdfSectionTitle("CERTIFICATES"),
//               _pdfText("FSLC - Jan 2020"),
//               _pdfText("SSLC - Jul 2020"),
//               _pdfText("NYSC - Jul 2020"),

//               pw.SizedBox(height: 20),
//               _pdfSectionTitle("AWARDS"),
//               _pdfText("Cisco Tech 2001"),
//               _pdfText("Diploma in Networking 2002"),
//               _pdfText("Best Staff of the Month 2004"),

//               pw.SizedBox(height: 20),
//               _pdfSectionTitle("PUBLICATIONS"),
//               _pdfText(
//                 "Published various IT-related research papers on software development.",
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   pw.Widget _pdfSectionTitle(String title) {
//     return pw.Padding(
//       padding: const pw.EdgeInsets.symmetric(vertical: 4),
//       child: pw.Text(
//         title,
//         style: pw.TextStyle(
//           fontWeight: pw.FontWeight.bold,
//           color: PdfColors.purple,
//           fontSize: 12,
//         ),
//       ),
//     );
//   }

//   pw.Widget _pdfText(String text) {
//     return pw.Padding(
//       padding: const pw.EdgeInsets.symmetric(vertical: 2),
//       child: pw.Text(
//         text,
//         style: const pw.TextStyle(fontSize: 9, color: PdfColors.white),
//       ),
//     );
//   }

//   pw.Widget _pdfExperience(
//     String date,
//     String place,
//     String role,
//     String desc,
//   ) {
//     return pw.Padding(
//       padding: const pw.EdgeInsets.symmetric(vertical: 4),
//       child: pw.Column(
//         crossAxisAlignment: pw.CrossAxisAlignment.start,
//         children: [
//           pw.Text(
//             "$date | $place",
//             style: pw.TextStyle(
//               fontSize: 10,
//               color: PdfColors.indigo,
//               fontWeight: pw.FontWeight.bold,
//             ),
//           ),
//           pw.Text(
//             role,
//             style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
//           ),
//           pw.Text(desc, style: const pw.TextStyle(fontSize: 9)),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Resume"),
//         actions: [
//           IconButton(icon: const Icon(Icons.print), onPressed: _printResume),
//         ],
//       ),
//       body: const Center(
//         child: Text(
//           "Click print button to generate PDF with multiple pages",
//           style: TextStyle(fontSize: 18),
//         ),
//       ),
//     );
//   }
// }
