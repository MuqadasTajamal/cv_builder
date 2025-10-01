// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart' show rootBundle;
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';

// class Pdf2Screen extends StatelessWidget {
//   Pdf2Screen({super.key});

//   // ------------ Resume Data ------------
//   final String fullName = "Sabastian Fantastic";
//   final String jobTitle = "Portfolio Seller | IBM Watson Customer";
//   final String about =
//       "Technology, data and account management come together to form the essence of my professional life. "
//       "I have worked with many companies over the years to help them scale and succeed. "
//       "I am skilled in data representation, social marketing, training teams and leading professional relationships. "
//       "Being more versatile outside of the business building process, I offer a unique and reliable suitability to clients.";

//   final String contactInfo =
//       "Atlanta GA, USA\n\nSabafant@gmail.com\n\nlinkedin.com/saba\n\n+82-837-5930";

//   final List<String> skills = [
//     "Java",
//     "Business Analytics",
//     "Tableau",
//     "Data Visualization",
//     "Data Analysis",
//     "Digital Marketing",
//     "ETL",
//     "Google AdWords",
//     "Photoshopping",
//   ];

//   final List<Map<String, String>> experience = [
//     {
//       "title": "Account Executive | Watson Supply Chain",
//       "location": "Atlanta, USA",
//       "date": "Jan 2018 _Apr 2020",
//       "desc":
//           "Planned, structured and implemented a new marketing program at IBM for since months. "
//           "Led a team of 12 account managers and 8 new clients in product strategy, which increased efficiency by 40%. "
//           "Delivered the Watson Supply Chain program in Watson AI, which was key in successful project completion. "
//           "Exceeded my annual sales target twice in 2018 and 2019.",
//     },
//     {
//       "title": "Founder | CEO",
//       "location": "MACROSFT IT NETWORKS, Lahore, Pakistan",
//       "date": "Mar 2006 _ Aug 2011",
//       "desc":
//           "Led performance marketing, new business acquisition, team development, and other related functions.",
//     },
//     {
//       "title": "Partner",
//       "location": "TIFTO, Atlanta, Georgia",
//       "date": "Jul 2011 _ Dec 2017",
//       "desc":
//           "Founded, developed and led the company. Managed a team of 40 employees and expanded into 3 new regions. "
//           "Led marketing strategy, key account development and financial planning.",
//     },
//     {
//       "title": "Founder | CEO",
//       "location": "MACROSFT IT NETWORKS, Lahore, Pakistan",
//       "date": "Mar 2006 _ Aug 2011",
//       "desc":
//           "Led performance marketing, new business acquisition, team development, and other related functions.",
//     },
//   ];

//   // ------------ Build PDF Document ------------
//   Future<Uint8List> _buildPdf(PdfPageFormat format) async {
//     final pdf = pw.Document();

//     // ✅ Load asset image for PDF
//     final profileImage = (await rootBundle.load(
//       "images/1.jpg",
//     )).buffer.asUint8List();

//     pdf.addPage(
//       pw.Page(
//         // pageFormat: format,
//         build: (context) {
//           return pw.Row(
//             crossAxisAlignment: pw.CrossAxisAlignment.start,
//             children: [
//               // LEFT SIDE
//               pw.Expanded(
//                 flex: 3,
//                 child: pw.Padding(
//                   padding: const pw.EdgeInsets.all(0),
//                   child: _buildPdfLeft(profileImage), // ✅ pass image
//                 ),
//               ),
//               pw.SizedBox(width: 50),
//               // RIGHT SIDE (Sidebar)
//               pw.Container(
//                 width: 180,
//                 color: PdfColor.fromInt(0xff0C2742),
//                 padding: const pw.EdgeInsets.all(16),
//                 child: _buildPdfRight(),
//               ),
//             ],
//           );
//         },
//       ),
//     );

//     return pdf.save();
//   }

//   // ------------ Flutter UI (Preview) ------------
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Resume"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.print),
//             onPressed: () async {
//               await Printing.layoutPdf(onLayout: _buildPdf);
//             },
//           ),
//         ],
//       ),
//       body: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // LEFT SIDE (same as PDF)
//           Expanded(
//             // flex: 3,
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: _buildUiLeft(),
//             ),
//           ),

//           // RIGHT SIDE (Sidebar)
//           Container(
//             width: 180,
//             color: const Color(0xff0C2742),
//             padding: const EdgeInsets.all(16),
//             child: _buildUiRight(),
//           ),
//         ],
//       ),
//     );
//   }

//   // ------------ PDF Left Column ------------
//   pw.Widget _buildPdfLeft(Uint8List profileImage) {
//     return pw.Column(
//       crossAxisAlignment: pw.CrossAxisAlignment.start,
//       children: [
//         pw.Row(
//           crossAxisAlignment: pw.CrossAxisAlignment.start,
//           children: [
//             pw.Container(
//               width: 60,
//               height: 60,
//               decoration: pw.BoxDecoration(
//                 image: pw.DecorationImage(
//                   image: pw.MemoryImage(profileImage), // ✅ image in PDF
//                   fit: pw.BoxFit.cover,
//                 ),
//                 shape: pw.BoxShape.circle,
//                 color: PdfColors.grey300,
//               ),
//             ),
//             pw.SizedBox(width: 16),
//             pw.Column(
//               crossAxisAlignment: pw.CrossAxisAlignment.start,
//               children: [
//                 pw.Text(
//                   fullName,
//                   style: pw.TextStyle(
//                     fontSize: 20,
//                     fontWeight: pw.FontWeight.bold,
//                   ),
//                 ),
//                 pw.Text(
//                   jobTitle,
//                   style: pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
//                 ),
//               ],
//             ),
//           ],
//         ),
//         pw.SizedBox(height: 16),
//         pw.Text(about, style: pw.TextStyle(fontSize: 10)),
//         pw.SizedBox(height: 20),
//         // ----------- Skills -----------
//         // pw.Column(
//         //   crossAxisAlignment: pw.CrossAxisAlignment.start,
//         //   children: [
//         //     pw.Text(
//         //       "SKILLS & STRENGTHS",
//         //       style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
//         //     ),
//         //     pw.SizedBox(height: 10),
//         //     for (int i = 0; i < skills.length; i += 2)
//         //       pw.Row(
//         //         children: [
//         //           pw.Expanded(
//         //             child: pw.Row(
//         //               children: [
//         //                 pw.Text(". "),
//         //                 pw.Expanded(child: pw.Text(skills[i])),
//         //               ],
//         //             ),
//         //           ),
//         //           if (i + 1 < skills.length)
//         //             pw.Expanded(
//         //               child: pw.Row(
//         //                 children: [
//         //                   pw.Text(". "),
//         //                   pw.Expanded(child: pw.Text(skills[i + 1])),
//         //                 ],
//         //               ),
//         //             ),
//         //         ],
//         //       ),
//         //   ],
//         // ),
//         pw.Column(
//           crossAxisAlignment: pw.CrossAxisAlignment.start,
//           children: [
//             pw.Text(
//               "SKILLS & STRENGTHS",
//               style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
//             ),
//             pw.SizedBox(height: 10),
//             for (int i = 0; i < skills.length; i += 3)
//               pw.Row(
//                 children: [
//                   // First column
//                   pw.Expanded(
//                     child: pw.Row(
//                       children: [
//                         pw.Text(
//                           ". ",
//                           style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
//                         ),
//                         pw.Expanded(child: pw.Text(skills[i])),
//                       ],
//                     ),
//                   ),
//                   // Second column
//                   if (i + 1 < skills.length)
//                     pw.Expanded(
//                       child: pw.Row(
//                         children: [
//                           pw.Text(
//                             ". ",
//                             style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
//                           ),
//                           pw.Expanded(child: pw.Text(skills[i + 1])),
//                         ],
//                       ),
//                     ),
//                   // Third column
//                   if (i + 2 < skills.length)
//                     pw.Expanded(
//                       child: pw.Row(
//                         children: [
//                           pw.Text(
//                             ". ",
//                             style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
//                           ),
//                           pw.Expanded(child: pw.Text(skills[i + 2])),
//                         ],
//                       ),
//                     ),
//                 ],
//               ),
//           ],
//         ),
//         pw.SizedBox(height: 20),
//         pw.Text(
//           "Experience - 13 years",
//           style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
//         ),
//         pw.SizedBox(height: 10),
//         ...experience.map(
//           (exp) => pw.Padding(
//             padding: const pw.EdgeInsets.symmetric(vertical: 0),
//             child: pw.Column(
//               crossAxisAlignment: pw.CrossAxisAlignment.start,
//               children: [
//                 pw.Text(
//                   exp["title"]!,
//                   style: pw.TextStyle(
//                     fontWeight: pw.FontWeight.bold,
//                     fontSize: 12,
//                   ),
//                 ),
//                 pw.Text(
//                   "${exp["location"]} | ${exp["date"]}",
//                   style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
//                 ),
//                 pw.SizedBox(height: 4),
//                 pw.Text(exp["desc"]!, style: pw.TextStyle(fontSize: 9)),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   // ------------ PDF Right Sidebar ------------
//   pw.Widget _buildPdfRight() {
//     return pw.Column(
//       crossAxisAlignment: pw.CrossAxisAlignment.start,
//       children: [
//         pw.Text(
//           "Contact Info",
//           style: pw.TextStyle(
//             fontWeight: pw.FontWeight.bold,
//             color: PdfColors.white,
//           ),
//         ),
//         pw.SizedBox(height: 8),
//         pw.Text(
//           contactInfo,
//           style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
//         ),
//         pw.SizedBox(height: 16),
//         pw.Text(
//           "Education",
//           style: pw.TextStyle(
//             fontWeight: pw.FontWeight.bold,
//             color: PdfColors.white,
//           ),
//         ),
//         pw.SizedBox(height: 10),
//         pw.Text(
//           "Georgia State University",
//           style: pw.TextStyle(
//             color: PdfColors.white,
//             fontSize: 10,
//             fontWeight: pw.FontWeight.bold,
//           ),
//         ),
//         pw.SizedBox(height: 5),
//         pw.Text(
//           "BA in Business (2012)",
//           style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
//         ),
//         pw.SizedBox(height: 10),
//         pw.Text(
//           "Georgia Tech University",
//           style: pw.TextStyle(
//             color: PdfColors.white,
//             fontSize: 10,
//             fontWeight: pw.FontWeight.bold,
//           ),
//         ),
//         pw.SizedBox(height: 5),
//         pw.Text(
//           "MBA (2015)",
//           style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
//         ),
//         pw.SizedBox(height: 16),
//         pw.Text(
//           "Certifications",
//           style: pw.TextStyle(
//             fontWeight: pw.FontWeight.bold,
//             color: PdfColors.white,
//           ),
//         ),
//         pw.SizedBox(height: 10),
//         pw.Text(
//           "Google Analytics",
//           style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
//         ),
//         pw.SizedBox(height: 5),
//         pw.Text(
//           "Google Analytics",
//           style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
//         ),
//         pw.SizedBox(height: 16),
//         pw.Text(
//           "Awards",
//           style: pw.TextStyle(
//             fontWeight: pw.FontWeight.bold,
//             color: PdfColors.white,
//           ),
//         ),
//         pw.SizedBox(height: 10),
//         pw.Text(
//           "Things Right | 2015\n\nAward for Excellence",
//           style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
//         ),
//         pw.SizedBox(height: 16),
//         pw.Text(
//           "portfolio",
//           style: pw.TextStyle(
//             fontWeight: pw.FontWeight.bold,
//             color: PdfColors.white,
//           ),
//         ),
//         pw.SizedBox(height: 10),
//         pw.Text(
//           "Things Right | 2015\n\nAward for Excellence",
//           style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
//         ),
//         pw.SizedBox(height: 16),
//         pw.Text(
//           "Languages",
//           style: pw.TextStyle(
//             fontWeight: pw.FontWeight.bold,
//             color: PdfColors.white,
//           ),
//         ),
//         pw.SizedBox(height: 10),
//         pw.Text(
//           ". English _ Native\n\n. Urdu _ Fluent\n\n. French _ Beginner",
//           style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
//         ),
//         pw.SizedBox(height: 16),
//         pw.Text(
//           "Hobbies",
//           style: pw.TextStyle(
//             fontWeight: pw.FontWeight.bold,
//             color: PdfColors.white,
//           ),
//         ),
//         pw.SizedBox(height: 10),
//         pw.Text(
//           ". Reading\n\n. Running\n\n. Surfing",
//           style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
//         ),
//       ],
//     );
//   }

//   // ------------ Flutter Left Column ------------
//   Widget _buildUiLeft() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               width: 60,
//               height: 60,
//               decoration: const BoxDecoration(
//                 image: DecorationImage(
//                   image: AssetImage("images/1.jpg"), // ✅ UI me asset
//                   fit: BoxFit.cover,
//                 ),
//                 shape: BoxShape.circle,
//                 color: Colors.grey,
//               ),
//             ),
//             const SizedBox(width: 16),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   fullName,
//                   style: const TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 Text(
//                   jobTitle,
//                   style: const TextStyle(fontSize: 12, color: Colors.grey),
//                 ),
//               ],
//             ),
//           ],
//         ),
//         const SizedBox(height: 16),
//         Text(about, style: const TextStyle(fontSize: 10)),
//         const SizedBox(height: 20),
//         const Text(
//           "SKILLS & STRENGTHS",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 10),
//         // Column(
//         //   crossAxisAlignment: CrossAxisAlignment.start,
//         //   children: [
//         //     for (int i = 0; i < skills.length; i += 2)
//         //       Row(
//         //         children: [
//         //           Expanded(
//         //             child: Row(
//         //               children: [
//         //                 const Text(
//         //                   ". ",
//         //                   style: TextStyle(fontWeight: FontWeight.bold),
//         //                 ),
//         //                 Expanded(child: Text(skills[i])),
//         //               ],
//         //             ),
//         //           ),
//         //           if (i + 1 < skills.length)
//         //             Expanded(
//         //               child: Row(
//         //                 children: [
//         //                   const Text(
//         //                     ". ",
//         //                     style: TextStyle(fontWeight: FontWeight.bold),
//         //                   ),
//         //                   Expanded(child: Text(skills[i + 1])),
//         //                 ],
//         //               ),
//         //             ),
//         //         ],
//         //       ),
//         //   ],
//         // ),
//         // _sectionTitle("SKILLS & STRENGTHS"),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             for (int i = 0; i < skills.length; i += 3)
//               Row(
//                 children: [
//                   // First column
//                   Expanded(
//                     child: Row(
//                       children: [
//                         const Text(
//                           "• ",
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         Expanded(child: Text(skills[i])),
//                       ],
//                     ),
//                   ),
//                   // Second column (agar exist kare to)
//                   if (i + 1 < skills.length)
//                     Expanded(
//                       child: Row(
//                         children: [
//                           const Text(
//                             "• ",
//                             style: TextStyle(fontWeight: FontWeight.bold),
//                           ),
//                           Expanded(child: Text(skills[i + 1])),
//                         ],
//                       ),
//                     ),
//                   // Third column (agar exist kare to)
//                   if (i + 2 < skills.length)
//                     Expanded(
//                       child: Row(
//                         children: [
//                           const Text(
//                             "• ",
//                             style: TextStyle(fontWeight: FontWeight.bold),
//                           ),
//                           Expanded(child: Text(skills[i + 2])),
//                         ],
//                       ),
//                     ),
//                 ],
//               ),
//           ],
//         ),
//         const SizedBox(height: 20),
//         const Text(
//           "Experience - 13 years",
//           style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 10),
//         ...experience.map(
//           (exp) => Padding(
//             padding: const EdgeInsets.symmetric(vertical: 8.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   exp["title"]!,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 12,
//                   ),
//                 ),
//                 Text(
//                   "${exp["location"]} | ${exp["date"]}",
//                   style: const TextStyle(fontSize: 10, color: Colors.grey),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(exp["desc"]!, style: const TextStyle(fontSize: 9)),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   // ------------ Flutter Right Sidebar ------------
//   Widget _buildUiRight() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: const [
//         Text(
//           "Contact Info",
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//             fontSize: 20,
//           ),
//         ),
//         SizedBox(height: 8),
//         Text(
//           "Atlanta GA, USA\nSabafant@gmail.com\nlinkedin.com/saba\n+82-837-5930",
//           style: TextStyle(color: Colors.white, fontSize: 10),
//         ),
//         SizedBox(height: 16),
//         Text(
//           "Education",
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//         Text(
//           "Georgia State University\nBA in Business (2012)",
//           style: TextStyle(color: Colors.white, fontSize: 10),
//         ),
//         SizedBox(height: 6),
//         Text(
//           "Georgia Tech University\nMBA (2015)",
//           style: TextStyle(color: Colors.white, fontSize: 10),
//         ),
//         SizedBox(height: 16),
//         Text(
//           "Certifications",
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//         Text(
//           "Google Analytics",
//           style: TextStyle(color: Colors.white, fontSize: 10),
//         ),
//         SizedBox(height: 16),
//         Text(
//           "Awards",
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//         Text(
//           "Things Right | 2015\nAward for Excellence",
//           style: TextStyle(color: Colors.white, fontSize: 10),
//         ),
//         SizedBox(height: 16),
//         Text(
//           "Languages",
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//         Text(
//           "English _ Native\nUrdu _ Fluent\nFrench _ Beginner",
//           style: TextStyle(color: Colors.white, fontSize: 10),
//         ),
//         SizedBox(height: 16),
//         Text(
//           "Hobbies",
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//         Text(
//           "Reading\nRunning\nSurfing",
//           style: TextStyle(color: Colors.white, fontSize: 10),
//         ),
//       ],
//     );
//   }
// }

import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Pdf2Screen extends StatelessWidget {
  Pdf2Screen({super.key});

  // ------------ Resume Data ------------
  final String fullName = "Sabastian Fantastic";
  final String jobTitle = "Portfolio Seller | IBM Watson Customer";
  final String about =
      "Technology, data and account management come together to form the essence of my professional life. "
      "I have worked with many companies over the years to help them scale and succeed. "
      "I am skilled in data representation, social marketing, training teams and leading professional relationships. "
      "Being more versatile outside of the business building process, I offer a unique and reliable suitability to clients.";

  final String contactInfo =
      "Atlanta GA, USA\n\nSabafant@gmail.com\n\nlinkedin.com/saba\n\n+82-837-5930";

  final List<String> skills = [
    "Java",
    "Business Analytics",
    "Tableau",
    "Data Visualization",
    "Data Analysis",
    "Digital Marketing",
    "ETL",
    "Google AdWords",
    "Photoshopping",
  ];

  final List<Map<String, String>> experience = [
    {
      "title": "Account Executive | Watson Supply Chain",
      "location": "Atlanta, USA",
      "date": "Jan 2018 _Apr 2020",
      "desc":
          "Planned, structured and implemented a new marketing program at IBM for since months. "
          "Led a team of 12 account managers and 8 new clients in product strategy, which increased efficiency by 40%. "
          "Delivered the Watson Supply Chain program in Watson AI, which was key in successful project completion. "
          "Exceeded my annual sales target twice in 2018 and 2019.",
    },
    {
      "title": "Founder | CEO",
      "location": "MACROSFT IT NETWORKS, Lahore, Pakistan",
      "date": "Mar 2006 _ Aug 2011",
      "desc":
          "Led performance marketing, new business acquisition, team development, and other related functions.",
    },
    {
      "title": "Account Executive | Watson Supply Chain",
      "location": "Atlanta, USA",
      "date": "Jan 2018 _Apr 2020",
      "desc":
          "Planned, structured and implemented a new marketing program at IBM for since months. "
          "Led a team of 12 account managers and 8 new clients in product strategy, which increased efficiency by 40%. "
          "Delivered the Watson Supply Chain program in Watson AI, which was key in successful project completion. "
          "Exceeded my annual sales target twice in 2018 and 2019.",
    },
    {
      "title": "Partner",
      "location": "TIFTO, Atlanta, Georgia",
      "date": "Jul 2011 _ Dec 2017",
      "desc":
          "Founded, developed and led the company. Managed a team of 40 employees and expanded into 3 new regions. "
          "Led marketing strategy, key account development and financial planning.",
    },
    {
      "title": "Founder | CEO",
      "location": "MACROSFT IT NETWORKS, Lahore, Pakistan",
      "date": "Mar 2006 _ Aug 2011",
      "desc":
          "Led performance marketing, new business acquisition, team development, and other related functions.",
    },
  ];

  // ------------ Build PDF Document ------------
  Future<Uint8List> _buildPdf(PdfPageFormat format) async {
    final pdf = pw.Document();

    // ✅ Load asset image for PDF
    final profileImage = (await rootBundle.load(
      "images/1.jpg",
    )).buffer.asUint8List();

    pdf.addPage(
      pw.MultiPage(
        // ✅ CHANGED (was pw.Page)
        pageFormat: format,
        margin: const pw.EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 25,
        ), // ✅ CHANGED (reduced margins)
        build: (context) => [
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // LEFT SIDE
              pw.Expanded(
                flex: 3,
                child: pw.Padding(
                  padding: const pw.EdgeInsets.all(10),
                  child: _buildPdfLeft(profileImage), // ✅ pass image
                ),
              ),
              pw.SizedBox(width: 30), // ✅ CHANGED (was 50)
              // RIGHT SIDE (Sidebar)
              pw.Expanded(
                flex: 1,
                child: pw.Container(
                  width: 180,
                  color: PdfColor.fromInt(0xff0C2742),
                  padding: const pw.EdgeInsets.all(12), // ✅ CHANGED (was 16)
                  child: _buildPdfRight(),
                ),
              ),

              pw.Container(
                height: 2,
                // width: double.infinity,
                color: PdfColor.fromHex("#6A6F73"),
              ),
            ],
          ),
        ],
      ),
    );

    return pdf.save();
  }

  // ------------ Flutter UI (Preview) ------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resume"),
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () async {
              await Printing.layoutPdf(onLayout: _buildPdf);
            },
          ),
        ],
      ),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // LEFT SIDE (same as PDF)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: _buildUiLeft(),
            ),
          ),

          // RIGHT SIDE (Sidebar)
          Container(
            width: 180,
            color: const Color(0xff0C2742),
            padding: const EdgeInsets.all(16),
            child: _buildUiRight(),
          ),
        ],
      ),
    );
  }

  // ------------ PDF Left Column ------------
  pw.Widget _buildPdfLeft(Uint8List profileImage) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Container(
              width: 60,
              height: 60,
              decoration: pw.BoxDecoration(
                image: pw.DecorationImage(
                  image: pw.MemoryImage(profileImage), // ✅ image in PDF
                  fit: pw.BoxFit.cover,
                ),
                shape: pw.BoxShape.circle,
                color: PdfColors.grey300,
              ),
            ),
            pw.SizedBox(width: 16),
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  fullName,
                  style: pw.TextStyle(
                    fontSize: 20,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  jobTitle,
                  style: pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
                ),
              ],
            ),
          ],
        ),
        pw.SizedBox(height: 16),
        pw.Text(
          about,
          style: pw.TextStyle(fontSize: 10, color: PdfColor.fromHex("#6A6F73")),
        ),

        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.SizedBox(height: 20),

            pw.Container(
              height: 2,
              width: double.infinity,
              // color: PdfColors.white,
              color: PdfColor.fromHex("#6A6F73"),
            ),
            pw.SizedBox(height: 20),

            pw.Text(
              "SKILLS & STRENGTHS",
              style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 10),

            for (int i = 0; i < skills.length; i += 3)
              pw.Row(
                children: [
                  // First column
                  pw.Expanded(
                    child: pw.Row(
                      children: [
                        pw.Text(
                          ". ",
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                        ),
                        pw.Expanded(child: pw.Text(skills[i])),
                      ],
                    ),
                  ),

                  // Second column
                  if (i + 1 < skills.length)
                    pw.Expanded(
                      child: pw.Row(
                        children: [
                          pw.Text(
                            ". ",
                            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                          ),
                          pw.Expanded(child: pw.Text(skills[i + 1])),
                        ],
                      ),
                    ),

                  // Third column
                  if (i + 2 < skills.length)
                    pw.Expanded(
                      child: pw.Row(
                        children: [
                          pw.Text(
                            ". ",
                            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                          ),
                          pw.Expanded(child: pw.Text(skills[i + 2])),
                        ],
                      ),
                    ),
                ],
              ),
          ],
        ),

        pw.SizedBox(height: 20),

        pw.Container(
          height: 2,
          width: double.infinity,
          // color: PdfColors.white,
          color: PdfColor.fromHex("#6A6F73"),
        ),
        pw.SizedBox(height: 20),

        pw.Text(
          "Experience - 13 years",
          style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 10),
        ...experience.map(
          (exp) => pw.Padding(
            padding: const pw.EdgeInsets.symmetric(vertical: 0),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.SizedBox(height: 10),

                pw.Text(
                  exp["title"]!,
                  style: pw.TextStyle(
                    fontWeight: pw.FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                pw.SizedBox(height: 5),

                pw.Text(
                  "${exp["location"]} | ${exp["date"]}",
                  style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                ),
                pw.SizedBox(height: 7),
                pw.Text(exp["desc"]!, style: pw.TextStyle(fontSize: 9)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ------------ PDF Right Sidebar ------------
  pw.Widget _buildPdfRight() {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          "Contact Info",
          style: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.white,
          ),
        ),
        pw.SizedBox(height: 8),
        pw.Text(
          contactInfo,
          style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
        ),
        pw.SizedBox(height: 16),
        pw.Text(
          "Education",
          style: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.white,
          ),
        ),
        pw.SizedBox(height: 10),

        pw.Text(
          "Georgia State University",
          style: pw.TextStyle(
            color: PdfColors.white,
            fontSize: 10,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 5),

        pw.Text(
          "BA in Business (2012)",
          style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
        ),
        pw.SizedBox(height: 10),
        pw.Text(
          "Georgia Tech University",
          style: pw.TextStyle(
            color: PdfColors.white,
            fontSize: 10,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 5),

        pw.Text(
          "MBA (2015)",
          style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
        ),
        pw.SizedBox(height: 16),
        pw.Text(
          "Certifications",
          style: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.white,
          ),
        ),
        pw.SizedBox(height: 10),

        pw.Text(
          "Google Analytics",
          style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
        ),
        pw.SizedBox(height: 5),

        pw.Text(
          "Google Analytics",
          style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
        ),
        pw.SizedBox(height: 16),
        pw.Text(
          "Awards",
          style: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.white,
          ),
        ),
        pw.SizedBox(height: 10),
        pw.Text(
          "Things Right | 2015\n\nAward for Excellence",
          style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
        ),
        pw.SizedBox(height: 16),
        pw.Text(
          "portfolio",
          style: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.white,
          ),
        ),
        pw.SizedBox(height: 10),
        pw.Text(
          "Things Right | 2015\n\nAward for Excellence",
          style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
        ),
        pw.SizedBox(height: 16),

        pw.Text(
          "Languages",
          style: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.white,
          ),
        ),
        pw.SizedBox(height: 10),

        pw.Text(
          ". English _ Native\n\n. Urdu _ Fluent\n\n. French _ Beginner",
          style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
        ),
        pw.SizedBox(height: 16),
        pw.Text(
          "Hobbies",
          style: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.white,
          ),
        ),
        pw.SizedBox(height: 10),

        pw.Text(
          ". Reading\n\n. Running\n\n. Surfing",
          style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
        ),
      ],
    );
  }

  // ------------ Flutter Left Column ------------
  Widget _buildUiLeft() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("images/1.jpg"),
                    fit: BoxFit.cover,
                  ),
                  shape: BoxShape.circle,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    fullName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    jobTitle,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(about, style: const TextStyle(fontSize: 10)),
          const SizedBox(height: 20),
          Container(height: 2, width: double.infinity, color: Colors.black),
          const SizedBox(height: 20),

          const Text(
            "SKILLS & STRENGTHS",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (int i = 0; i < skills.length; i += 3)
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          const Text(
                            "• ",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Expanded(child: Text(skills[i])),
                        ],
                      ),
                    ),
                    if (i + 1 < skills.length)
                      Expanded(
                        child: Row(
                          children: [
                            const Text(
                              "• ",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Expanded(child: Text(skills[i + 1])),
                          ],
                        ),
                      ),
                    if (i + 2 < skills.length)
                      Expanded(
                        child: Row(
                          children: [
                            const Text(
                              "• ",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Expanded(child: Text(skills[i + 2])),
                          ],
                        ),
                      ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 20),
          Container(height: 2, width: double.infinity, color: Colors.black),
          const SizedBox(height: 20),

          const Text(
            "Experience - 13 years",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...experience.map(
            (exp) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    exp["title"]!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    "${exp["location"]} | ${exp["date"]}",
                    style: const TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                  const SizedBox(height: 4),
                  Text(exp["desc"]!, style: const TextStyle(fontSize: 9)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ------------ Flutter Right Sidebar ------------
  Widget _buildUiRight() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          "Contact Info",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        SizedBox(height: 8),
        Text(
          "Atlanta GA, USA\nSabafant@gmail.com\nlinkedin.com/saba\n+82-837-5930",
          style: TextStyle(color: Colors.white, fontSize: 10),
        ),
        SizedBox(height: 16),
        Text(
          "Education",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Text(
          "Georgia State University\nBA in Business (2012)",
          style: TextStyle(color: Colors.white, fontSize: 10),
        ),
        SizedBox(height: 6),
        Text(
          "Georgia Tech University\nMBA (2015)",
          style: TextStyle(color: Colors.white, fontSize: 10),
        ),
        SizedBox(height: 16),
        Text(
          "Certifications",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Text(
          "Google Analytics",
          style: TextStyle(color: Colors.white, fontSize: 10),
        ),
        SizedBox(height: 16),
        Text(
          "Awards",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Text(
          "Things Right | 2015\nAward for Excellence",
          style: TextStyle(color: Colors.white, fontSize: 10),
        ),
        SizedBox(height: 16),
        Text(
          "Languages",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Text(
          "English _ Native\nUrdu _ Fluent\nFrench _ Beginner",
          style: TextStyle(color: Colors.white, fontSize: 10),
        ),
        SizedBox(height: 16),
        Text(
          "Hobbies",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Text(
          "Reading\nRunning\nSurfing",
          style: TextStyle(color: Colors.white, fontSize: 10),
        ),
      ],
    );
  }
}
