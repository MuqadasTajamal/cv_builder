// // // // // // // // // // // // // // // // import 'dart:typed_data';
// // // // // // // // // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // // // // // // // // import 'package:flutter/services.dart' show rootBundle;
// // // // // // // // // // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // // // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // // // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // // // // // // // // // class ResumeScreen extends StatelessWidget {
// // // // // // // // // // // // // // // //   ResumeScreen({super.key});

// // // // // // // // // // // // // // // //   // ----------------- Data from screenshot -----------------
// // // // // // // // // // // // // // // //   final String fullName = "Kent Fantastic";
// // // // // // // // // // // // // // // //   final String subtitle = "Portfolio Seller | IBM Watson";
// // // // // // // // // // // // // // // //   final String location = "Atlanta GA, USA";
// // // // // // // // // // // // // // // //   final String email = "KentF@gmail.com";
// // // // // // // // // // // // // // // //   final String phone = "678-847-5309";
// // // // // // // // // // // // // // // //   final String summary =
// // // // // // // // // // // // // // // //       "Technology, data and account management come together to form the essence of my professional life. I've worked with many companies over the years to help them realize and achieve their needs for BI and data solutions while excelling at creating long lasting professional relationships. Having been on the technical side of the business building products, I offer a unique perspective and reliability to clients.";

// // // // // // // // // // // // // // // //   final List<String> skills = [
// // // // // // // // // // // // // // // //     ".Net",
// // // // // // // // // // // // // // // //     "Business Analysis",
// // // // // // // // // // // // // // // //     "Business Development",
// // // // // // // // // // // // // // // //     "Data Analytics",
// // // // // // // // // // // // // // // //     "Data Visualization",
// // // // // // // // // // // // // // // //     "Data Analysis",
// // // // // // // // // // // // // // // //     "Digital Experience",
// // // // // // // // // // // // // // // //     "Digital Marketing",
// // // // // // // // // // // // // // // //     "ETL",
// // // // // // // // // // // // // // // //     "Finance",
// // // // // // // // // // // // // // // //     "Google AdWords",
// // // // // // // // // // // // // // // //     "Philosophizing",
// // // // // // // // // // // // // // // //     "PowerPoint",
// // // // // // // // // // // // // // // //     "Product Management",
// // // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // // //   final List<Map<String, dynamic>> experiences = [
// // // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // // //       "title": "Account Executive",
// // // // // // // // // // // // // // // //       "company": "WATSON CUSTOMER ENGAGEMENT / IBM - Atlanta, USA",
// // // // // // // // // // // // // // // //       "period": "Jan 2018 - Apr 2020",
// // // // // // // // // // // // // // // //       "bullets": [
// // // // // // // // // // // // // // // //         "After going through a rigorous leadership and sales training program at IBM for nine months, I joined the Watson Customer Engagement team.",
// // // // // // // // // // // // // // // //         "Executed on my quota each year for 2.5 years.",
// // // // // // // // // // // // // // // //         "Appointed as a mentor for new leaders.",
// // // // // // // // // // // // // // // //         "Sold SAAS solutions into accounts with no footprint.",
// // // // // // // // // // // // // // // //         "Came up with ideas and innovative solutions widely adopted by others in the entire brand.",
// // // // // // // // // // // // // // // //         "Identified as an innovator and put on a leadership track.",
// // // // // // // // // // // // // // // //       ],
// // // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // // //       "title": "Partner",
// // // // // // // // // // // // // // // //       "company": "TECHNOSOFT CONSULTING - Atlanta, Georgia",
// // // // // // // // // // // // // // // //       "period": "Dec 2013 - Present",
// // // // // // // // // // // // // // // //       "bullets": [
// // // // // // // // // // // // // // // //         "Technosoft is an offshore and onsite software development and recruitment company.",
// // // // // // // // // // // // // // // //         "Handled offshore development team, financials, client relations, and recruitment.",
// // // // // // // // // // // // // // // //         "Worked with various high responsibility clients to handle recruitment for teams and set up HR extensions.",
// // // // // // // // // // // // // // // //         "Made sure our financial responsibilities to our end-customers were met on time.",
// // // // // // // // // // // // // // // //       ],
// // // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // // //       "title": "HR Executive / HR Officer / Human Resource Officer",
// // // // // // // // // // // // // // // //       "company": "MACROSOFT NETWORKS - Lahore, Pakistan",
// // // // // // // // // // // // // // // //       "period": "Mar 2006 - Aug 2011",
// // // // // // // // // // // // // // // //       "bullets": [
// // // // // // // // // // // // // // // //         "Did performance evaluation, raise discussion, financial operations, and other related functions.",
// // // // // // // // // // // // // // // //       ],
// // // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // // //   final List<String> education = [
// // // // // // // // // // // // // // // //     "Georgia State University — Masters, Art Education (2012) 4.0 GPA",
// // // // // // // // // // // // // // // //     "Georgia Tech University — BA Education (2010) 3.4 GPA",
// // // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // // //   final List<String> certifications = ["Google Analytics", "Google AdWords"];
// // // // // // // // // // // // // // // //   final List<String> portfolio = ["www.allcmedia.biz", "bit.ly/3e7cfls"];
// // // // // // // // // // // // // // // //   final List<String> languages = [
// // // // // // // // // // // // // // // //     "English - Native",
// // // // // // // // // // // // // // // //     "Urdu - Fluent",
// // // // // // // // // // // // // // // //     "Hindi - Beginner",
// // // // // // // // // // // // // // // //     "Punjabi - Beginner",
// // // // // // // // // // // // // // // //     "Arabic - Beginner",
// // // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // // //   // ----------------- PDF Generation -----------------
// // // // // // // // // // // // // // // //   Future<Uint8List> _generatePdf(PdfPageFormat format) async {
// // // // // // // // // // // // // // // //     final doc = pw.Document();

// // // // // // // // // // // // // // // //     Uint8List profileBytes = (await rootBundle.load(
// // // // // // // // // // // // // // // //       'images/m.png',
// // // // // // // // // // // // // // // //     )).buffer.asUint8List();
// // // // // // // // // // // // // // // //     final pw.MemoryImage profileImage = pw.MemoryImage(profileBytes);

// // // // // // // // // // // // // // // //     pw.Widget buildLeftColumn() {
// // // // // // // // // // // // // // // //       return pw.Column(
// // // // // // // // // // // // // // // //         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //         children: [
// // // // // // // // // // // // // // // //           pw.Row(
// // // // // // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.center,
// // // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // // //               pw.Container(
// // // // // // // // // // // // // // // //                 width: 56,
// // // // // // // // // // // // // // // //                 height: 56,
// // // // // // // // // // // // // // // //                 decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // // //                   shape: pw.BoxShape.circle,
// // // // // // // // // // // // // // // //                   image: pw.DecorationImage(
// // // // // // // // // // // // // // // //                     image: profileImage,
// // // // // // // // // // // // // // // //                     fit: pw.BoxFit.cover,
// // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // //               pw.SizedBox(width: 12),
// // // // // // // // // // // // // // // //               pw.Column(
// // // // // // // // // // // // // // // //                 crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // // // // //                   pw.Text(
// // // // // // // // // // // // // // // //                     fullName,
// // // // // // // // // // // // // // // //                     style: pw.TextStyle(
// // // // // // // // // // // // // // // //                       fontSize: 18,
// // // // // // // // // // // // // // // //                       fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // //                   pw.Text(
// // // // // // // // // // // // // // // //                     subtitle,
// // // // // // // // // // // // // // // //                     style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
// // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // //                 ],
// // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // // //           pw.SizedBox(height: 12),

// // // // // // // // // // // // // // // //           pw.Container(
// // // // // // // // // // // // // // // //             width: double.infinity,
// // // // // // // // // // // // // // // //             padding: pw.EdgeInsets.all(10),
// // // // // // // // // // // // // // // //             color: PdfColors.red800,
// // // // // // // // // // // // // // // //             child: pw.Text(
// // // // // // // // // // // // // // // //               summary,
// // // // // // // // // // // // // // // //               style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
// // // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // // //           pw.SizedBox(height: 14),

// // // // // // // // // // // // // // // //           pw.Row(
// // // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // // //               pw.Container(
// // // // // // // // // // // // // // // //                 width: 14,
// // // // // // // // // // // // // // // //                 height: 14,
// // // // // // // // // // // // // // // //                 decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // // //                   color: PdfColors.grey300,
// // // // // // // // // // // // // // // //                   borderRadius: pw.BorderRadius.circular(3),
// // // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // //               pw.SizedBox(width: 8),
// // // // // // // // // // // // // // // //               pw.Text(
// // // // // // // // // // // // // // // //                 "Skills & Strengths",
// // // // // // // // // // // // // // // //                 style: pw.TextStyle(
// // // // // // // // // // // // // // // //                   fontSize: 12,
// // // // // // // // // // // // // // // //                   fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // // //           pw.SizedBox(height: 8),

// // // // // // // // // // // // // // // //           pw.Wrap(
// // // // // // // // // // // // // // // //             spacing: 10,
// // // // // // // // // // // // // // // //             runSpacing: 4,
// // // // // // // // // // // // // // // //             children: skills
// // // // // // // // // // // // // // // //                 .map(
// // // // // // // // // // // // // // // //                   (s) => pw.Container(
// // // // // // // // // // // // // // // //                     width: 120,
// // // // // // // // // // // // // // // //                     child: pw.Row(
// // // // // // // // // // // // // // // //                       crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                       children: [
// // // // // // // // // // // // // // // //                         pw.Container(
// // // // // // // // // // // // // // // //                           width: 4,
// // // // // // // // // // // // // // // //                           height: 4,
// // // // // // // // // // // // // // // //                           decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // // //                             color: PdfColors.red800,
// // // // // // // // // // // // // // // //                             shape: pw.BoxShape.circle,
// // // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // // //                         pw.SizedBox(width: 6),
// // // // // // // // // // // // // // // //                         pw.Expanded(
// // // // // // // // // // // // // // // //                           child: pw.Text(s, style: pw.TextStyle(fontSize: 9)),
// // // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // // //                       ],
// // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // //                 )
// // // // // // // // // // // // // // // //                 .toList(),
// // // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // // //           pw.SizedBox(height: 18),

// // // // // // // // // // // // // // // //           pw.Container(height: 1, color: PdfColors.grey300),
// // // // // // // // // // // // // // // //           pw.SizedBox(height: 10),

// // // // // // // // // // // // // // // //           pw.Row(
// // // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // // //               pw.Container(
// // // // // // // // // // // // // // // //                 width: 14,
// // // // // // // // // // // // // // // //                 height: 14,
// // // // // // // // // // // // // // // //                 decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // // //                   color: PdfColors.grey300,
// // // // // // // // // // // // // // // //                   borderRadius: pw.BorderRadius.circular(3),
// // // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // //               pw.SizedBox(width: 8),
// // // // // // // // // // // // // // // //               pw.Text(
// // // // // // // // // // // // // // // //                 "Experience - 13 years",
// // // // // // // // // // // // // // // //                 style: pw.TextStyle(
// // // // // // // // // // // // // // // //                   fontSize: 14,
// // // // // // // // // // // // // // // //                   fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // // //           pw.SizedBox(height: 8),

// // // // // // // // // // // // // // // //           for (var job in experiences) ...[
// // // // // // // // // // // // // // // //             pw.Text(
// // // // // // // // // // // // // // // //               job['title'],
// // // // // // // // // // // // // // // //               style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 11),
// // // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // // //             pw.Text(
// // // // // // // // // // // // // // // //               "${job['company']} | ${job['period']}",
// // // // // // // // // // // // // // // //               style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
// // // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // // //             pw.SizedBox(height: 4),
// // // // // // // // // // // // // // // //             for (var b in job['bullets'])
// // // // // // // // // // // // // // // //               pw.Bullet(text: b, style: pw.TextStyle(fontSize: 9)),
// // // // // // // // // // // // // // // //             pw.SizedBox(height: 10),
// // // // // // // // // // // // // // // //           ],
// // // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // // //       );
// // // // // // // // // // // // // // // //     }

// // // // // // // // // // // // // // // //     pw.Widget buildRightColumn() {
// // // // // // // // // // // // // // // //       pw.Widget section(String title, List<String> items) {
// // // // // // // // // // // // // // // //         return pw.Padding(
// // // // // // // // // // // // // // // //           padding: pw.EdgeInsets.only(bottom: 8),
// // // // // // // // // // // // // // // //           child: pw.Column(
// // // // // // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // // //               pw.Text(
// // // // // // // // // // // // // // // //                 title,
// // // // // // // // // // // // // // // //                 style: pw.TextStyle(
// // // // // // // // // // // // // // // //                   fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // // //                   fontSize: 11,
// // // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // //               pw.SizedBox(height: 6),
// // // // // // // // // // // // // // // //               for (var it in items)
// // // // // // // // // // // // // // // //                 pw.Text(it, style: pw.TextStyle(fontSize: 9)),
// // // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // // //         );
// // // // // // // // // // // // // // // //       }

// // // // // // // // // // // // // // // //       return pw.Column(
// // // // // // // // // // // // // // // //         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //         children: [
// // // // // // // // // // // // // // // //           pw.Container(
// // // // // // // // // // // // // // // //             padding: pw.EdgeInsets.all(8),
// // // // // // // // // // // // // // // //             decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // // //               border: pw.Border.all(color: PdfColors.red800, width: 1.5),
// // // // // // // // // // // // // // // //               borderRadius: pw.BorderRadius.circular(4),
// // // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // // //             child: pw.Column(
// // // // // // // // // // // // // // // //               crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //               children: [
// // // // // // // // // // // // // // // //                 pw.Text(
// // // // // // // // // // // // // // // //                   "Contact Info",
// // // // // // // // // // // // // // // //                   style: pw.TextStyle(
// // // // // // // // // // // // // // // //                     fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // // //                     fontSize: 11,
// // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // // //                 pw.SizedBox(height: 8),
// // // // // // // // // // // // // // // //                 pw.Text(location, style: pw.TextStyle(fontSize: 9)),
// // // // // // // // // // // // // // // //                 pw.Text(email, style: pw.TextStyle(fontSize: 9)),
// // // // // // // // // // // // // // // //                 pw.Text(phone, style: pw.TextStyle(fontSize: 9)),
// // // // // // // // // // // // // // // //               ],
// // // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // // //           pw.SizedBox(height: 12),

// // // // // // // // // // // // // // // //           section("Education", education),
// // // // // // // // // // // // // // // //           section("Certifications", certifications),
// // // // // // // // // // // // // // // //           section("Portfolio / Website", portfolio),
// // // // // // // // // // // // // // // //           section("Languages", languages),
// // // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // // //       );
// // // // // // // // // // // // // // // //     }

// // // // // // // // // // // // // // // //     doc.addPage(
// // // // // // // // // // // // // // // //       pw.Page(
// // // // // // // // // // // // // // // //         pageFormat: PdfPageFormat.a4,
// // // // // // // // // // // // // // // //         margin: pw.EdgeInsets.all(24),
// // // // // // // // // // // // // // // //         build: (pw.Context context) {
// // // // // // // // // // // // // // // //           return pw.Row(
// // // // // // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // // //               pw.Expanded(flex: 3, child: buildLeftColumn()),
// // // // // // // // // // // // // // // //               pw.SizedBox(width: 18),
// // // // // // // // // // // // // // // //               pw.Expanded(flex: 1, child: buildRightColumn()),
// // // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // // //           );
// // // // // // // // // // // // // // // //         },
// // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // //     );

// // // // // // // // // // // // // // // //     return doc.save();
// // // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // // //   // ----------------- Flutter UI -----------------
// // // // // // // // // // // // // // // //   @override
// // // // // // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // // // // // //     final Color primaryRed = const Color(0xFF9B1E2B);

// // // // // // // // // // // // // // // //     return Scaffold(
// // // // // // // // // // // // // // // //       appBar: AppBar(
// // // // // // // // // // // // // // // //         title: const Text("Resume"),
// // // // // // // // // // // // // // // //         actions: [
// // // // // // // // // // // // // // // //           IconButton(
// // // // // // // // // // // // // // // //             icon: const Icon(Icons.print),
// // // // // // // // // // // // // // // //             onPressed: () async {
// // // // // // // // // // // // // // // //               await Printing.layoutPdf(
// // // // // // // // // // // // // // // //                 onLayout: (PdfPageFormat format) async =>
// // // // // // // // // // // // // // // //                     await _generatePdf(format),
// // // // // // // // // // // // // // // //               );
// // // // // // // // // // // // // // // //             },
// // // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // // //         backgroundColor: primaryRed,
// // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // //       body: const Center(
// // // // // // // // // // // // // // // //         child: Text("Kent Fantastic Resume Preview Coming Soon..."),
// // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // // //   }
// // // // // // // // // // // // // // // // }

// // // // // // // // // // // // // // // import 'dart:typed_data';
// // // // // // // // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // // // // // // // import 'package:flutter/services.dart' show rootBundle;
// // // // // // // // // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // // // // // // // // class ResumeScreen extends StatelessWidget {
// // // // // // // // // // // // // // //   ResumeScreen({super.key});

// // // // // // // // // // // // // // //   // ----------------- Data (you can modify these) -----------------
// // // // // // // // // // // // // // //   final String fullName = "Mary Fantastic";
// // // // // // // // // // // // // // //   final String subtitle = "Portfolio Seller | IBM Watson Customer";
// // // // // // // // // // // // // // //   final String location = "Atlanta GA, USA";
// // // // // // // // // // // // // // //   final String email = "MaryF@gmail.com";
// // // // // // // // // // // // // // //   final String phone = "678-697-5309";
// // // // // // // // // // // // // // //   final String summary =
// // // // // // // // // // // // // // //       "Technology, data and account management come together to form the essence of my professional life. I've worked with many companies to help them realize and achieve their needs for BI and data solutions while excelling at creating long lasting professional relationships. Having been on the technical side of the business building products, I offer a unique perspective and reliability to clients.";

// // // // // // // // // // // // // // //   final List<String> skills = [
// // // // // // // // // // // // // // //     ".Net",
// // // // // // // // // // // // // // //     "Business Analysis",
// // // // // // // // // // // // // // //     "Business Development",
// // // // // // // // // // // // // // //     "Data Analytics",
// // // // // // // // // // // // // // //     "Data Visualization",
// // // // // // // // // // // // // // //     "Data Analysis",
// // // // // // // // // // // // // // //     "Digital Experience",
// // // // // // // // // // // // // // //     "Digital Marketing",
// // // // // // // // // // // // // // //     "ETL",
// // // // // // // // // // // // // // //     "Finance",
// // // // // // // // // // // // // // //     "Google AdWords",
// // // // // // // // // // // // // // //     "Photoshopping",
// // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // //   final List<Map<String, dynamic>> experiences = [
// // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // //       "title": "Account Executive | Watson Supply Chain",
// // // // // // // // // // // // // // //       "company": "IBM - Atlanta, USA",
// // // // // // // // // // // // // // //       "period": "Jan 2018 - Apr 2020",
// // // // // // // // // // // // // // //       "bullets": [
// // // // // // // // // // // // // // //         "After going through a rigorous leadership and sales training program at IBM for nine months, I joined the Watson Customer Engagement team.",
// // // // // // // // // // // // // // //         "Exceeded my quota and kept key accounts.",
// // // // // // // // // // // // // // //         "Built long lasting relationships with clients and increased customer satisfaction by improving processes.",
// // // // // // // // // // // // // // //         "Saved significant costs by optimizing the delivery process.",
// // // // // // // // // // // // // // //       ],
// // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // //       "title": "Partner",
// // // // // // // // // // // // // // //       "company": "TITO - Atlanta, Georgia",
// // // // // // // // // // // // // // //       "period": "Aug 2011 - Dec 2017",
// // // // // // // // // // // // // // //       "bullets": [
// // // // // // // // // // // // // // //         "Co-founded software development and recruiting company.",
// // // // // // // // // // // // // // //         "Managed accounts & product direction.",
// // // // // // // // // // // // // // //       ],
// // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // //       "title": "Founder | CEO",
// // // // // // // // // // // // // // //       "company": "MACROSOFT NETWORKS - Lahore, Pakistan",
// // // // // // // // // // // // // // //       "period": "Mar 2006 - Aug 2011",
// // // // // // // // // // // // // // //       "bullets": [
// // // // // // // // // // // // // // //         "Led performance evaluation, client relations and financial operations.",
// // // // // // // // // // // // // // //       ],
// // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // //       "title": "Sales Rep",
// // // // // // // // // // // // // // //       "company": "IBM - Williamsburg, Virginia",
// // // // // // // // // // // // // // //       "period": "Mar 2003 - Mar 2006",
// // // // // // // // // // // // // // //       "bullets": ["Sold software packages to Fortune 500 companies worldwide."],
// // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // //   final List<String> education = [
// // // // // // // // // // // // // // //     "Georgia State University — MBA / Masters, Art Education (2012) 4.0 GPA",
// // // // // // // // // // // // // // //     "Georgia Tech University — BA Education (2010) 3.4 GPA",
// // // // // // // // // // // // // // //   ];
// // // // // // // // // // // // // // //   final List<String> certifications = ["Google Analytics", "Google AdWords"];
// // // // // // // // // // // // // // //   final List<String> awards = ["Thinking Right: 2015", "Chairman’s: 2010"];
// // // // // // // // // // // // // // //   final List<String> portfolio = ["www.website.com", "bit.ly/website"];
// // // // // // // // // // // // // // //   final List<String> languages = [
// // // // // // // // // // // // // // //     "English - Native",
// // // // // // // // // // // // // // //     "Urdu - Fluent",
// // // // // // // // // // // // // // //     "Arabic - Beginner",
// // // // // // // // // // // // // // //   ];
// // // // // // // // // // // // // // //   final List<String> hobbies = ["Bowling", "Running", "Surfing"];

// // // // // // // // // // // // // // //   // ----------------- PDF Generation -----------------
// // // // // // // // // // // // // // //   Future<Uint8List> _generatePdf(PdfPageFormat format) async {
// // // // // // // // // // // // // // //     final doc = pw.Document();

// // // // // // // // // // // // // // //     // load profile image from assets (make sure assets/profile.jpg exists)
// // // // // // // // // // // // // // //     Uint8List profileBytes = (await rootBundle.load(
// // // // // // // // // // // // // // //       'images/m.png',
// // // // // // // // // // // // // // //     )).buffer.asUint8List();
// // // // // // // // // // // // // // //     final pw.MemoryImage profileImage = pw.MemoryImage(profileBytes);

// // // // // // // // // // // // // // //     // helper builders for PDF that mirror the Flutter layout
// // // // // // // // // // // // // // //     pw.Widget buildLeftColumn() {
// // // // // // // // // // // // // // //       return pw.Column(
// // // // // // // // // // // // // // //         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //         children: [
// // // // // // // // // // // // // // //           // Name row inside left column (profile image + name)
// // // // // // // // // // // // // // //           pw.Row(
// // // // // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.center,
// // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // //               pw.Container(
// // // // // // // // // // // // // // //                 width: 56,
// // // // // // // // // // // // // // //                 height: 56,
// // // // // // // // // // // // // // //                 decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // //                   shape: pw.BoxShape.circle,
// // // // // // // // // // // // // // //                   image: pw.DecorationImage(
// // // // // // // // // // // // // // //                     image: profileImage,
// // // // // // // // // // // // // // //                     fit: pw.BoxFit.cover,
// // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //               pw.SizedBox(width: 12),
// // // // // // // // // // // // // // //               pw.Column(
// // // // // // // // // // // // // // //                 crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // // // //                   pw.Text(
// // // // // // // // // // // // // // //                     fullName,
// // // // // // // // // // // // // // //                     style: pw.TextStyle(
// // // // // // // // // // // // // // //                       fontSize: 18,
// // // // // // // // // // // // // // //                       fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // //                   pw.Text(
// // // // // // // // // // // // // // //                     subtitle,
// // // // // // // // // // // // // // //                     style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
// // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // //                 ],
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //           pw.SizedBox(height: 12),

// // // // // // // // // // // // // // //           // Summary / red bar (matches screenshot style)
// // // // // // // // // // // // // // //           pw.Container(
// // // // // // // // // // // // // // //             width: double.infinity,
// // // // // // // // // // // // // // //             padding: pw.EdgeInsets.all(10),
// // // // // // // // // // // // // // //             color: PdfColors.red800,
// // // // // // // // // // // // // // //             child: pw.Text(
// // // // // // // // // // // // // // //               summary,
// // // // // // // // // // // // // // //               style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
// // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // //           ),

// // // // // // // // // // // // // // //           pw.SizedBox(height: 14),

// // // // // // // // // // // // // // //           // Skills heading
// // // // // // // // // // // // // // //           pw.Row(
// // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // //               pw.Container(
// // // // // // // // // // // // // // //                 width: 14,
// // // // // // // // // // // // // // //                 height: 14,
// // // // // // // // // // // // // // //                 decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // //                   color: PdfColors.grey300,
// // // // // // // // // // // // // // //                   borderRadius: pw.BorderRadius.circular(3),
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //               pw.SizedBox(width: 8),
// // // // // // // // // // // // // // //               pw.Text(
// // // // // // // // // // // // // // //                 "Skills & Strengths",
// // // // // // // // // // // // // // //                 style: pw.TextStyle(
// // // // // // // // // // // // // // //                   fontSize: 12,
// // // // // // // // // // // // // // //                   fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //           pw.SizedBox(height: 8),

// // // // // // // // // // // // // // //           // Skills grid (3 columns)
// // // // // // // // // // // // // // //           pw.Wrap(
// // // // // // // // // // // // // // //             spacing: 10,
// // // // // // // // // // // // // // //             runSpacing: 4,
// // // // // // // // // // // // // // //             children: skills
// // // // // // // // // // // // // // //                 .map(
// // // // // // // // // // // // // // //                   (s) => pw.Container(
// // // // // // // // // // // // // // //                     width: 120,
// // // // // // // // // // // // // // //                     child: pw.Row(
// // // // // // // // // // // // // // //                       crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                       children: [
// // // // // // // // // // // // // // //                         pw.Container(
// // // // // // // // // // // // // // //                           width: 4,
// // // // // // // // // // // // // // //                           height: 4,
// // // // // // // // // // // // // // //                           decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // //                             color: PdfColors.red800,
// // // // // // // // // // // // // // //                             shape: pw.BoxShape.circle,
// // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // //                         pw.SizedBox(width: 6),
// // // // // // // // // // // // // // //                         pw.Expanded(
// // // // // // // // // // // // // // //                           child: pw.Text(s, style: pw.TextStyle(fontSize: 9)),
// // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // //                       ],
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // //                 )
// // // // // // // // // // // // // // //                 .toList(),
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //           pw.SizedBox(height: 18),

// // // // // // // // // // // // // // //           // Divider
// // // // // // // // // // // // // // //           pw.Container(height: 1, color: PdfColors.grey300),
// // // // // // // // // // // // // // //           pw.SizedBox(height: 10),

// // // // // // // // // // // // // // //           // Experience header
// // // // // // // // // // // // // // //           pw.Row(
// // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // //               pw.Container(
// // // // // // // // // // // // // // //                 width: 14,
// // // // // // // // // // // // // // //                 height: 14,
// // // // // // // // // // // // // // //                 decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // //                   color: PdfColors.grey300,
// // // // // // // // // // // // // // //                   borderRadius: pw.BorderRadius.circular(3),
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //               pw.SizedBox(width: 8),
// // // // // // // // // // // // // // //               pw.Text(
// // // // // // // // // // // // // // //                 "Experience - 13 years",
// // // // // // // // // // // // // // //                 style: pw.TextStyle(
// // // // // // // // // // // // // // //                   fontSize: 14,
// // // // // // // // // // // // // // //                   fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //           pw.SizedBox(height: 8),

// // // // // // // // // // // // // // //           // Jobs (each with bullets)
// // // // // // // // // // // // // // //           for (var job in experiences) ...[
// // // // // // // // // // // // // // //             pw.Text(
// // // // // // // // // // // // // // //               job['title'],
// // // // // // // // // // // // // // //               style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 11),
// // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // //             pw.Text(
// // // // // // // // // // // // // // //               "${job['company']} | ${job['period']}",
// // // // // // // // // // // // // // //               style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
// // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // //             pw.SizedBox(height: 4),
// // // // // // // // // // // // // // //             for (var b in job['bullets'])
// // // // // // // // // // // // // // //               pw.Bullet(text: b, style: pw.TextStyle(fontSize: 9)),
// // // // // // // // // // // // // // //             pw.SizedBox(height: 10),
// // // // // // // // // // // // // // //           ],
// // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // //       );
// // // // // // // // // // // // // // //     }

// // // // // // // // // // // // // // //     pw.Widget buildRightColumn() {
// // // // // // // // // // // // // // //       pw.Widget section(String title, List<String> items) {
// // // // // // // // // // // // // // //         return pw.Padding(
// // // // // // // // // // // // // // //           padding: pw.EdgeInsets.only(bottom: 8),
// // // // // // // // // // // // // // //           child: pw.Column(
// // // // // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // //               pw.Text(
// // // // // // // // // // // // // // //                 title,
// // // // // // // // // // // // // // //                 style: pw.TextStyle(
// // // // // // // // // // // // // // //                   fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                   fontSize: 11,
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //               pw.SizedBox(height: 6),
// // // // // // // // // // // // // // //               for (var it in items)
// // // // // // // // // // // // // // //                 pw.Text(it, style: pw.TextStyle(fontSize: 9)),
// // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //         );
// // // // // // // // // // // // // // //       }

// // // // // // // // // // // // // // //       return pw.Column(
// // // // // // // // // // // // // // //         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //         children: [
// // // // // // // // // // // // // // //           // Contact card (top right)
// // // // // // // // // // // // // // //           pw.Container(
// // // // // // // // // // // // // // //             padding: pw.EdgeInsets.all(8),
// // // // // // // // // // // // // // //             decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // //               border: pw.Border.all(color: PdfColors.red800, width: 1.5),
// // // // // // // // // // // // // // //               borderRadius: pw.BorderRadius.circular(4),
// // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // //             child: pw.Column(
// // // // // // // // // // // // // // //               crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //               children: [
// // // // // // // // // // // // // // //                 pw.Text(
// // // // // // // // // // // // // // //                   "Contact Info",
// // // // // // // // // // // // // // //                   style: pw.TextStyle(
// // // // // // // // // // // // // // //                     fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                     fontSize: 11,
// // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //                 pw.SizedBox(height: 8),
// // // // // // // // // // // // // // //                 pw.Text(location, style: pw.TextStyle(fontSize: 9)),
// // // // // // // // // // // // // // //                 pw.Text(email, style: pw.TextStyle(fontSize: 9)),
// // // // // // // // // // // // // // //                 pw.Text(phone, style: pw.TextStyle(fontSize: 9)),
// // // // // // // // // // // // // // //               ],
// // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //           pw.SizedBox(height: 12),

// // // // // // // // // // // // // // //           section("Education", education),
// // // // // // // // // // // // // // //           section("Certifications", certifications),
// // // // // // // // // // // // // // //           section("Awards", awards),
// // // // // // // // // // // // // // //           section("Portfolio / Website", portfolio),
// // // // // // // // // // // // // // //           section("Languages", languages),
// // // // // // // // // // // // // // //           section("Hobbies", hobbies),
// // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // //       );
// // // // // // // // // // // // // // //     }

// // // // // // // // // // // // // // //     doc.addPage(
// // // // // // // // // // // // // // //       pw.Page(
// // // // // // // // // // // // // // //         pageFormat: PdfPageFormat.a4,
// // // // // // // // // // // // // // //         margin: pw.EdgeInsets.all(24),
// // // // // // // // // // // // // // //         build: (pw.Context context) {
// // // // // // // // // // // // // // //           return pw.Row(
// // // // // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // //               // Left (main) column
// // // // // // // // // // // // // // //               pw.Expanded(flex: 3, child: buildLeftColumn()),
// // // // // // // // // // // // // // //               pw.SizedBox(width: 18),
// // // // // // // // // // // // // // //               // Right (sidebar)
// // // // // // // // // // // // // // //               pw.Expanded(flex: 1, child: buildRightColumn()),
// // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // //           );
// // // // // // // // // // // // // // //         },
// // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // //     );

// // // // // // // // // // // // // // //     return doc.save();
// // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // //   // ----------------- Flutter UI -----------------
// // // // // // // // // // // // // // //   @override
// // // // // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // // // // //     final Color primaryRed = const Color(0xFF9B1E2B);

// // // // // // // // // // // // // // //     Widget profileHeader(BuildContext ctx) {
// // // // // // // // // // // // // // //       return Row(
// // // // // // // // // // // // // // //         crossAxisAlignment: CrossAxisAlignment.center,
// // // // // // // // // // // // // // //         children: [
// // // // // // // // // // // // // // //           // profile image
// // // // // // // // // // // // // // //           Container(
// // // // // // // // // // // // // // //             width: 64,
// // // // // // // // // // // // // // //             height: 64,
// // // // // // // // // // // // // // //             decoration: BoxDecoration(
// // // // // // // // // // // // // // //               shape: BoxShape.circle,
// // // // // // // // // // // // // // //               image: const DecorationImage(
// // // // // // // // // // // // // // //                 image: AssetImage('images/m.png'),
// // // // // // // // // // // // // // //                 fit: BoxFit.cover,
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //           const SizedBox(width: 12),
// // // // // // // // // // // // // // //           // name + subtitle
// // // // // // // // // // // // // // //           Column(
// // // // // // // // // // // // // // //             crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // //               Text(
// // // // // // // // // // // // // // //                 fullName,
// // // // // // // // // // // // // // //                 style: const TextStyle(
// // // // // // // // // // // // // // //                   fontSize: 20,
// // // // // // // // // // // // // // //                   fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // //                   color: Color(0xffAA2C37),
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //               const SizedBox(height: 4),
// // // // // // // // // // // // // // //               Text(subtitle, style: TextStyle(color: Colors.grey[700])),
// // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // //       );
// // // // // // // // // // // // // // //     }

// // // // // // // // // // // // // // //     Widget contactCard() {
// // // // // // // // // // // // // // //       return Container(
// // // // // // // // // // // // // // //         padding: const EdgeInsets.all(10),
// // // // // // // // // // // // // // //         decoration: BoxDecoration(
// // // // // // // // // // // // // // //           // border: Border.all(color: primaryRed, width: 1.5),
// // // // // // // // // // // // // // //           borderRadius: BorderRadius.circular(6),
// // // // // // // // // // // // // // //         ),
// // // // // // // // // // // // // // //         child: Column(
// // // // // // // // // // // // // // //           crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // //           children: [
// // // // // // // // // // // // // // //             Text(
// // // // // // // // // // // // // // //               "Contact Info",
// // // // // // // // // // // // // // //               style: const TextStyle(
// // // // // // // // // // // // // // //                 fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // //                 color: Color(0xffAA2C37),
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // //             const SizedBox(height: 8),
// // // // // // // // // // // // // // //             Text(location),
// // // // // // // // // // // // // // //             Text(email),
// // // // // // // // // // // // // // //             Text(phone),
// // // // // // // // // // // // // // //           ],
// // // // // // // // // // // // // // //         ),
// // // // // // // // // // // // // // //       );
// // // // // // // // // // // // // // //     }

// // // // // // // // // // // // // // //     Widget skillGrid() {
// // // // // // // // // // // // // // //       // make 3 columns by splitting list into chunks
// // // // // // // // // // // // // // //       List<Widget> chips = skills.map((s) {
// // // // // // // // // // // // // // //         return Row(
// // // // // // // // // // // // // // //           crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // //           children: [
// // // // // // // // // // // // // // //             Container(
// // // // // // // // // // // // // // //               width: 6,
// // // // // // // // // // // // // // //               height: 6,
// // // // // // // // // // // // // // //               decoration: BoxDecoration(
// // // // // // // // // // // // // // //                 color: primaryRed,
// // // // // // // // // // // // // // //                 shape: BoxShape.circle,
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // //             const SizedBox(width: 8),
// // // // // // // // // // // // // // //             Expanded(child: Text(s)),
// // // // // // // // // // // // // // //           ],
// // // // // // // // // // // // // // //         );
// // // // // // // // // // // // // // //       }).toList();

// // // // // // // // // // // // // // //       return Wrap(
// // // // // // // // // // // // // // //         spacing: 12,
// // // // // // // // // // // // // // //         runSpacing: 6,
// // // // // // // // // // // // // // //         children: chips.map((w) => SizedBox(width: 140, child: w)).toList(),
// // // // // // // // // // // // // // //       );
// // // // // // // // // // // // // // //     }

// // // // // // // // // // // // // // //     Widget leftColumn() {
// // // // // // // // // // // // // // //       return Column(
// // // // // // // // // // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // //         children: [
// // // // // // // // // // // // // // //           profileHeader(context),
// // // // // // // // // // // // // // //           const SizedBox(height: 12),
// // // // // // // // // // // // // // //           // summary red box
// // // // // // // // // // // // // // //           Container(
// // // // // // // // // // // // // // //             width: double.infinity,
// // // // // // // // // // // // // // //             padding: const EdgeInsets.all(12),
// // // // // // // // // // // // // // //             color: primaryRed,
// // // // // // // // // // // // // // //             child: Text(summary, style: const TextStyle(color: Colors.white)),
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //           const SizedBox(height: 14),
// // // // // // // // // // // // // // //           Row(
// // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // //               Container(
// // // // // // // // // // // // // // //                 width: 14,
// // // // // // // // // // // // // // //                 height: 14,
// // // // // // // // // // // // // // //                 decoration: BoxDecoration(
// // // // // // // // // // // // // // //                   color: Colors.grey[300],
// // // // // // // // // // // // // // //                   borderRadius: BorderRadius.circular(3),
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //               const SizedBox(width: 8),
// // // // // // // // // // // // // // //               const Text(
// // // // // // // // // // // // // // //                 "Skills & Strengths",
// // // // // // // // // // // // // // //                 style: TextStyle(
// // // // // // // // // // // // // // //                   fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // //                   fontSize: 16,
// // // // // // // // // // // // // // //                   color: Color(0xffAA2C37),
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //           const SizedBox(height: 8),
// // // // // // // // // // // // // // //           skillGrid(),
// // // // // // // // // // // // // // //           const SizedBox(height: 18),
// // // // // // // // // // // // // // //           Divider(color: Colors.grey[300]),
// // // // // // // // // // // // // // //           const SizedBox(height: 10),
// // // // // // // // // // // // // // //           Row(
// // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // //               Container(
// // // // // // // // // // // // // // //                 width: 14,
// // // // // // // // // // // // // // //                 height: 14,
// // // // // // // // // // // // // // //                 decoration: BoxDecoration(
// // // // // // // // // // // // // // //                   color: Colors.grey[300],
// // // // // // // // // // // // // // //                   borderRadius: BorderRadius.circular(3),
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //               const SizedBox(width: 8),
// // // // // // // // // // // // // // //               const Text(
// // // // // // // // // // // // // // //                 "Experience - 13 years",
// // // // // // // // // // // // // // //                 style: TextStyle(
// // // // // // // // // // // // // // //                   fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // //                   fontSize: 18,
// // // // // // // // // // // // // // //                   color: Color(0xffAA2C37),
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //           const SizedBox(height: 10),
// // // // // // // // // // // // // // //           // experience list
// // // // // // // // // // // // // // //           for (var job in experiences) ...[
// // // // // // // // // // // // // // //             Text(
// // // // // // // // // // // // // // //               job['title'],
// // // // // // // // // // // // // // //               style: TextStyle(
// // // // // // // // // // // // // // //                 color: Color(0xffAA2C37),
// // // // // // // // // // // // // // //                 fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // //             const SizedBox(height: 4),
// // // // // // // // // // // // // // //             Text(
// // // // // // // // // // // // // // //               "${job['company']} | ${job['period']}",
// // // // // // // // // // // // // // //               style: TextStyle(color: Colors.grey[700]),
// // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // //             const SizedBox(height: 6),
// // // // // // // // // // // // // // //             for (var b in job['bullets']) Text("• $b"),
// // // // // // // // // // // // // // //             const SizedBox(height: 12),
// // // // // // // // // // // // // // //           ],
// // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // //       );
// // // // // // // // // // // // // // //     }

// // // // // // // // // // // // // // //     Widget rightColumn() {
// // // // // // // // // // // // // // //       Widget section(String title, List<String> items) {
// // // // // // // // // // // // // // //         return Padding(
// // // // // // // // // // // // // // //           padding: const EdgeInsets.only(bottom: 12),
// // // // // // // // // // // // // // //           child: Column(
// // // // // // // // // // // // // // //             crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // //               Text(
// // // // // // // // // // // // // // //                 title,
// // // // // // // // // // // // // // //                 style: const TextStyle(
// // // // // // // // // // // // // // //                   fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // //                   color: Color(0xffAA2C37),
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //               const SizedBox(height: 6),
// // // // // // // // // // // // // // //               for (var it in items) Text(it),
// // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //         );
// // // // // // // // // // // // // // //       }

// // // // // // // // // // // // // // //       return Column(
// // // // // // // // // // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // //         children: [
// // // // // // // // // // // // // // //           contactCard(),
// // // // // // // // // // // // // // //           const SizedBox(height: 12),
// // // // // // // // // // // // // // //           section("Education", education),
// // // // // // // // // // // // // // //           section("Certifications", certifications),
// // // // // // // // // // // // // // //           section("Awards", awards),
// // // // // // // // // // // // // // //           section("Portfolio / Website", portfolio),
// // // // // // // // // // // // // // //           section("Languages", languages),
// // // // // // // // // // // // // // //           section("Hobbies", hobbies),
// // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // //       );
// // // // // // // // // // // // // // //     }

// // // // // // // // // // // // // // //     return Scaffold(
// // // // // // // // // // // // // // //       appBar: AppBar(
// // // // // // // // // // // // // // //         title: const Text("Resume"),
// // // // // // // // // // // // // // //         actions: [
// // // // // // // // // // // // // // //           IconButton(
// // // // // // // // // // // // // // //             icon: const Icon(Icons.print),
// // // // // // // // // // // // // // //             onPressed: () async {
// // // // // // // // // // // // // // //               await Printing.layoutPdf(
// // // // // // // // // // // // // // //                 onLayout: (PdfPageFormat format) async =>
// // // // // // // // // // // // // // //                     await _generatePdf(format),
// // // // // // // // // // // // // // //               );
// // // // // // // // // // // // // // //             },
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // //         backgroundColor: primaryRed,
// // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // //       body: Padding(
// // // // // // // // // // // // // // //         padding: const EdgeInsets.all(18),
// // // // // // // // // // // // // // //         child: Row(
// // // // // // // // // // // // // // //           crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // //           children: [
// // // // // // // // // // // // // // //             // left wide column
// // // // // // // // // // // // // // //             Expanded(
// // // // // // // // // // // // // // //               flex: 3,
// // // // // // // // // // // // // // //               child: SingleChildScrollView(child: leftColumn()),
// // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // //             const SizedBox(width: 18),
// // // // // // // // // // // // // // //             // right sidebar
// // // // // // // // // // // // // // //             Expanded(
// // // // // // // // // // // // // // //               flex: 1,
// // // // // // // // // // // // // // //               child: SingleChildScrollView(child: rightColumn()),
// // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // //           ],
// // // // // // // // // // // // // // //         ),
// // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // //   }
// // // // // // // // // // // // // // // }
// // // // // // // // // // // // // // // // import 'dart:typed_data';
// // // // // // // // // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // // // // // // // // import 'package:flutter/services.dart' show rootBundle;
// // // // // // // // // // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // // // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // // // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // // // // // // // // // class ResumeScreen extends StatelessWidget {
// // // // // // // // // // // // // // // //   ResumeScreen({super.key});

// // // // // // // // // // // // // // // //   // ---------------- Data ----------------
// // // // // // // // // // // // // // // //   final String fullName = "Kent Fantastic";
// // // // // // // // // // // // // // // //   final String jobTitle = "Portfolio Seller | IBM Watson";
// // // // // // // // // // // // // // // //   final String summary =
// // // // // // // // // // // // // // // //       "Technology, data and account management come together to form the essence of my professional life. "
// // // // // // // // // // // // // // // //       "I’ve worked with many companies over the years to help them realize and achieve their needs for BI and data solutions while excelling at creating long lasting professional relationships. "
// // // // // // // // // // // // // // // //       "Having been on the technical side of the business building products, I offer a unique perspective and reliability to clients.";

// // // // // // // // // // // // // // // //   // Skills
// // // // // // // // // // // // // // // //   final List<String> skills = [
// // // // // // // // // // // // // // // //     ".Net",
// // // // // // // // // // // // // // // //     "Business Analysis",
// // // // // // // // // // // // // // // //     "Business Development",
// // // // // // // // // // // // // // // //     "Data Analysis",
// // // // // // // // // // // // // // // //     "Data Visualization",
// // // // // // // // // // // // // // // //     "Digital Experience",
// // // // // // // // // // // // // // // //     "Digital Marketing",
// // // // // // // // // // // // // // // //     "ETL",
// // // // // // // // // // // // // // // //     "Finance",
// // // // // // // // // // // // // // // //     "Google Ad Words",
// // // // // // // // // // // // // // // //     "Philosophizing",
// // // // // // // // // // // // // // // //     "PowerPoint",
// // // // // // // // // // // // // // // //     "Product Management",
// // // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // // //   // Experience
// // // // // // // // // // // // // // // //   final List<Map<String, String>> experiences = [
// // // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // // //       "title": "Account Executive",
// // // // // // // // // // // // // // // //       "company": "WATSON CUSTOMER ENGAGEMENT / IBM - Atlanta, USA",
// // // // // // // // // // // // // // // //       "duration": "Jan 2018 – Apr 2020",
// // // // // // // // // // // // // // // //       "details":
// // // // // // // // // // // // // // // //           "After going through a rigorous leadership and sales training program at IBM for 6 months, I joined the Watson Customer Engagement Division. "
// // // // // // // // // // // // // // // //           "I was tasked with helping IBM customers progress in digital sales and marketing with data-driven solutions. "
// // // // // // // // // // // // // // // //           "Some key accomplishments included:\n"
// // // // // // // // // // // // // // // //           "• Exceeded my annual revenue target by over 40%.\n"
// // // // // // // // // // // // // // // //           "• Appointed as a mentor for new employees.\n"
// // // // // // // // // // // // // // // //           "• Sold 4M across multiple sectors with no footprints.\n"
// // // // // // // // // // // // // // // //           "• Came up with an innovative and bold idea later adopted company-wide.\n"
// // // // // // // // // // // // // // // //           "• Ranked as an innovator and top 4 in leadership track.",
// // // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // // //       "title": "Partner",
// // // // // // // // // // // // // // // //       "company": "TECHNOSOFT CONSULTING – Atlanta, Georgia",
// // // // // // // // // // // // // // // //       "duration": "Dec 2013 – Present",
// // // // // // // // // // // // // // // //       "details":
// // // // // // // // // // // // // // // //           "My work focused on IT consulting, software development and recruitment. "
// // // // // // // // // // // // // // // //           "In my day-to-day role I engaged with senior management across industries, working with key hires, recruitment campaigns and advising companies on strategic hiring decisions.",
// // // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // // //       "title": "HR Executive / HR Officer / Human Resource Officer",
// // // // // // // // // // // // // // // //       "company": "MICROSOFT | NETWORKS – Lahore, Pakistan",
// // // // // // // // // // // // // // // //       "duration": "Mar 2006 – Aug 2011",
// // // // // // // // // // // // // // // //       "details":
// // // // // // // // // // // // // // // //           "Performed employee evaluation, data discussion, financial operations, and other related functions.",
// // // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // // //   // Education
// // // // // // // // // // // // // // // //   final List<Map<String, String>> education = [
// // // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // // //       "school": "Georgia State University",
// // // // // // // // // // // // // // // //       "degree": "Atlanta / Masters of Education (2012)",
// // // // // // // // // // // // // // // //       "gpa": "4.0 GPA",
// // // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // // //       "school": "Georgia Tech University",
// // // // // // // // // // // // // // // //       "degree": "Art Education (2010)",
// // // // // // // // // // // // // // // //       "gpa": "4.0 GPA",
// // // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // // //   // Certifications
// // // // // // // // // // // // // // // //   final List<String> certifications = ["Google Analytics", "Google AdWords"];

// // // // // // // // // // // // // // // //   // Languages
// // // // // // // // // // // // // // // //   final List<String> languages = [
// // // // // // // // // // // // // // // //     "English – Native",
// // // // // // // // // // // // // // // //     "Urdu – Native",
// // // // // // // // // // // // // // // //     "Hindi – Native",
// // // // // // // // // // // // // // // //     "Arabic – Beginner",
// // // // // // // // // // // // // // // //     "Bengali – Beginner",
// // // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // // //   // ---------------- Flutter UI ----------------
// // // // // // // // // // // // // // // //   @override
// // // // // // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // // // // // //     return Scaffold(
// // // // // // // // // // // // // // // //       appBar: AppBar(
// // // // // // // // // // // // // // // //         title: const Text("Resume"),
// // // // // // // // // // // // // // // //         actions: [
// // // // // // // // // // // // // // // //           IconButton(icon: const Icon(Icons.print), onPressed: _generatePdf),
// // // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // //       body: Row(
// // // // // // // // // // // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //         children: [
// // // // // // // // // // // // // // // //           // Left side
// // // // // // // // // // // // // // // //           Expanded(
// // // // // // // // // // // // // // // //             flex: 2,
// // // // // // // // // // // // // // // //             child: Padding(
// // // // // // // // // // // // // // // //               padding: const EdgeInsets.all(16),
// // // // // // // // // // // // // // // //               child: ListView(
// // // // // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // // // // //                   Row(
// // // // // // // // // // // // // // // //                     children: [
// // // // // // // // // // // // // // // //                       CircleAvatar(
// // // // // // // // // // // // // // // //                         radius: 40,
// // // // // // // // // // // // // // // //                         backgroundImage: AssetImage("images/m.png"),
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                       const SizedBox(width: 16),
// // // // // // // // // // // // // // // //                       Column(
// // // // // // // // // // // // // // // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                         children: [
// // // // // // // // // // // // // // // //                           Text(
// // // // // // // // // // // // // // // //                             fullName,
// // // // // // // // // // // // // // // //                             style: const TextStyle(
// // // // // // // // // // // // // // // //                               fontSize: 20,
// // // // // // // // // // // // // // // //                               fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // // //                           Text(
// // // // // // // // // // // // // // // //                             jobTitle,
// // // // // // // // // // // // // // // //                             style: const TextStyle(color: Colors.red),
// // // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // // //                         ],
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                     ],
// // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // // // // // //                   Text(summary, textAlign: TextAlign.justify),
// // // // // // // // // // // // // // // //                   const SizedBox(height: 24),
// // // // // // // // // // // // // // // //                   _sectionTitle("Skills & Strengths"),
// // // // // // // // // // // // // // // //                   Wrap(
// // // // // // // // // // // // // // // //                     spacing: 8,
// // // // // // // // // // // // // // // //                     runSpacing: 4,
// // // // // // // // // // // // // // // //                     children: skills.map((s) => Chip(label: Text(s))).toList(),
// // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // //                   const SizedBox(height: 24),
// // // // // // // // // // // // // // // //                   _sectionTitle("Experience - 13 years"),
// // // // // // // // // // // // // // // //                   for (var exp in experiences) ...[
// // // // // // // // // // // // // // // //                     Text(
// // // // // // // // // // // // // // // //                       exp["title"]!,
// // // // // // // // // // // // // // // //                       style: const TextStyle(
// // // // // // // // // // // // // // // //                         fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // // //                         fontSize: 16,
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // //                     Text(
// // // // // // // // // // // // // // // //                       "${exp["company"]} | ${exp["duration"]}",
// // // // // // // // // // // // // // // //                       style: const TextStyle(color: Colors.grey),
// // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // //                     const SizedBox(height: 8),
// // // // // // // // // // // // // // // //                     Text(exp["details"]!),
// // // // // // // // // // // // // // // //                     const SizedBox(height: 16),
// // // // // // // // // // // // // // // //                   ],
// // // // // // // // // // // // // // // //                 ],
// // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // // //           ),

// // // // // // // // // // // // // // // //           // Right side
// // // // // // // // // // // // // // // //           Expanded(
// // // // // // // // // // // // // // // //             flex: 1,
// // // // // // // // // // // // // // // //             child: Container(
// // // // // // // // // // // // // // // //               color: Colors.grey.shade100,
// // // // // // // // // // // // // // // //               padding: const EdgeInsets.all(16),
// // // // // // // // // // // // // // // //               child: ListView(
// // // // // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // // // // //                   _sectionTitle("Contact Info"),
// // // // // // // // // // // // // // // //                   Text("Atlanta GA, USA"),
// // // // // // // // // // // // // // // //                   Text("KentF@gmail.com"),
// // // // // // // // // // // // // // // //                   Text("678-887-5307"),
// // // // // // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // // // // // //                   _sectionTitle("Education"),
// // // // // // // // // // // // // // // //                   for (var edu in education) ...[
// // // // // // // // // // // // // // // //                     Text(
// // // // // // // // // // // // // // // //                       edu["school"]!,
// // // // // // // // // // // // // // // //                       style: const TextStyle(fontWeight: FontWeight.bold),
// // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // //                     Text(edu["degree"]!),
// // // // // // // // // // // // // // // //                     Text(edu["gpa"]!),
// // // // // // // // // // // // // // // //                     const SizedBox(height: 8),
// // // // // // // // // // // // // // // //                   ],
// // // // // // // // // // // // // // // //                   _sectionTitle("Certifications"),
// // // // // // // // // // // // // // // //                   for (var c in certifications) Text(c),
// // // // // // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // // // // // //                   _sectionTitle("Portfolio | Website"),
// // // // // // // // // // // // // // // //                   Text("bit.ly/3efc7s"),
// // // // // // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // // // // // //                   _sectionTitle("Languages"),
// // // // // // // // // // // // // // // //                   for (var l in languages) Text(l),
// // // // // // // // // // // // // // // //                 ],
// // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // // //   Widget _sectionTitle(String title) {
// // // // // // // // // // // // // // // //     return Padding(
// // // // // // // // // // // // // // // //       padding: const EdgeInsets.symmetric(vertical: 8),
// // // // // // // // // // // // // // // //       child: Text(
// // // // // // // // // // // // // // // //         title,
// // // // // // // // // // // // // // // //         style: const TextStyle(
// // // // // // // // // // // // // // // //           fontSize: 16,
// // // // // // // // // // // // // // // //           fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // // //           color: Colors.red,
// // // // // // // // // // // // // // // //         ),
// // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // // //   // ---------------- PDF Generator ----------------
// // // // // // // // // // // // // // // //   Future<void> _generatePdf() async {
// // // // // // // // // // // // // // // //     final pdf = pw.Document();

// // // // // // // // // // // // // // // //     final profileImage = (await rootBundle.load(
// // // // // // // // // // // // // // // //       "images/m.png",
// // // // // // // // // // // // // // // //     )).buffer.asUint8List();

// // // // // // // // // // // // // // // //     pdf.addPage(
// // // // // // // // // // // // // // // //       pw.Page(
// // // // // // // // // // // // // // // //         margin: const pw.EdgeInsets.all(20),
// // // // // // // // // // // // // // // //         build: (pw.Context context) {
// // // // // // // // // // // // // // // //           return pw.Row(
// // // // // // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // // //               // Left column
// // // // // // // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // // // // // // //                 flex: 2,
// // // // // // // // // // // // // // // //                 child: pw.Column(
// // // // // // // // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                   children: [
// // // // // // // // // // // // // // // //                     pw.Row(
// // // // // // // // // // // // // // // //                       children: [
// // // // // // // // // // // // // // // //                         pw.Container(
// // // // // // // // // // // // // // // //                           width: 80,
// // // // // // // // // // // // // // // //                           height: 80,
// // // // // // // // // // // // // // // //                           decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // // //                             shape: pw.BoxShape.circle,
// // // // // // // // // // // // // // // //                             image: pw.DecorationImage(
// // // // // // // // // // // // // // // //                               image: pw.MemoryImage(profileImage),
// // // // // // // // // // // // // // // //                               fit: pw.BoxFit.cover,
// // // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // // //                         pw.SizedBox(width: 16),
// // // // // // // // // // // // // // // //                         pw.Column(
// // // // // // // // // // // // // // // //                           crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                           children: [
// // // // // // // // // // // // // // // //                             pw.Text(
// // // // // // // // // // // // // // // //                               fullName,
// // // // // // // // // // // // // // // //                               style: pw.TextStyle(
// // // // // // // // // // // // // // // //                                 fontSize: 20,
// // // // // // // // // // // // // // // //                                 fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // // //                             pw.Text(
// // // // // // // // // // // // // // // //                               jobTitle,
// // // // // // // // // // // // // // // //                               style: pw.TextStyle(color: PdfColors.red),
// // // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // // //                           ],
// // // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // // //                       ],
// // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // // // // // // // // //                     pw.Text(summary),
// // // // // // // // // // // // // // // //                     pw.SizedBox(height: 24),
// // // // // // // // // // // // // // // //                     _pdfSectionTitle("Skills & Strengths"),
// // // // // // // // // // // // // // // //                     pw.Wrap(
// // // // // // // // // // // // // // // //                       spacing: 8,
// // // // // // // // // // // // // // // //                       runSpacing: 4,
// // // // // // // // // // // // // // // //                       children: skills
// // // // // // // // // // // // // // // //                           .map(
// // // // // // // // // // // // // // // //                             (s) => pw.Container(
// // // // // // // // // // // // // // // //                               padding: const pw.EdgeInsets.symmetric(
// // // // // // // // // // // // // // // //                                 horizontal: 8,
// // // // // // // // // // // // // // // //                                 vertical: 4,
// // // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // // //                               decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // // //                                 border: pw.Border.all(color: PdfColors.grey),
// // // // // // // // // // // // // // // //                                 borderRadius: pw.BorderRadius.circular(10),
// // // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // // //                               child: pw.Text(
// // // // // // // // // // // // // // // //                                 s,
// // // // // // // // // // // // // // // //                                 style: const pw.TextStyle(fontSize: 10),
// // // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // // //                           )
// // // // // // // // // // // // // // // //                           .toList(),
// // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // //                     pw.SizedBox(height: 24),
// // // // // // // // // // // // // // // //                     _pdfSectionTitle("Experience - 13 years"),
// // // // // // // // // // // // // // // //                     for (var exp in experiences) ...[
// // // // // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // // // // //                         exp["title"]!,
// // // // // // // // // // // // // // // //                         style: pw.TextStyle(
// // // // // // // // // // // // // // // //                           fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // // //                           fontSize: 14,
// // // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // // // // //                         "${exp["company"]} | ${exp["duration"]}",
// // // // // // // // // // // // // // // //                         style: pw.TextStyle(color: PdfColors.grey),
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                       pw.SizedBox(height: 8),
// // // // // // // // // // // // // // // //                       pw.Text(exp["details"]!),
// // // // // // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // // // // // //                     ],
// // // // // // // // // // // // // // // //                   ],
// // // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // // //               ),

// // // // // // // // // // // // // // // //               // Right column
// // // // // // // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // // // // // // //                 flex: 1,
// // // // // // // // // // // // // // // //                 child: pw.Container(
// // // // // // // // // // // // // // // //                   color: PdfColors.grey200,
// // // // // // // // // // // // // // // //                   padding: const pw.EdgeInsets.all(16),
// // // // // // // // // // // // // // // //                   child: pw.Column(
// // // // // // // // // // // // // // // //                     crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                     children: [
// // // // // // // // // // // // // // // //                       _pdfSectionTitle("Contact Info"),
// // // // // // // // // // // // // // // //                       pw.Text("Atlanta GA, USA"),
// // // // // // // // // // // // // // // //                       pw.Text("KentF@gmail.com"),
// // // // // // // // // // // // // // // //                       pw.Text("678-887-5307"),
// // // // // // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // // // // // //                       _pdfSectionTitle("Education"),
// // // // // // // // // // // // // // // //                       for (var edu in education) ...[
// // // // // // // // // // // // // // // //                         pw.Text(
// // // // // // // // // // // // // // // //                           edu["school"]!,
// // // // // // // // // // // // // // // //                           style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
// // // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // // //                         pw.Text(edu["degree"]!),
// // // // // // // // // // // // // // // //                         pw.Text(edu["gpa"]!),
// // // // // // // // // // // // // // // //                         pw.SizedBox(height: 8),
// // // // // // // // // // // // // // // //                       ],
// // // // // // // // // // // // // // // //                       _pdfSectionTitle("Certifications"),
// // // // // // // // // // // // // // // //                       for (var c in certifications) pw.Text(c),
// // // // // // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // // // // // //                       _pdfSectionTitle("Portfolio | Website"),
// // // // // // // // // // // // // // // //                       pw.Text("bit.ly/3efc7s"),
// // // // // // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // // // // // //                       _pdfSectionTitle("Languages"),
// // // // // // // // // // // // // // // //                       for (var l in languages) pw.Text(l),
// // // // // // // // // // // // // // // //                     ],
// // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // // //           );
// // // // // // // // // // // // // // // //         },
// // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // //     );

// // // // // // // // // // // // // // // //     await Printing.layoutPdf(
// // // // // // // // // // // // // // // //       onLayout: (PdfPageFormat format) async => pdf.save(),
// // // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // // //   pw.Widget _pdfSectionTitle(String title) {
// // // // // // // // // // // // // // // //     return pw.Padding(
// // // // // // // // // // // // // // // //       padding: const pw.EdgeInsets.symmetric(vertical: 8),
// // // // // // // // // // // // // // // //       child: pw.Text(
// // // // // // // // // // // // // // // //         title,
// // // // // // // // // // // // // // // //         style: pw.TextStyle(
// // // // // // // // // // // // // // // //           fontSize: 14,
// // // // // // // // // // // // // // // //           fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // // //           color: PdfColors.red,
// // // // // // // // // // // // // // // //         ),
// // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // // //   }
// // // // // // // // // // // // // // // // }

// // // // // // // // // // // // // // // import 'dart:typed_data';
// // // // // // // // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // // // // // // // import 'package:flutter/services.dart' show rootBundle;
// // // // // // // // // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // // // // // // // // class ResumeScreen extends StatelessWidget {
// // // // // // // // // // // // // // //   ResumeScreen({super.key});

// // // // // // // // // // // // // // //   // ---------------- Data ----------------
// // // // // // // // // // // // // // //   final String fullName = "Kent Fantastic";
// // // // // // // // // // // // // // //   final String jobTitle = "Portfolio Seller | IBM Watson";
// // // // // // // // // // // // // // //   final String summary =
// // // // // // // // // // // // // // //       "Technology, data and account management come together to form the essence of my professional life. "
// // // // // // // // // // // // // // //       "I’ve worked with many companies over the years to help them realize and achieve their needs for BI and data solutions while excelling at creating long lasting professional relationships. "
// // // // // // // // // // // // // // //       "Having been on the technical side of the business building products, I offer a unique perspective and reliability to clients.";

// // // // // // // // // // // // // // //   // Skills
// // // // // // // // // // // // // // //   final List<String> skills = [
// // // // // // // // // // // // // // //     ".Net",
// // // // // // // // // // // // // // //     "Business Analysis",
// // // // // // // // // // // // // // //     "Business Development",
// // // // // // // // // // // // // // //     "Data Analysis",
// // // // // // // // // // // // // // //     "Data Visualization",
// // // // // // // // // // // // // // //     "Digital Experience",
// // // // // // // // // // // // // // //     "Digital Marketing",
// // // // // // // // // // // // // // //     "ETL",
// // // // // // // // // // // // // // //     "Finance",
// // // // // // // // // // // // // // //     "Google Ad Words",
// // // // // // // // // // // // // // //     "Philosophizing",
// // // // // // // // // // // // // // //     "PowerPoint",
// // // // // // // // // // // // // // //     "Product Management",
// // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // //   // Experience
// // // // // // // // // // // // // // //   final List<Map<String, String>> experiences = [
// // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // //       "title": "Account Executive",
// // // // // // // // // // // // // // //       "company": "WATSON CUSTOMER ENGAGEMENT / IBM - Atlanta, USA",
// // // // // // // // // // // // // // //       "duration": "Jan 2018 – Apr 2020",
// // // // // // // // // // // // // // //       "details":
// // // // // // // // // // // // // // //           "• Exceeded my annual revenue target by over 40%.\n"
// // // // // // // // // // // // // // //           "• Appointed as a mentor for new employees.\n"
// // // // // // // // // // // // // // //           "• Sold 4M across multiple sectors with no footprints.\n"
// // // // // // // // // // // // // // //           "• Came up with an innovative and bold idea later adopted company-wide.\n"
// // // // // // // // // // // // // // //           "• Ranked as an innovator and top 4 in leadership track.",
// // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // //       "title": "Partner",
// // // // // // // // // // // // // // //       "company": "TECHNOSOFT CONSULTING – Atlanta, Georgia",
// // // // // // // // // // // // // // //       "duration": "Dec 2013 – Present",
// // // // // // // // // // // // // // //       "details":
// // // // // // // // // // // // // // //           "My work focused on IT consulting, software development and recruitment. "
// // // // // // // // // // // // // // //           "In my day-to-day role I engaged with senior management across industries, working with key hires, recruitment campaigns and advising companies on strategic hiring decisions.",
// // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // //       "title": "HR Executive / HR Officer / Human Resource Officer",
// // // // // // // // // // // // // // //       "company": "MICROSOFT | NETWORKS – Lahore, Pakistan",
// // // // // // // // // // // // // // //       "duration": "Mar 2006 – Aug 2011",
// // // // // // // // // // // // // // //       "details":
// // // // // // // // // // // // // // //           "Performed employee evaluation, data discussion, financial operations, and other related functions.",
// // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // //   // Education
// // // // // // // // // // // // // // //   final List<Map<String, String>> education = [
// // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // //       "school": "Georgia State University",
// // // // // // // // // // // // // // //       "degree": "Atlanta / Masters of Education (2012)",
// // // // // // // // // // // // // // //       "gpa": "4.0 GPA",
// // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // //       "school": "Georgia Tech University",
// // // // // // // // // // // // // // //       "degree": "Art Education (2010)",
// // // // // // // // // // // // // // //       "gpa": "4.0 GPA",
// // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // //   // Certifications
// // // // // // // // // // // // // // //   final List<String> certifications = ["Google Analytics", "Google AdWords"];

// // // // // // // // // // // // // // //   // Languages
// // // // // // // // // // // // // // //   final List<String> languages = [
// // // // // // // // // // // // // // //     "English – Native",
// // // // // // // // // // // // // // //     "Urdu – Native",
// // // // // // // // // // // // // // //     "Hindi – Native",
// // // // // // // // // // // // // // //     "Arabic – Beginner",
// // // // // // // // // // // // // // //     "Bengali – Beginner",
// // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // //   // ---------------- Flutter UI ----------------
// // // // // // // // // // // // // // //   @override
// // // // // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // // // // //     return Scaffold(
// // // // // // // // // // // // // // //       appBar: AppBar(
// // // // // // // // // // // // // // //         title: const Text("Resume"),
// // // // // // // // // // // // // // //         actions: [
// // // // // // // // // // // // // // //           IconButton(
// // // // // // // // // // // // // // //             icon: const Icon(Icons.print),
// // // // // // // // // // // // // // //             onPressed: () async {
// // // // // // // // // // // // // // //               await _generatePdf();
// // // // // // // // // // // // // // //             },
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // //       body: Row(
// // // // // // // // // // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // //         children: [
// // // // // // // // // // // // // // //           // Left side
// // // // // // // // // // // // // // //           Expanded(
// // // // // // // // // // // // // // //             flex: 2,
// // // // // // // // // // // // // // //             child: Padding(
// // // // // // // // // // // // // // //               padding: const EdgeInsets.all(16),
// // // // // // // // // // // // // // //               child: ListView(
// // // // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // // // //                   Row(
// // // // // // // // // // // // // // //                     children: [
// // // // // // // // // // // // // // //                       CircleAvatar(
// // // // // // // // // // // // // // //                         radius: 40,
// // // // // // // // // // // // // // //                         backgroundImage: AssetImage("assets/images/m.png"),
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                       const SizedBox(width: 16),
// // // // // // // // // // // // // // //                       Column(
// // // // // // // // // // // // // // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                         children: [
// // // // // // // // // // // // // // //                           Text(
// // // // // // // // // // // // // // //                             fullName,
// // // // // // // // // // // // // // //                             style: const TextStyle(
// // // // // // // // // // // // // // //                               fontSize: 20,
// // // // // // // // // // // // // // //                               fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // //                           Text(
// // // // // // // // // // // // // // //                             jobTitle,
// // // // // // // // // // // // // // //                             style: const TextStyle(color: Colors.red),
// // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // //                         ],
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                     ],
// // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // // // // //                   Text(summary, textAlign: TextAlign.justify),
// // // // // // // // // // // // // // //                   const SizedBox(height: 24),
// // // // // // // // // // // // // // //                   _sectionTitle("Skills & Strengths"),
// // // // // // // // // // // // // // //                   Wrap(
// // // // // // // // // // // // // // //                     spacing: 8,
// // // // // // // // // // // // // // //                     runSpacing: 4,
// // // // // // // // // // // // // // //                     children: skills.map((s) => Chip(label: Text(s))).toList(),
// // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // //                   const SizedBox(height: 24),
// // // // // // // // // // // // // // //                   _sectionTitle("Experience - 13 years"),
// // // // // // // // // // // // // // //                   for (var exp in experiences) ...[
// // // // // // // // // // // // // // //                     Text(
// // // // // // // // // // // // // // //                       exp["title"]!,
// // // // // // // // // // // // // // //                       style: const TextStyle(
// // // // // // // // // // // // // // //                         fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // //                         fontSize: 16,
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                     Text(
// // // // // // // // // // // // // // //                       "${exp["company"]} | ${exp["duration"]}",
// // // // // // // // // // // // // // //                       style: const TextStyle(color: Colors.grey),
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                     const SizedBox(height: 8),
// // // // // // // // // // // // // // //                     Text(exp["details"]!),
// // // // // // // // // // // // // // //                     const SizedBox(height: 16),
// // // // // // // // // // // // // // //                   ],
// // // // // // // // // // // // // // //                 ],
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // //           ),

// // // // // // // // // // // // // // //           // Right side
// // // // // // // // // // // // // // //           Expanded(
// // // // // // // // // // // // // // //             flex: 1,
// // // // // // // // // // // // // // //             child: Container(
// // // // // // // // // // // // // // //               color: Colors.grey.shade100,
// // // // // // // // // // // // // // //               padding: const EdgeInsets.all(16),
// // // // // // // // // // // // // // //               child: ListView(
// // // // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // // // //                   _sectionTitle("Contact Info"),
// // // // // // // // // // // // // // //                   Text("Atlanta GA, USA"),
// // // // // // // // // // // // // // //                   Text("KentF@gmail.com"),
// // // // // // // // // // // // // // //                   Text("678-887-5307"),
// // // // // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // // // // //                   _sectionTitle("Education"),
// // // // // // // // // // // // // // //                   for (var edu in education) ...[
// // // // // // // // // // // // // // //                     Text(
// // // // // // // // // // // // // // //                       edu["school"]!,
// // // // // // // // // // // // // // //                       style: const TextStyle(fontWeight: FontWeight.bold),
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                     Text(edu["degree"]!),
// // // // // // // // // // // // // // //                     Text(edu["gpa"]!),
// // // // // // // // // // // // // // //                     const SizedBox(height: 8),
// // // // // // // // // // // // // // //                   ],
// // // // // // // // // // // // // // //                   _sectionTitle("Certifications"),
// // // // // // // // // // // // // // //                   for (var c in certifications) Text(c),
// // // // // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // // // // //                   _sectionTitle("Portfolio | Website"),
// // // // // // // // // // // // // // //                   Text("bit.ly/3efc7s"),
// // // // // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // // // // //                   _sectionTitle("Languages"),
// // // // // // // // // // // // // // //                   for (var l in languages) Text(l),
// // // // // // // // // // // // // // //                 ],
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // //   Widget _sectionTitle(String title) {
// // // // // // // // // // // // // // //     return Padding(
// // // // // // // // // // // // // // //       padding: const EdgeInsets.symmetric(vertical: 8),
// // // // // // // // // // // // // // //       child: Text(
// // // // // // // // // // // // // // //         title,
// // // // // // // // // // // // // // //         style: const TextStyle(
// // // // // // // // // // // // // // //           fontSize: 16,
// // // // // // // // // // // // // // //           fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // //           // color: Colors.red,
// // // // // // // // // // // // // // //         ),
// // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // //   // ---------------- PDF Generator ----------------
// // // // // // // // // // // // // // //   Future<void> _generatePdf() async {
// // // // // // // // // // // // // // //     final pdf = pw.Document();

// // // // // // // // // // // // // // //     final profileImage = (await rootBundle.load(
// // // // // // // // // // // // // // //       "assets/images/m.png",
// // // // // // // // // // // // // // //     )).buffer.asUint8List();

// // // // // // // // // // // // // // //     pdf.addPage(
// // // // // // // // // // // // // // //       pw.Page(
// // // // // // // // // // // // // // //         margin: const pw.EdgeInsets.all(20),
// // // // // // // // // // // // // // //         build: (pw.Context context) {
// // // // // // // // // // // // // // //           return pw.Row(
// // // // // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // //               // Left column
// // // // // // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // // // // // //                 flex: 2,
// // // // // // // // // // // // // // //                 child: pw.Column(
// // // // // // // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                   children: [
// // // // // // // // // // // // // // //                     pw.Row(
// // // // // // // // // // // // // // //                       children: [
// // // // // // // // // // // // // // //                         pw.Container(
// // // // // // // // // // // // // // //                           width: 80,
// // // // // // // // // // // // // // //                           height: 80,
// // // // // // // // // // // // // // //                           decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // //                             shape: pw.BoxShape.circle,
// // // // // // // // // // // // // // //                             image: pw.DecorationImage(
// // // // // // // // // // // // // // //                               image: pw.MemoryImage(profileImage),
// // // // // // // // // // // // // // //                               fit: pw.BoxFit.cover,
// // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // //                         pw.SizedBox(width: 16),
// // // // // // // // // // // // // // //                         pw.Column(
// // // // // // // // // // // // // // //                           crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                           children: [
// // // // // // // // // // // // // // //                             pw.Text(
// // // // // // // // // // // // // // //                               fullName,
// // // // // // // // // // // // // // //                               style: pw.TextStyle(
// // // // // // // // // // // // // // //                                 fontSize: 20,
// // // // // // // // // // // // // // //                                 fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // //                             pw.Text(
// // // // // // // // // // // // // // //                               jobTitle,
// // // // // // // // // // // // // // //                               style: pw.TextStyle(color: PdfColors.red),
// // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // //                           ],
// // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // //                       ],
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // // // // // // // //                     pw.Text(summary),
// // // // // // // // // // // // // // //                     pw.SizedBox(height: 24),
// // // // // // // // // // // // // // //                     _pdfSectionTitle("Skills & Strengths"),
// // // // // // // // // // // // // // //                     pw.Wrap(
// // // // // // // // // // // // // // //                       spacing: 8,
// // // // // // // // // // // // // // //                       runSpacing: 4,
// // // // // // // // // // // // // // //                       children: skills
// // // // // // // // // // // // // // //                           .map(
// // // // // // // // // // // // // // //                             (s) => pw.Container(
// // // // // // // // // // // // // // //                               padding: const pw.EdgeInsets.symmetric(
// // // // // // // // // // // // // // //                                 horizontal: 8,
// // // // // // // // // // // // // // //                                 vertical: 4,
// // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // //                               decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // //                                 border: pw.Border.all(color: PdfColors.grey),
// // // // // // // // // // // // // // //                                 borderRadius: pw.BorderRadius.circular(10),
// // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // //                               child: pw.Text(
// // // // // // // // // // // // // // //                                 s,
// // // // // // // // // // // // // // //                                 style: const pw.TextStyle(fontSize: 10),
// // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // //                           )
// // // // // // // // // // // // // // //                           .toList(),
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                     pw.SizedBox(height: 24),
// // // // // // // // // // // // // // //                     _pdfSectionTitle("Experience - 13 years"),
// // // // // // // // // // // // // // //                     for (var exp in experiences) ...[
// // // // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // // // //                         exp["title"]!,
// // // // // // // // // // // // // // //                         style: pw.TextStyle(
// // // // // // // // // // // // // // //                           fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                           fontSize: 14,
// // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // // // //                         "${exp["company"]} | ${exp["duration"]}",
// // // // // // // // // // // // // // //                         style: pw.TextStyle(color: PdfColors.grey),
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                       pw.SizedBox(height: 8),
// // // // // // // // // // // // // // //                       pw.Text(exp["details"]!),
// // // // // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // // // // //                     ],
// // // // // // // // // // // // // // //                   ],
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),

// // // // // // // // // // // // // // //               // Right column
// // // // // // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // // // // // //                 flex: 1,
// // // // // // // // // // // // // // //                 child: pw.Container(
// // // // // // // // // // // // // // //                   color: PdfColors.grey200,
// // // // // // // // // // // // // // //                   padding: const pw.EdgeInsets.all(16),
// // // // // // // // // // // // // // //                   child: pw.Column(
// // // // // // // // // // // // // // //                     crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                     children: [
// // // // // // // // // // // // // // //                       _pdfSectionTitle("Contact Info"),
// // // // // // // // // // // // // // //                       pw.Text("Atlanta GA, USA"),
// // // // // // // // // // // // // // //                       pw.Text("KentF@gmail.com"),
// // // // // // // // // // // // // // //                       pw.Text("678-887-5307"),
// // // // // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // // // // //                       _pdfSectionTitle("Education"),
// // // // // // // // // // // // // // //                       for (var edu in education) ...[
// // // // // // // // // // // // // // //                         pw.Text(
// // // // // // // // // // // // // // //                           edu["school"]!,
// // // // // // // // // // // // // // //                           style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
// // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // //                         pw.Text(edu["degree"]!),
// // // // // // // // // // // // // // //                         pw.Text(edu["gpa"]!),
// // // // // // // // // // // // // // //                         pw.SizedBox(height: 8),
// // // // // // // // // // // // // // //                       ],
// // // // // // // // // // // // // // //                       _pdfSectionTitle("Certifications"),
// // // // // // // // // // // // // // //                       for (var c in certifications) pw.Text(c),
// // // // // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // // // // //                       _pdfSectionTitle("Portfolio | Website"),
// // // // // // // // // // // // // // //                       pw.Text("bit.ly/3efc7s"),
// // // // // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // // // // //                       _pdfSectionTitle("Languages"),
// // // // // // // // // // // // // // //                       for (var l in languages) pw.Text(l),
// // // // // // // // // // // // // // //                     ],
// // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // //           );
// // // // // // // // // // // // // // //         },
// // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // //     );

// // // // // // // // // // // // // // //     await Printing.layoutPdf(
// // // // // // // // // // // // // // //       onLayout: (PdfPageFormat format) async => pdf.save(),
// // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // //   pw.Widget _pdfSectionTitle(String title) {
// // // // // // // // // // // // // // //     return pw.Padding(
// // // // // // // // // // // // // // //       padding: const pw.EdgeInsets.symmetric(vertical: 8),
// // // // // // // // // // // // // // //       child: pw.Text(
// // // // // // // // // // // // // // //         title,
// // // // // // // // // // // // // // //         style: pw.TextStyle(
// // // // // // // // // // // // // // //           fontSize: 14,
// // // // // // // // // // // // // // //           fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //           color: PdfColors.red,
// // // // // // // // // // // // // // //         ),
// // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // //   }
// // // // // // // // // // // // // // // }
// // // // // // // // // // // // // // // // // import 'dart:typed_data';
// // // // // // // // // // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // // // // // // // // // import 'package:flutter/services.dart' show rootBundle;
// // // // // // // // // // // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // // // // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // // // // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // // // // // // // // // // class DemoScreen extends StatelessWidget {
// // // // // // // // // // // // // // // // //   DemoScreen({super.key});

// // // // // // // // // // // // // // // // //   // ---------------- Data ----------------
// // // // // // // // // // // // // // // // //   final String fullName = "Sabastian Fantastic";
// // // // // // // // // // // // // // // // //   final String jobTitle = "Portfolio Seller | IBM Watson Customer";
// // // // // // // // // // // // // // // // //   final String summary =
// // // // // // // // // // // // // // // // //       "Technology, data and account management come together to form the essence of my professional life. "
// // // // // // // // // // // // // // // // //       "I’ve worked with many companies over the years to help them realize and achieve their needs for BI and data solutions while excelling at creating long lasting professional relationships. "
// // // // // // // // // // // // // // // // //       "Having been on the technical side of the business building products, I offer a unique perspective and reliability to clients.";

// // // // // // // // // // // // // // // // //   final List<String> skills = [
// // // // // // // // // // // // // // // // //     ".Net",
// // // // // // // // // // // // // // // // //     "Business Analysis",
// // // // // // // // // // // // // // // // //     "Business Development",
// // // // // // // // // // // // // // // // //     "Data Analysis",
// // // // // // // // // // // // // // // // //     "Data Visualization",
// // // // // // // // // // // // // // // // //     "ETL",
// // // // // // // // // // // // // // // // //     "Finance",
// // // // // // // // // // // // // // // // //     "Google Ad Words",
// // // // // // // // // // // // // // // // //     "Digital Experience",
// // // // // // // // // // // // // // // // //     "Digital Marketing",
// // // // // // // // // // // // // // // // //     "Philosophizing",
// // // // // // // // // // // // // // // // //     "PowerPoint",
// // // // // // // // // // // // // // // // //     "Product Management",
// // // // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // // // //   final List<Map<String, dynamic>> experiences = [
// // // // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // // // //       "title": "Account Executive",
// // // // // // // // // // // // // // // // //       "company": "WATSON CUSTOMER ENGAGEMENT / IBM - Atlanta, USA",
// // // // // // // // // // // // // // // // //       "duration": "Jan 2018 – Apr 2020",
// // // // // // // // // // // // // // // // //       "points": [
// // // // // // // // // // // // // // // // //         "Exceeded my annual revenue target by over 40%.",
// // // // // // // // // // // // // // // // //         "Appointed as a mentor for new employees.",
// // // // // // // // // // // // // // // // //         "Sold 4M across multiple sectors with no footprints.",
// // // // // // // // // // // // // // // // //         "Came up with an innovative and bold idea later adopted company-wide.",
// // // // // // // // // // // // // // // // //         "Ranked as an innovator and top 4 in leadership track.",
// // // // // // // // // // // // // // // // //       ],
// // // // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // // // //       "title": "Partner",
// // // // // // // // // // // // // // // // //       "company": "TECHNOSOFT CONSULTING – Atlanta, Georgia",
// // // // // // // // // // // // // // // // //       "duration": "Dec 2013 – Present",
// // // // // // // // // // // // // // // // //       "points": [
// // // // // // // // // // // // // // // // //         "Focused on IT consulting, software development and recruitment.",
// // // // // // // // // // // // // // // // //         "Worked with senior management for strategic hiring.",
// // // // // // // // // // // // // // // // //         "Managed recruitment campaigns and client relations.",
// // // // // // // // // // // // // // // // //       ],
// // // // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // // // //       "title": "HR Executive",
// // // // // // // // // // // // // // // // //       "company": "MICROSOFT | NETWORKS – Lahore, Pakistan",
// // // // // // // // // // // // // // // // //       "duration": "Mar 2006 – Aug 2011",
// // // // // // // // // // // // // // // // //       "points": [
// // // // // // // // // // // // // // // // //         "Performed employee evaluation.",
// // // // // // // // // // // // // // // // //         "Managed data discussion and financial operations.",
// // // // // // // // // // // // // // // // //         "Handled HR related functions.",
// // // // // // // // // // // // // // // // //       ],
// // // // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // // // //   final List<Map<String, String>> education = [
// // // // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // // // //       "school": "Georgia State University",
// // // // // // // // // // // // // // // // //       "degree": "Atlanta / Masters of Education (2012)",
// // // // // // // // // // // // // // // // //       "gpa": "4.0 GPA",
// // // // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // // // //       "school": "Georgia Tech University",
// // // // // // // // // // // // // // // // //       "degree": "Art Education (2010)",
// // // // // // // // // // // // // // // // //       "gpa": "4.0 GPA",
// // // // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // // // //   final List<String> certifications = ["Google Analytics", "Google AdWords"];
// // // // // // // // // // // // // // // // //   final List<String> languages = [
// // // // // // // // // // // // // // // // //     "English – Native",
// // // // // // // // // // // // // // // // //     "Urdu – Native",
// // // // // // // // // // // // // // // // //     "Hindi – Native",
// // // // // // // // // // // // // // // // //     "Arabic – Beginner",
// // // // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // // // //   // ---------------- Flutter UI ----------------
// // // // // // // // // // // // // // // // //   @override
// // // // // // // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // // // // // // //     return Scaffold(
// // // // // // // // // // // // // // // // //       appBar: AppBar(
// // // // // // // // // // // // // // // // //         title: const Text("Resume"),
// // // // // // // // // // // // // // // // //         actions: [
// // // // // // // // // // // // // // // // //           IconButton(
// // // // // // // // // // // // // // // // //             icon: const Icon(Icons.print),
// // // // // // // // // // // // // // // // //             onPressed: () async {
// // // // // // // // // // // // // // // // //               await _generatePdf();
// // // // // // // // // // // // // // // // //             },
// // // // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // // //       body: Row(
// // // // // // // // // // // // // // // // //         children: [
// // // // // // // // // // // // // // // // //           // Left Side
// // // // // // // // // // // // // // // // //           Expanded(
// // // // // // // // // // // // // // // // //             flex: 3,
// // // // // // // // // // // // // // // // //             child: SingleChildScrollView(
// // // // // // // // // // // // // // // // //               padding: const EdgeInsets.all(16),
// // // // // // // // // // // // // // // // //               child: Column(
// // // // // // // // // // // // // // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // // // // // //                   Row(
// // // // // // // // // // // // // // // // //                     children: [
// // // // // // // // // // // // // // // // //                       const CircleAvatar(
// // // // // // // // // // // // // // // // //                         radius: 40,
// // // // // // // // // // // // // // // // //                         backgroundImage: AssetImage("images/b.png"),
// // // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // // //                       const SizedBox(width: 16),
// // // // // // // // // // // // // // // // //                       Column(
// // // // // // // // // // // // // // // // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // // // //                         children: [
// // // // // // // // // // // // // // // // //                           Text(
// // // // // // // // // // // // // // // // //                             fullName,
// // // // // // // // // // // // // // // // //                             style: const TextStyle(
// // // // // // // // // // // // // // // // //                               fontSize: 22,
// // // // // // // // // // // // // // // // //                               fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // // // //                           Text(
// // // // // // // // // // // // // // // // //                             jobTitle,
// // // // // // // // // // // // // // // // //                             style: const TextStyle(color: Colors.grey),
// // // // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // // // //                         ],
// // // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // // //                     ],
// // // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // // // // // // //                   _sectionTitle("Summary"),
// // // // // // // // // // // // // // // // //                   Text(summary, textAlign: TextAlign.justify),
// // // // // // // // // // // // // // // // //                   const SizedBox(height: 20),
// // // // // // // // // // // // // // // // //                   _sectionTitle("Skills & Strengths"),
// // // // // // // // // // // // // // // // //                   Wrap(
// // // // // // // // // // // // // // // // //                     spacing: 10,
// // // // // // // // // // // // // // // // //                     runSpacing: 5,
// // // // // // // // // // // // // // // // //                     children: skills.map((s) => Chip(label: Text(s))).toList(),
// // // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // // //                   const SizedBox(height: 20),
// // // // // // // // // // // // // // // // //                   _sectionTitle("Experience - 13 Years"),
// // // // // // // // // // // // // // // // //                   for (var exp in experiences) ...[
// // // // // // // // // // // // // // // // //                     Text(
// // // // // // // // // // // // // // // // //                       exp["title"]!,
// // // // // // // // // // // // // // // // //                       style: const TextStyle(
// // // // // // // // // // // // // // // // //                         fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // // // //                         fontSize: 16,
// // // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // // //                     Text(
// // // // // // // // // // // // // // // // //                       "${exp["company"]} | ${exp["duration"]}",
// // // // // // // // // // // // // // // // //                       style: const TextStyle(color: Colors.grey),
// // // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // // //                     const SizedBox(height: 8),
// // // // // // // // // // // // // // // // //                     Column(
// // // // // // // // // // // // // // // // //                       crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // // // //                       children: (exp["points"] as List<String>)
// // // // // // // // // // // // // // // // //                           .map(
// // // // // // // // // // // // // // // // //                             (p) => Row(
// // // // // // // // // // // // // // // // //                               crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // // // //                               children: [
// // // // // // // // // // // // // // // // //                                 const Text("• "),
// // // // // // // // // // // // // // // // //                                 Expanded(child: Text(p)),
// // // // // // // // // // // // // // // // //                               ],
// // // // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // // // //                           )
// // // // // // // // // // // // // // // // //                           .toList(),
// // // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // // //                     const SizedBox(height: 16),
// // // // // // // // // // // // // // // // //                   ],
// // // // // // // // // // // // // // // // //                 ],
// // // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // // // //           // Right Side (Blue strip)
// // // // // // // // // // // // // // // // //           Container(
// // // // // // // // // // // // // // // // //             width: 220,
// // // // // // // // // // // // // // // // //             color: Colors.blue.shade900,
// // // // // // // // // // // // // // // // //             padding: const EdgeInsets.all(16),
// // // // // // // // // // // // // // // // //             child: SingleChildScrollView(
// // // // // // // // // // // // // // // // //               child: Column(
// // // // // // // // // // // // // // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // // // // // //                   _sideTitle("Contact Info"),
// // // // // // // // // // // // // // // // //                   Text(
// // // // // // // // // // // // // // // // //                     "Atlanta GA, USA",
// // // // // // // // // // // // // // // // //                     style: const TextStyle(color: Colors.white),
// // // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // // //                   Text(
// // // // // // // // // // // // // // // // //                     "KentF@gmail.com",
// // // // // // // // // // // // // // // // //                     style: const TextStyle(color: Colors.white),
// // // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // // //                   Text(
// // // // // // // // // // // // // // // // //                     "678-887-5307",
// // // // // // // // // // // // // // // // //                     style: const TextStyle(color: Colors.white),
// // // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // // //                   const SizedBox(height: 20),
// // // // // // // // // // // // // // // // //                   _sideTitle("Education"),
// // // // // // // // // // // // // // // // //                   for (var edu in education) ...[
// // // // // // // // // // // // // // // // //                     Text(
// // // // // // // // // // // // // // // // //                       edu["school"]!,
// // // // // // // // // // // // // // // // //                       style: const TextStyle(
// // // // // // // // // // // // // // // // //                         fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // // // //                         color: Colors.white,
// // // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // // //                     Text(
// // // // // // // // // // // // // // // // //                       edu["degree"]!,
// // // // // // // // // // // // // // // // //                       style: const TextStyle(color: Colors.white),
// // // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // // //                     Text(
// // // // // // // // // // // // // // // // //                       edu["gpa"]!,
// // // // // // // // // // // // // // // // //                       style: const TextStyle(color: Colors.white),
// // // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // // //                     const SizedBox(height: 8),
// // // // // // // // // // // // // // // // //                   ],
// // // // // // // // // // // // // // // // //                   _sideTitle("Certifications"),
// // // // // // // // // // // // // // // // //                   for (var c in certifications)
// // // // // // // // // // // // // // // // //                     Text(c, style: const TextStyle(color: Colors.white)),
// // // // // // // // // // // // // // // // //                   const SizedBox(height: 20),
// // // // // // // // // // // // // // // // //                   _sideTitle("Languages"),
// // // // // // // // // // // // // // // // //                   for (var l in languages)
// // // // // // // // // // // // // // // // //                     Text(l, style: const TextStyle(color: Colors.white)),
// // // // // // // // // // // // // // // // //                 ],
// // // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // // // //   Widget _sectionTitle(String title) {
// // // // // // // // // // // // // // // // //     return Padding(
// // // // // // // // // // // // // // // // //       padding: const EdgeInsets.symmetric(vertical: 8),
// // // // // // // // // // // // // // // // //       child: Text(
// // // // // // // // // // // // // // // // //         title,
// // // // // // // // // // // // // // // // //         style: const TextStyle(
// // // // // // // // // // // // // // // // //           fontSize: 16,
// // // // // // // // // // // // // // // // //           fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // // // //           color: Colors.black,
// // // // // // // // // // // // // // // // //         ),
// // // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // // // //   Widget _sideTitle(String title) {
// // // // // // // // // // // // // // // // //     return Padding(
// // // // // // // // // // // // // // // // //       padding: const EdgeInsets.symmetric(vertical: 6),
// // // // // // // // // // // // // // // // //       child: Text(
// // // // // // // // // // // // // // // // //         title,
// // // // // // // // // // // // // // // // //         style: const TextStyle(
// // // // // // // // // // // // // // // // //           fontSize: 16,
// // // // // // // // // // // // // // // // //           fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // // // //           color: Colors.white,
// // // // // // // // // // // // // // // // //         ),
// // // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // // // //   // ---------------- PDF Generator ----------------
// // // // // // // // // // // // // // // // //   Future<void> _generatePdf() async {
// // // // // // // // // // // // // // // // //     final pdf = pw.Document();
// // // // // // // // // // // // // // // // //     final profileImage = (await rootBundle.load(
// // // // // // // // // // // // // // // // //       "images/b.png",
// // // // // // // // // // // // // // // // //     )).buffer.asUint8List();

// // // // // // // // // // // // // // // // //     pdf.addPage(
// // // // // // // // // // // // // // // // //       pw.Page(
// // // // // // // // // // // // // // // // //         margin: const pw.EdgeInsets.all(20),
// // // // // // // // // // // // // // // // //         build: (pw.Context context) {
// // // // // // // // // // // // // // // // //           return pw.Row(
// // // // // // // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // // // //               // Left side
// // // // // // // // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // // // // // // // //                 flex: 3,
// // // // // // // // // // // // // // // // //                 child: pw.Column(
// // // // // // // // // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // // //                   children: [
// // // // // // // // // // // // // // // // //                     pw.Row(
// // // // // // // // // // // // // // // // //                       children: [
// // // // // // // // // // // // // // // // //                         pw.Container(
// // // // // // // // // // // // // // // // //                           width: 80,
// // // // // // // // // // // // // // // // //                           height: 80,
// // // // // // // // // // // // // // // // //                           decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // // // //                             shape: pw.BoxShape.circle,
// // // // // // // // // // // // // // // // //                             image: pw.DecorationImage(
// // // // // // // // // // // // // // // // //                               image: pw.MemoryImage(profileImage),
// // // // // // // // // // // // // // // // //                               fit: pw.BoxFit.cover,
// // // // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // // // //                         pw.SizedBox(width: 16),
// // // // // // // // // // // // // // // // //                         pw.Column(
// // // // // // // // // // // // // // // // //                           crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // // //                           children: [
// // // // // // // // // // // // // // // // //                             pw.Text(
// // // // // // // // // // // // // // // // //                               fullName,
// // // // // // // // // // // // // // // // //                               style: pw.TextStyle(
// // // // // // // // // // // // // // // // //                                 fontSize: 22,
// // // // // // // // // // // // // // // // //                                 fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // // // //                             pw.Text(
// // // // // // // // // // // // // // // // //                               jobTitle,
// // // // // // // // // // // // // // // // //                               style: pw.TextStyle(color: PdfColors.grey),
// // // // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // // // //                           ],
// // // // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // // // //                       ],
// // // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // // // // // // // // // //                     _pdfSectionTitle("Summary"),
// // // // // // // // // // // // // // // // //                     pw.Text(summary),
// // // // // // // // // // // // // // // // //                     pw.SizedBox(height: 20),
// // // // // // // // // // // // // // // // //                     _pdfSectionTitle("Skills & Strengths"),
// // // // // // // // // // // // // // // // //                     pw.Wrap(
// // // // // // // // // // // // // // // // //                       spacing: 10,
// // // // // // // // // // // // // // // // //                       runSpacing: 5,
// // // // // // // // // // // // // // // // //                       children: skills
// // // // // // // // // // // // // // // // //                           .map(
// // // // // // // // // // // // // // // // //                             (s) => pw.Container(
// // // // // // // // // // // // // // // // //                               padding: const pw.EdgeInsets.symmetric(
// // // // // // // // // // // // // // // // //                                 horizontal: 6,
// // // // // // // // // // // // // // // // //                                 vertical: 2,
// // // // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // // // //                               decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // // // //                                 color: PdfColors.grey300,
// // // // // // // // // // // // // // // // //                                 borderRadius: pw.BorderRadius.circular(4),
// // // // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // // // //                               child: pw.Text(
// // // // // // // // // // // // // // // // //                                 s,
// // // // // // // // // // // // // // // // //                                 style: const pw.TextStyle(fontSize: 10),
// // // // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // // // //                           )
// // // // // // // // // // // // // // // // //                           .toList(),
// // // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // // //                     pw.SizedBox(height: 20),
// // // // // // // // // // // // // // // // //                     _pdfSectionTitle("Experience - 13 Years"),
// // // // // // // // // // // // // // // // //                     for (var exp in experiences) ...[
// // // // // // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // // // // // //                         exp["title"]!,
// // // // // // // // // // // // // // // // //                         style: pw.TextStyle(
// // // // // // // // // // // // // // // // //                           fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // // // //                           fontSize: 14,
// // // // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // // // // // //                         "${exp["company"]} | ${exp["duration"]}",
// // // // // // // // // // // // // // // // //                         style: pw.TextStyle(color: PdfColors.grey),
// // // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // // //                       pw.SizedBox(height: 8),
// // // // // // // // // // // // // // // // //                       pw.Column(
// // // // // // // // // // // // // // // // //                         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // // //                         children: (exp["points"] as List<String>)
// // // // // // // // // // // // // // // // //                             .map((p) => pw.Bullet(text: p))
// // // // // // // // // // // // // // // // //                             .toList(),
// // // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // // // // // // //                     ],
// // // // // // // // // // // // // // // // //                   ],
// // // // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // // //               // Right side blue column
// // // // // // // // // // // // // // // // //               pw.Container(
// // // // // // // // // // // // // // // // //                 width: 180,
// // // // // // // // // // // // // // // // //                 color: PdfColors.blue900,
// // // // // // // // // // // // // // // // //                 padding: const pw.EdgeInsets.all(16),
// // // // // // // // // // // // // // // // //                 child: pw.Column(
// // // // // // // // // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // // //                   children: [
// // // // // // // // // // // // // // // // //                     _pdfSideTitle("Contact Info"),
// // // // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // // // //                       "Atlanta GA, USA",
// // // // // // // // // // // // // // // // //                       style: const pw.TextStyle(color: PdfColors.white),
// // // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // // // //                       "KentF@gmail.com",
// // // // // // // // // // // // // // // // //                       style: const pw.TextStyle(color: PdfColors.white),
// // // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // // // //                       "678-887-5307",
// // // // // // // // // // // // // // // // //                       style: const pw.TextStyle(color: PdfColors.white),
// // // // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // // // // // // // // // //                     _pdfSideTitle("Education"),
// // // // // // // // // // // // // // // // //                     for (var edu in education) ...[
// // // // // // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // // // // // //                         edu["school"]!,
// // // // // // // // // // // // // // // // //                         style: pw.TextStyle(
// // // // // // // // // // // // // // // // //                           fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // // // //                           color: PdfColors.white,
// // // // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // // // // // //                         edu["degree"]!,
// // // // // // // // // // // // // // // // //                         style: const pw.TextStyle(color: PdfColors.white),
// // // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // // // // // //                         edu["gpa"]!,
// // // // // // // // // // // // // // // // //                         style: const pw.TextStyle(color: PdfColors.white),
// // // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // // //                       pw.SizedBox(height: 8),
// // // // // // // // // // // // // // // // //                     ],
// // // // // // // // // // // // // // // // //                     _pdfSideTitle("Certifications"),
// // // // // // // // // // // // // // // // //                     for (var c in certifications)
// // // // // // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // // // // // //                         c,
// // // // // // // // // // // // // // // // //                         style: const pw.TextStyle(color: PdfColors.white),
// // // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // // // // // // // // // //                     _pdfSideTitle("Languages"),
// // // // // // // // // // // // // // // // //                     for (var l in languages)
// // // // // // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // // // // // //                         l,
// // // // // // // // // // // // // // // // //                         style: const pw.TextStyle(color: PdfColors.white),
// // // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // // //                   ],
// // // // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // // // //           );
// // // // // // // // // // // // // // // // //         },
// // // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // // //     );

// // // // // // // // // // // // // // // // //     await Printing.layoutPdf(
// // // // // // // // // // // // // // // // //       onLayout: (PdfPageFormat format) async => pdf.save(),
// // // // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // // // //   pw.Widget _pdfSectionTitle(String title) {
// // // // // // // // // // // // // // // // //     return pw.Padding(
// // // // // // // // // // // // // // // // //       padding: const pw.EdgeInsets.symmetric(vertical: 8),
// // // // // // // // // // // // // // // // //       child: pw.Text(
// // // // // // // // // // // // // // // // //         title.toUpperCase(),
// // // // // // // // // // // // // // // // //         style: pw.TextStyle(
// // // // // // // // // // // // // // // // //           fontSize: 14,
// // // // // // // // // // // // // // // // //           fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // // // //           color: PdfColors.black,
// // // // // // // // // // // // // // // // //         ),
// // // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // // // //   pw.Widget _pdfSideTitle(String title) {
// // // // // // // // // // // // // // // // //     return pw.Padding(
// // // // // // // // // // // // // // // // //       padding: const pw.EdgeInsets.symmetric(vertical: 6),
// // // // // // // // // // // // // // // // //       child: pw.Text(
// // // // // // // // // // // // // // // // //         title,
// // // // // // // // // // // // // // // // //         style: pw.TextStyle(
// // // // // // // // // // // // // // // // //           fontSize: 14,
// // // // // // // // // // // // // // // // //           fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // // // //           color: PdfColors.white,
// // // // // // // // // // // // // // // // //         ),
// // // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // // // //   }
// // // // // // // // // // // // // // // // // }

// // // // // // // // // // // // // // // // import 'dart:typed_data';
// // // // // // // // // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // // // // // // // // import 'package:flutter/services.dart' show rootBundle;
// // // // // // // // // // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // // // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // // // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // // // // // // // // // class DemoScreen extends StatelessWidget {
// // // // // // // // // // // // // // // //   const DemoScreen({super.key});

// // // // // // // // // // // // // // // //   @override
// // // // // // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // // // // // //     return Scaffold(
// // // // // // // // // // // // // // // //       appBar: AppBar(
// // // // // // // // // // // // // // // //         title: const Text("My Resume"),
// // // // // // // // // // // // // // // //         actions: [
// // // // // // // // // // // // // // // //           IconButton(
// // // // // // // // // // // // // // // //             icon: const Icon(Icons.print),
// // // // // // // // // // // // // // // //             onPressed: () async {
// // // // // // // // // // // // // // // //               final pdf = await _generatePdf();
// // // // // // // // // // // // // // // //               await Printing.layoutPdf(onLayout: (format) async => pdf);
// // // // // // // // // // // // // // // //             },
// // // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // //       body: Row(
// // // // // // // // // // // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //         children: [
// // // // // // // // // // // // // // // //           // LEFT MAIN CONTENT
// // // // // // // // // // // // // // // //           Expanded(
// // // // // // // // // // // // // // // //             flex: 3,
// // // // // // // // // // // // // // // //             child: Padding(
// // // // // // // // // // // // // // // //               padding: const EdgeInsets.all(16),
// // // // // // // // // // // // // // // //               child: ListView(
// // // // // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // // // // //                   Row(
// // // // // // // // // // // // // // // //                     crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                     children: [
// // // // // // // // // // // // // // // //                       const CircleAvatar(
// // // // // // // // // // // // // // // //                         radius: 40,
// // // // // // // // // // // // // // // //                         backgroundImage: AssetImage("assets/profile.jpg"),
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                       const SizedBox(width: 16),
// // // // // // // // // // // // // // // //                       Column(
// // // // // // // // // // // // // // // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                         children: const [
// // // // // // // // // // // // // // // //                           Text(
// // // // // // // // // // // // // // // //                             "Sabastian Fantastic",
// // // // // // // // // // // // // // // //                             style: TextStyle(
// // // // // // // // // // // // // // // //                               fontSize: 24,
// // // // // // // // // // // // // // // //                               fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // // //                           Text(
// // // // // // // // // // // // // // // //                             "Portfolio Seller | IBM Watson Customer",
// // // // // // // // // // // // // // // //                             style: TextStyle(color: Colors.grey),
// // // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // // //                         ],
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                     ],
// // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // // // // // //                   const Text(
// // // // // // // // // // // // // // // //                     "Technology, data and account management ... (About text here)",
// // // // // // // // // // // // // // // //                     style: TextStyle(fontSize: 14),
// // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // //                   const SizedBox(height: 24),
// // // // // // // // // // // // // // // //                   _sectionHeader(Icons.star, "Skills & Strengths"),
// // // // // // // // // // // // // // // //                   const SizedBox(height: 8),
// // // // // // // // // // // // // // // //                   Row(
// // // // // // // // // // // // // // // //                     children: const [
// // // // // // // // // // // // // // // //                       Expanded(
// // // // // // // // // // // // // // // //                         child: Column(
// // // // // // // // // // // // // // // //                           crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                           children: [
// // // // // // // // // // // // // // // //                             Text("• Risk"),
// // // // // // // // // // // // // // // //                             Text("• Business Analysis"),
// // // // // // // // // // // // // // // //                             Text("• Teamwork"),
// // // // // // // // // // // // // // // //                           ],
// // // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                       Expanded(
// // // // // // // // // // // // // // // //                         child: Column(
// // // // // // // // // // // // // // // //                           crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                           children: [
// // // // // // // // // // // // // // // //                             Text("• Data Visualization"),
// // // // // // // // // // // // // // // //                             Text("• Digital Analytics"),
// // // // // // // // // // // // // // // //                             Text("• Digital Marketing"),
// // // // // // // // // // // // // // // //                           ],
// // // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                       Expanded(
// // // // // // // // // // // // // // // //                         child: Column(
// // // // // // // // // // // // // // // //                           crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                           children: [
// // // // // // // // // // // // // // // //                             Text("• ETL"),
// // // // // // // // // // // // // // // //                             Text("• Business Forecasting"),
// // // // // // // // // // // // // // // //                             Text("• Photoshop"),
// // // // // // // // // // // // // // // //                           ],
// // // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                     ],
// // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // //                   const SizedBox(height: 24),
// // // // // // // // // // // // // // // //                   _sectionHeader(Icons.work, "Experience - 13 years"),
// // // // // // // // // // // // // // // //                   const SizedBox(height: 8),
// // // // // // // // // // // // // // // //                   _experienceItem(
// // // // // // // // // // // // // // // //                     "Account Executive | Watson Supply Chain",
// // // // // // // // // // // // // // // //                     "IBM, Atlanta, USA | Jan 2018 – Dec 2020",
// // // // // // // // // // // // // // // //                     "Manage clients... (details here)",
// // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // //                   _experienceItem(
// // // // // // // // // // // // // // // //                     "Partner",
// // // // // // // // // // // // // // // //                     "TGTG, Atlanta, USA | Jan 2011 – Dec 2017",
// // // // // // // // // // // // // // // //                     "Built and grew... (details here)",
// // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // //                   _experienceItem(
// // // // // // // // // // // // // // // //                     "Founder | CEO",
// // // // // // // // // // // // // // // //                     "MindScript IT Networks, Lahore, Pakistan | Mar 2005 – Aug 2011",
// // // // // // // // // // // // // // // //                     "Led performance... (details here)",
// // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // //                   _experienceItem(
// // // // // // // // // // // // // // // //                     "Sales",
// // // // // // // // // // // // // // // //                     "IBM, Washington, USA | Mar 2003 – Mar 2005",
// // // // // // // // // // // // // // // //                     "Sold software... (details here)",
// // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // //                 ],
// // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // // //           ),

// // // // // // // // // // // // // // // //           // RIGHT SIDEBAR
// // // // // // // // // // // // // // // //           Container(
// // // // // // // // // // // // // // // //             width: 200,
// // // // // // // // // // // // // // // //             color: Colors.blue.shade900,
// // // // // // // // // // // // // // // //             padding: const EdgeInsets.all(16),
// // // // // // // // // // // // // // // //             child: ListView(
// // // // // // // // // // // // // // // //               children: const [
// // // // // // // // // // // // // // // //                 _sidebarHeader("Contact Info"),
// // // // // // // // // // // // // // // //                 Text("Atlanta GA, USA"),
// // // // // // // // // // // // // // // //                 Text("sabastian@gmail.com"),
// // // // // // // // // // // // // // // //                 Text("267 498 5399"),
// // // // // // // // // // // // // // // //                 SizedBox(height: 16),
// // // // // // // // // // // // // // // //                 _sidebarHeader("Education"),
// // // // // // // // // // // // // // // //                 Text("Georgia State University\nMBA (2012)"),
// // // // // // // // // // // // // // // //                 Text("George Tech University\nBSc Analytics (2007)"),
// // // // // // // // // // // // // // // //                 SizedBox(height: 16),
// // // // // // // // // // // // // // // //                 _sidebarHeader("Certifications"),
// // // // // // // // // // // // // // // //                 Text("Google Analytics"),
// // // // // // // // // // // // // // // //                 SizedBox(height: 16),
// // // // // // // // // // // // // // // //                 _sidebarHeader("Awards"),
// // // // // // // // // // // // // // // //                 Text("Things Flight | 2015"),
// // // // // // // // // // // // // // // //                 Text("Brain Award | 2013"),
// // // // // // // // // // // // // // // //                 SizedBox(height: 16),
// // // // // // // // // // // // // // // //                 _sidebarHeader("Portfolio Website"),
// // // // // // // // // // // // // // // //                 Text("linkedin/xyz"),
// // // // // // // // // // // // // // // //                 SizedBox(height: 16),
// // // // // // // // // // // // // // // //                 _sidebarHeader("Languages"),
// // // // // // // // // // // // // // // //                 Text("English - Native"),
// // // // // // // // // // // // // // // //                 Text("Spanish - Advanced"),
// // // // // // // // // // // // // // // //                 SizedBox(height: 16),
// // // // // // // // // // // // // // // //                 _sidebarHeader("Hobbies"),
// // // // // // // // // // // // // // // //                 Text("Running"),
// // // // // // // // // // // // // // // //                 Text("Surfing"),
// // // // // // // // // // // // // // // //                 Text("Football"),
// // // // // // // // // // // // // // // //               ],
// // // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // // //   // ---------- PDF Generator ----------
// // // // // // // // // // // // // // // //   static Future<Uint8List> _generatePdf() async {
// // // // // // // // // // // // // // // //     final pdf = pw.Document();
// // // // // // // // // // // // // // // //     final profileImage = pw.MemoryImage(
// // // // // // // // // // // // // // // //       (await rootBundle.load("assets/profile.jpg")).buffer.asUint8List(),
// // // // // // // // // // // // // // // //     );

// // // // // // // // // // // // // // // //     pdf.addPage(
// // // // // // // // // // // // // // // //       pw.Page(
// // // // // // // // // // // // // // // //         build: (pw.Context context) {
// // // // // // // // // // // // // // // //           return pw.Row(
// // // // // // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // // //               // LEFT MAIN CONTENT
// // // // // // // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // // // // // // //                 flex: 3,
// // // // // // // // // // // // // // // //                 child: pw.Padding(
// // // // // // // // // // // // // // // //                   padding: const pw.EdgeInsets.all(16),
// // // // // // // // // // // // // // // //                   child: pw.Column(
// // // // // // // // // // // // // // // //                     crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                     children: [
// // // // // // // // // // // // // // // //                       pw.Row(
// // // // // // // // // // // // // // // //                         children: [
// // // // // // // // // // // // // // // //                           pw.Container(
// // // // // // // // // // // // // // // //                             width: 80,
// // // // // // // // // // // // // // // //                             height: 80,
// // // // // // // // // // // // // // // //                             decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // // //                               shape: pw.BoxShape.circle,
// // // // // // // // // // // // // // // //                               image: pw.DecorationImage(
// // // // // // // // // // // // // // // //                                 image: profileImage,
// // // // // // // // // // // // // // // //                                 fit: pw.BoxFit.cover,
// // // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // // //                           pw.SizedBox(width: 16),
// // // // // // // // // // // // // // // //                           pw.Column(
// // // // // // // // // // // // // // // //                             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                             children: [
// // // // // // // // // // // // // // // //                               pw.Text(
// // // // // // // // // // // // // // // //                                 "Sabastian Fantastic",
// // // // // // // // // // // // // // // //                                 style: pw.TextStyle(
// // // // // // // // // // // // // // // //                                   fontSize: 22,
// // // // // // // // // // // // // // // //                                   fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // // //                                 ),
// // // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // // //                               pw.Text(
// // // // // // // // // // // // // // // //                                 "Portfolio Seller | IBM Watson Customer",
// // // // // // // // // // // // // // // //                                 style: const pw.TextStyle(
// // // // // // // // // // // // // // // //                                   color: PdfColors.grey,
// // // // // // // // // // // // // // // //                                 ),
// // // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // // //                             ],
// // // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // // //                         ],
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // // // // //                         "Technology, data and account management ... (About text here)",
// // // // // // // // // // // // // // // //                         style: const pw.TextStyle(fontSize: 12),
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                       pw.SizedBox(height: 24),
// // // // // // // // // // // // // // // //                       _pdfSectionHeader("Skills & Strengths"),
// // // // // // // // // // // // // // // //                       pw.SizedBox(height: 8),
// // // // // // // // // // // // // // // //                       pw.Row(
// // // // // // // // // // // // // // // //                         children: [
// // // // // // // // // // // // // // // //                           pw.Expanded(
// // // // // // // // // // // // // // // //                             child: pw.Column(
// // // // // // // // // // // // // // // //                               crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                               children: [
// // // // // // // // // // // // // // // //                                 pw.Text("• Risk"),
// // // // // // // // // // // // // // // //                                 pw.Text("• Business Analysis"),
// // // // // // // // // // // // // // // //                                 pw.Text("• Teamwork"),
// // // // // // // // // // // // // // // //                               ],
// // // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // // //                           pw.Expanded(
// // // // // // // // // // // // // // // //                             child: pw.Column(
// // // // // // // // // // // // // // // //                               crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                               children: [
// // // // // // // // // // // // // // // //                                 pw.Text("• Data Visualization"),
// // // // // // // // // // // // // // // //                                 pw.Text("• Digital Analytics"),
// // // // // // // // // // // // // // // //                                 pw.Text("• Digital Marketing"),
// // // // // // // // // // // // // // // //                               ],
// // // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // // //                           pw.Expanded(
// // // // // // // // // // // // // // // //                             child: pw.Column(
// // // // // // // // // // // // // // // //                               crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                               children: [
// // // // // // // // // // // // // // // //                                 pw.Text("• ETL"),
// // // // // // // // // // // // // // // //                                 pw.Text("• Business Forecasting"),
// // // // // // // // // // // // // // // //                                 pw.Text("• Photoshop"),
// // // // // // // // // // // // // // // //                               ],
// // // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // // //                         ],
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                       pw.SizedBox(height: 24),
// // // // // // // // // // // // // // // //                       _pdfSectionHeader("Experience - 13 years"),
// // // // // // // // // // // // // // // //                       _pdfExperienceItem(
// // // // // // // // // // // // // // // //                         "Account Executive | Watson Supply Chain",
// // // // // // // // // // // // // // // //                         "IBM, Atlanta, USA | Jan 2018 – Dec 2020",
// // // // // // // // // // // // // // // //                         "Manage clients... (details here)",
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                       _pdfExperienceItem(
// // // // // // // // // // // // // // // //                         "Partner",
// // // // // // // // // // // // // // // //                         "TGTG, Atlanta, USA | Jan 2011 – Dec 2017",
// // // // // // // // // // // // // // // //                         "Built and grew... (details here)",
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                       _pdfExperienceItem(
// // // // // // // // // // // // // // // //                         "Founder | CEO",
// // // // // // // // // // // // // // // //                         "MindScript IT Networks, Lahore, Pakistan | Mar 2005 – Aug 2011",
// // // // // // // // // // // // // // // //                         "Led performance... (details here)",
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                       _pdfExperienceItem(
// // // // // // // // // // // // // // // //                         "Sales",
// // // // // // // // // // // // // // // //                         "IBM, Washington, USA | Mar 2003 – Mar 2005",
// // // // // // // // // // // // // // // //                         "Sold software... (details here)",
// // // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // // //                     ],
// // // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // //               // RIGHT SIDEBAR
// // // // // // // // // // // // // // // //               pw.Container(
// // // // // // // // // // // // // // // //                 width: 180,
// // // // // // // // // // // // // // // //                 color: PdfColors.blue900,
// // // // // // // // // // // // // // // //                 padding: const pw.EdgeInsets.all(16),
// // // // // // // // // // // // // // // //                 child: pw.Column(
// // // // // // // // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //                   children: [
// // // // // // // // // // // // // // // //                     _pdfSidebarHeader("Contact Info"),
// // // // // // // // // // // // // // // //                     pw.Text("Atlanta GA, USA"),
// // // // // // // // // // // // // // // //                     pw.Text("sabastian@gmail.com"),
// // // // // // // // // // // // // // // //                     pw.Text("267 498 5399"),
// // // // // // // // // // // // // // // //                     pw.SizedBox(height: 12),
// // // // // // // // // // // // // // // //                     _pdfSidebarHeader("Education"),
// // // // // // // // // // // // // // // //                     pw.Text("Georgia State University\nMBA (2012)"),
// // // // // // // // // // // // // // // //                     pw.Text("George Tech University\nBSc Analytics (2007)"),
// // // // // // // // // // // // // // // //                     pw.SizedBox(height: 12),
// // // // // // // // // // // // // // // //                     _pdfSidebarHeader("Certifications"),
// // // // // // // // // // // // // // // //                     pw.Text("Google Analytics"),
// // // // // // // // // // // // // // // //                     pw.SizedBox(height: 12),
// // // // // // // // // // // // // // // //                     _pdfSidebarHeader("Awards"),
// // // // // // // // // // // // // // // //                     pw.Text("Things Flight | 2015"),
// // // // // // // // // // // // // // // //                     pw.Text("Brain Award | 2013"),
// // // // // // // // // // // // // // // //                     pw.SizedBox(height: 12),
// // // // // // // // // // // // // // // //                     _pdfSidebarHeader("Portfolio Website"),
// // // // // // // // // // // // // // // //                     pw.Text("linkedin/xyz"),
// // // // // // // // // // // // // // // //                     pw.SizedBox(height: 12),
// // // // // // // // // // // // // // // //                     _pdfSidebarHeader("Languages"),
// // // // // // // // // // // // // // // //                     pw.Text("English - Native"),
// // // // // // // // // // // // // // // //                     pw.Text("Spanish - Advanced"),
// // // // // // // // // // // // // // // //                     pw.SizedBox(height: 12),
// // // // // // // // // // // // // // // //                     _pdfSidebarHeader("Hobbies"),
// // // // // // // // // // // // // // // //                     pw.Text("Running"),
// // // // // // // // // // // // // // // //                     pw.Text("Surfing"),
// // // // // // // // // // // // // // // //                     pw.Text("Football"),
// // // // // // // // // // // // // // // //                   ],
// // // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // // //           );
// // // // // // // // // // // // // // // //         },
// // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // //     );

// // // // // // // // // // // // // // // //     return pdf.save();
// // // // // // // // // // // // // // // //   }
// // // // // // // // // // // // // // // // }

// // // // // // // // // // // // // // // // // ---------- Flutter Helpers ----------
// // // // // // // // // // // // // // // // Widget _sectionHeader(IconData icon, String title) {
// // // // // // // // // // // // // // // //   return Row(
// // // // // // // // // // // // // // // //     children: [
// // // // // // // // // // // // // // // //       Icon(icon, color: Colors.blue.shade900),
// // // // // // // // // // // // // // // //       const SizedBox(width: 8),
// // // // // // // // // // // // // // // //       Text(
// // // // // // // // // // // // // // // //         title,
// // // // // // // // // // // // // // // //         style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // //     ],
// // // // // // // // // // // // // // // //   );
// // // // // // // // // // // // // // // // }

// // // // // // // // // // // // // // // // Widget _experienceItem(String title, String date, String desc) {
// // // // // // // // // // // // // // // //   return Padding(
// // // // // // // // // // // // // // // //     padding: const EdgeInsets.symmetric(vertical: 8),
// // // // // // // // // // // // // // // //     child: Column(
// // // // // // // // // // // // // // // //       crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //       children: [
// // // // // // // // // // // // // // // //         Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
// // // // // // // // // // // // // // // //         Text(date, style: const TextStyle(color: Colors.grey)),
// // // // // // // // // // // // // // // //         Text(desc),
// // // // // // // // // // // // // // // //       ],
// // // // // // // // // // // // // // // //     ),
// // // // // // // // // // // // // // // //   );
// // // // // // // // // // // // // // // // }

// // // // // // // // // // // // // // // // class _sidebarHeader extends StatelessWidget {
// // // // // // // // // // // // // // // //   final String text;
// // // // // // // // // // // // // // // //   const _sidebarHeader(this.text);

// // // // // // // // // // // // // // // //   @override
// // // // // // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // // // // // //     return Padding(
// // // // // // // // // // // // // // // //       padding: const EdgeInsets.only(bottom: 4),
// // // // // // // // // // // // // // // //       child: Text(
// // // // // // // // // // // // // // // //         text,
// // // // // // // // // // // // // // // //         style: const TextStyle(
// // // // // // // // // // // // // // // //           color: Colors.white,
// // // // // // // // // // // // // // // //           fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // // //           fontSize: 16,
// // // // // // // // // // // // // // // //         ),
// // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // // //   }
// // // // // // // // // // // // // // // // }

// // // // // // // // // // // // // // // // // ---------- PDF Helpers ----------
// // // // // // // // // // // // // // // // pw.Widget _pdfSectionHeader(String title) {
// // // // // // // // // // // // // // // //   return pw.Row(
// // // // // // // // // // // // // // // //     children: [
// // // // // // // // // // // // // // // //       pw.Text(
// // // // // // // // // // // // // // // //         title,
// // // // // // // // // // // // // // // //         style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
// // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // //     ],
// // // // // // // // // // // // // // // //   );
// // // // // // // // // // // // // // // // }

// // // // // // // // // // // // // // // // pw.Widget _pdfExperienceItem(String title, String date, String desc) {
// // // // // // // // // // // // // // // //   return pw.Padding(
// // // // // // // // // // // // // // // //     padding: const pw.EdgeInsets.symmetric(vertical: 6),
// // // // // // // // // // // // // // // //     child: pw.Column(
// // // // // // // // // // // // // // // //       crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // // //       children: [
// // // // // // // // // // // // // // // //         pw.Text(title, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
// // // // // // // // // // // // // // // //         pw.Text(date, style: const pw.TextStyle(color: PdfColors.grey)),
// // // // // // // // // // // // // // // //         pw.Text(desc),
// // // // // // // // // // // // // // // //       ],
// // // // // // // // // // // // // // // //     ),
// // // // // // // // // // // // // // // //   );
// // // // // // // // // // // // // // // // }

// // // // // // // // // // // // // // // // pw.Widget _pdfSidebarHeader(String text) {
// // // // // // // // // // // // // // // //   return pw.Padding(
// // // // // // // // // // // // // // // //     padding: const pw.EdgeInsets.only(bottom: 4),
// // // // // // // // // // // // // // // //     child: pw.Text(
// // // // // // // // // // // // // // // //       text,
// // // // // // // // // // // // // // // //       style: pw.TextStyle(
// // // // // // // // // // // // // // // //         color: PdfColors.white,
// // // // // // // // // // // // // // // //         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // // //         fontSize: 14,
// // // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // // //     ),
// // // // // // // // // // // // // // // //   );
// // // // // // // // // // // // // // // // }

// // // // // // // // // // // // // // // import 'dart:typed_data';
// // // // // // // // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // // // // // // // // class Resume3Screen extends StatelessWidget {
// // // // // // // // // // // // // // //   Resume3Screen({super.key});

// // // // // // // // // // // // // // //   // ------------ Resume Data ------------
// // // // // // // // // // // // // // //   final String fullName = "Sabastian Fantastic";
// // // // // // // // // // // // // // //   final String jobTitle = "Portfolio Seller | IBM Watson Customer";
// // // // // // // // // // // // // // //   final String about =
// // // // // // // // // // // // // // //       "Technology, data and account management come together to form the essence of my professional life. "
// // // // // // // // // // // // // // //       "I’ve worked with many companies over the years to help them scale and succeed. "
// // // // // // // // // // // // // // //       "I’m skilled in data representation, social marketing, training teams and leading professional relationships. "
// // // // // // // // // // // // // // //       "Being more versatile outside of the business building process, I offer a unique and reliable suitability to clients.";

// // // // // // // // // // // // // // //   final String contactInfo =
// // // // // // // // // // // // // // //       "Atlanta GA, USA\nSabafant@gmail.com\nlinkedin.com/saba\n+82-837-5930";

// // // // // // // // // // // // // // //   final List<String> skills = [
// // // // // // // // // // // // // // //     "Java",
// // // // // // // // // // // // // // //     "Business Analytics",
// // // // // // // // // // // // // // //     "Tableau",
// // // // // // // // // // // // // // //     "Data Visualization",
// // // // // // // // // // // // // // //     "Data Analysis",
// // // // // // // // // // // // // // //     "Digital Marketing",
// // // // // // // // // // // // // // //     "ETL",
// // // // // // // // // // // // // // //     "Google AdWords",
// // // // // // // // // // // // // // //     "Photoshopping",
// // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // //   final List<Map<String, String>> experience = [
// // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // //       "title": "Account Executive | Watson Supply Chain",
// // // // // // // // // // // // // // //       "location": "Atlanta, USA",
// // // // // // // // // // // // // // //       "date": "Jan 2018 – Apr 2020",
// // // // // // // // // // // // // // //       "desc":
// // // // // // // // // // // // // // //           "Planned, structured and implemented a new marketing program at IBM for since months. "
// // // // // // // // // // // // // // //           "Led a team of 12 account managers and 8 new clients in product strategy, which increased efficiency by 40%. "
// // // // // // // // // // // // // // //           "Delivered the Watson Supply Chain program in Watson AI, which was key in successful project completion. "
// // // // // // // // // // // // // // //           "Exceeded my annual sales target twice in 2018 and 2019.",
// // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // //       "title": "Partner",
// // // // // // // // // // // // // // //       "location": "TIFTO, Atlanta, Georgia",
// // // // // // // // // // // // // // //       "date": "Jul 2011 – Dec 2017",
// // // // // // // // // // // // // // //       "desc":
// // // // // // // // // // // // // // //           "Founded, developed and led the company. Managed a team of 40 employees and expanded into 3 new regions. "
// // // // // // // // // // // // // // //           "Led marketing strategy, key account development and financial planning.",
// // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // //     {
// // // // // // // // // // // // // // //       "title": "Founder | CEO",
// // // // // // // // // // // // // // //       "location": "MACROSFT IT NETWORKS, Lahore, Pakistan",
// // // // // // // // // // // // // // //       "date": "Mar 2006 – Aug 2011",
// // // // // // // // // // // // // // //       "desc":
// // // // // // // // // // // // // // //           "Led performance marketing, new business acquisition, team development, and other related functions.",
// // // // // // // // // // // // // // //     },
// // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // //   // ------------ Build PDF Document ------------
// // // // // // // // // // // // // // //   Future<Uint8List> _buildPdf(PdfPageFormat format) async {
// // // // // // // // // // // // // // //     final pdf = pw.Document();

// // // // // // // // // // // // // // //     pdf.addPage(
// // // // // // // // // // // // // // //       pw.Page(
// // // // // // // // // // // // // // //         pageFormat: format,
// // // // // // // // // // // // // // //         build: (context) {
// // // // // // // // // // // // // // //           return pw.Row(
// // // // // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // //               // LEFT SIDE (Main Info)
// // // // // // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // // // // // //                 flex: 3,
// // // // // // // // // // // // // // //                 child: pw.Padding(
// // // // // // // // // // // // // // //                   padding: const pw.EdgeInsets.all(16),
// // // // // // // // // // // // // // //                   child: pw.Column(
// // // // // // // // // // // // // // //                     crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                     children: [
// // // // // // // // // // // // // // //                       pw.Row(
// // // // // // // // // // // // // // //                         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                         children: [
// // // // // // // // // // // // // // //                           pw.Container(
// // // // // // // // // // // // // // //                             width: 60,
// // // // // // // // // // // // // // //                             height: 60,
// // // // // // // // // // // // // // //                             decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // //                               shape: pw.BoxShape.circle,
// // // // // // // // // // // // // // //                               color: PdfColors.grey300,
// // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // //                           pw.SizedBox(width: 16),
// // // // // // // // // // // // // // //                           pw.Column(
// // // // // // // // // // // // // // //                             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                             children: [
// // // // // // // // // // // // // // //                               pw.Text(
// // // // // // // // // // // // // // //                                 fullName,
// // // // // // // // // // // // // // //                                 style: pw.TextStyle(
// // // // // // // // // // // // // // //                                   fontSize: 20,
// // // // // // // // // // // // // // //                                   fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                                 ),
// // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // //                               pw.Text(
// // // // // // // // // // // // // // //                                 jobTitle,
// // // // // // // // // // // // // // //                                 style: pw.TextStyle(
// // // // // // // // // // // // // // //                                   fontSize: 12,
// // // // // // // // // // // // // // //                                   color: PdfColors.grey700,
// // // // // // // // // // // // // // //                                 ),
// // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // //                             ],
// // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // //                         ],
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // // // // //                       pw.Text(about, style: pw.TextStyle(fontSize: 10)),
// // // // // // // // // // // // // // //                       pw.SizedBox(height: 20),

// // // // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // // // //                         "Skills & Strengths",
// // // // // // // // // // // // // // //                         style: pw.TextStyle(
// // // // // // // // // // // // // // //                           fontSize: 14,
// // // // // // // // // // // // // // //                           fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                       pw.Wrap(
// // // // // // // // // // // // // // //                         spacing: 5,
// // // // // // // // // // // // // // //                         runSpacing: 5,
// // // // // // // // // // // // // // //                         children: skills
// // // // // // // // // // // // // // //                             .map(
// // // // // // // // // // // // // // //                               (s) => pw.Container(
// // // // // // // // // // // // // // //                                 padding: const pw.EdgeInsets.symmetric(
// // // // // // // // // // // // // // //                                   horizontal: 6,
// // // // // // // // // // // // // // //                                   vertical: 3,
// // // // // // // // // // // // // // //                                 ),
// // // // // // // // // // // // // // //                                 decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // //                                   borderRadius: pw.BorderRadius.circular(6),
// // // // // // // // // // // // // // //                                   color: PdfColors.grey300,
// // // // // // // // // // // // // // //                                 ),
// // // // // // // // // // // // // // //                                 child: pw.Text(
// // // // // // // // // // // // // // //                                   s,
// // // // // // // // // // // // // // //                                   style: pw.TextStyle(fontSize: 8),
// // // // // // // // // // // // // // //                                 ),
// // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // //                             )
// // // // // // // // // // // // // // //                             .toList(),
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                       pw.SizedBox(height: 20),

// // // // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // // // //                         "Experience - 13 years",
// // // // // // // // // // // // // // //                         style: pw.TextStyle(
// // // // // // // // // // // // // // //                           fontSize: 14,
// // // // // // // // // // // // // // //                           fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                       pw.SizedBox(height: 10),
// // // // // // // // // // // // // // //                       ...experience.map(
// // // // // // // // // // // // // // //                         (exp) => pw.Padding(
// // // // // // // // // // // // // // //                           padding: const pw.EdgeInsets.symmetric(vertical: 8.0),
// // // // // // // // // // // // // // //                           child: pw.Column(
// // // // // // // // // // // // // // //                             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                             children: [
// // // // // // // // // // // // // // //                               pw.Text(
// // // // // // // // // // // // // // //                                 exp["title"]!,
// // // // // // // // // // // // // // //                                 style: pw.TextStyle(
// // // // // // // // // // // // // // //                                   fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                                   fontSize: 12,
// // // // // // // // // // // // // // //                                 ),
// // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // //                               pw.Text(
// // // // // // // // // // // // // // //                                 "${exp["location"]} | ${exp["date"]}",
// // // // // // // // // // // // // // //                                 style: pw.TextStyle(
// // // // // // // // // // // // // // //                                   fontSize: 10,
// // // // // // // // // // // // // // //                                   color: PdfColors.grey700,
// // // // // // // // // // // // // // //                                 ),
// // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // //                               pw.SizedBox(height: 4),
// // // // // // // // // // // // // // //                               pw.Text(
// // // // // // // // // // // // // // //                                 exp["desc"]!,
// // // // // // // // // // // // // // //                                 style: pw.TextStyle(fontSize: 9),
// // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // //                             ],
// // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                     ],
// // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),

// // // // // // // // // // // // // // //               // RIGHT SIDE (Sidebar)
// // // // // // // // // // // // // // //               pw.Container(
// // // // // // // // // // // // // // //                 width: 180,
// // // // // // // // // // // // // // //                 color: PdfColor.fromInt(0xff0C2742), // ✅ Custom color here
// // // // // // // // // // // // // // //                 padding: const pw.EdgeInsets.all(16),
// // // // // // // // // // // // // // //                 child: pw.Column(
// // // // // // // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                   children: [
// // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // //                       "Contact Info",
// // // // // // // // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                         color: PdfColors.white,
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                     pw.SizedBox(height: 8),
// // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // //                       contactInfo,
// // // // // // // // // // // // // // //                       style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
// // // // // // // // // // // // // // //                     ),

// // // // // // // // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // //                       "Education",
// // // // // // // // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                         color: PdfColors.white,
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // //                       "Georgia State University\nBA in Business (2012)",
// // // // // // // // // // // // // // //                       style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                     pw.SizedBox(height: 6),
// // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // //                       "Georgia Tech University\nMBA (2015)",
// // // // // // // // // // // // // // //                       style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
// // // // // // // // // // // // // // //                     ),

// // // // // // // // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // //                       "Certifications",
// // // // // // // // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                         color: PdfColors.white,
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // //                       "Google Analytics",
// // // // // // // // // // // // // // //                       style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
// // // // // // // // // // // // // // //                     ),

// // // // // // // // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // //                       "Awards",
// // // // // // // // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                         color: PdfColors.white,
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // //                       "Things Right | 2015\nAward for Excellence",
// // // // // // // // // // // // // // //                       style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
// // // // // // // // // // // // // // //                     ),

// // // // // // // // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // //                       "Languages",
// // // // // // // // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                         color: PdfColors.white,
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // //                       "English – Native\nUrdu – Fluent\nFrench – Beginner",
// // // // // // // // // // // // // // //                       style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
// // // // // // // // // // // // // // //                     ),

// // // // // // // // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // //                       "Hobbies",
// // // // // // // // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                         color: PdfColors.white,
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // //                       "Reading\nRunning\nSurfing",
// // // // // // // // // // // // // // //                       style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                   ],
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // //           );
// // // // // // // // // // // // // // //         },
// // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // //     );

// // // // // // // // // // // // // // //     return pdf.save();
// // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // //   // ------------ Flutter UI (Preview) ------------
// // // // // // // // // // // // // // //   @override
// // // // // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // // // // //     return Scaffold(
// // // // // // // // // // // // // // //       appBar: AppBar(
// // // // // // // // // // // // // // //         title: const Text("Resume"),
// // // // // // // // // // // // // // //         actions: [
// // // // // // // // // // // // // // //           IconButton(
// // // // // // // // // // // // // // //             icon: const Icon(Icons.print),
// // // // // // // // // // // // // // //             onPressed: () async {
// // // // // // // // // // // // // // //               await Printing.layoutPdf(onLayout: _buildPdf);
// // // // // // // // // // // // // // //             },
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // //       body: Center(
// // // // // // // // // // // // // // //         child: Text(
// // // // // // // // // // // // // // //           "This is where your Flutter resume UI goes.\nPress Print to export same design as PDF.",
// // // // // // // // // // // // // // //           textAlign: TextAlign.center,
// // // // // // // // // // // // // // //         ),
// // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // // }\\\\\

// // // // // // // // // // // // // // // import 'dart:typed_data';
// // // // // // // // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // // // // // // // // class DemoScreen extends StatelessWidget {
// // // // // // // // // // // // // // //   DemoScreen({super.key});

// // // // // // // // // // // // // // //   // ------------------ DATA ------------------
// // // // // // // // // // // // // // //   final String fullName = "Sabastian Fantastic";
// // // // // // // // // // // // // // //   final String jobTitle = "Portfolio Seller | IBM Watson Customer";
// // // // // // // // // // // // // // //   final String about =
// // // // // // // // // // // // // // //       "Technology, data and account management come together to form the essence of my professional life. "
// // // // // // // // // // // // // // //       "I’ve worked with many companies over the years to help them scale and succeed. "
// // // // // // // // // // // // // // //       "I’m skilled in data representation, social marketing, training teams and leading professional relationships. "
// // // // // // // // // // // // // // //       "Being more versatile outside of the business building process, I offer a unique and reliable suitability to clients.";

// // // // // // // // // // // // // // //   final String contactInfo =
// // // // // // // // // // // // // // //       "Atlanta GA, USA\nSabafant@gmail.com\nlinkedin.com/saba\n+82-837-5930";

// // // // // // // // // // // // // // //   final List<String> skills = [
// // // // // // // // // // // // // // //     "Java",
// // // // // // // // // // // // // // //     "Business Analytics",
// // // // // // // // // // // // // // //     "Tableau",
// // // // // // // // // // // // // // //     "Data Visualization",
// // // // // // // // // // // // // // //     "Data Analysis",
// // // // // // // // // // // // // // //     "Digital Marketing",
// // // // // // // // // // // // // // //     "ETL",
// // // // // // // // // // // // // // //     "Google AdWords",
// // // // // // // // // // // // // // //     "Photoshopping",
// // // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // // //   // ------------------ PDF Generator ------------------
// // // // // // // // // // // // // // //   Future<Uint8List> _buildPdf(PdfPageFormat format) async {
// // // // // // // // // // // // // // //     final pdf = pw.Document();

// // // // // // // // // // // // // // //     // ✅ Load profile image from assets
// // // // // // // // // // // // // // //     final profileImage = await imageFromAssetBundle("assets/boy.png");

// // // // // // // // // // // // // // //     pdf.addPage(
// // // // // // // // // // // // // // //       pw.Page(
// // // // // // // // // // // // // // //         pageFormat: format,
// // // // // // // // // // // // // // //         build: (context) {
// // // // // // // // // // // // // // //           return pw.Row(
// // // // // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // // //               // LEFT SIDE
// // // // // // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // // // // // //                 flex: 3,
// // // // // // // // // // // // // // //                 child: pw.Padding(
// // // // // // // // // // // // // // //                   padding: const pw.EdgeInsets.all(16),
// // // // // // // // // // // // // // //                   child: pw.Column(
// // // // // // // // // // // // // // //                     crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                     children: [
// // // // // // // // // // // // // // //                       pw.Row(
// // // // // // // // // // // // // // //                         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                         children: [
// // // // // // // // // // // // // // //                           pw.Container(
// // // // // // // // // // // // // // //                             width: 60,
// // // // // // // // // // // // // // //                             height: 60,
// // // // // // // // // // // // // // //                             decoration: const pw.BoxDecoration(
// // // // // // // // // // // // // // //                               shape: pw.BoxShape.circle,
// // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // //                             child: pw.ClipOval(
// // // // // // // // // // // // // // //                               child: pw.Image(
// // // // // // // // // // // // // // //                                 profileImage,
// // // // // // // // // // // // // // //                                 fit: pw.BoxFit.cover,
// // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // //                           pw.SizedBox(width: 16),
// // // // // // // // // // // // // // //                           pw.Column(
// // // // // // // // // // // // // // //                             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                             children: [
// // // // // // // // // // // // // // //                               pw.Text(
// // // // // // // // // // // // // // //                                 fullName,
// // // // // // // // // // // // // // //                                 style: pw.TextStyle(
// // // // // // // // // // // // // // //                                   fontSize: 20,
// // // // // // // // // // // // // // //                                   fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                                 ),
// // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // //                               pw.Text(
// // // // // // // // // // // // // // //                                 jobTitle,
// // // // // // // // // // // // // // //                                 style: pw.TextStyle(
// // // // // // // // // // // // // // //                                   fontSize: 12,
// // // // // // // // // // // // // // //                                   color: PdfColors.grey700,
// // // // // // // // // // // // // // //                                 ),
// // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // //                             ],
// // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // //                         ],
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // // // // //                       pw.Text(about, style: pw.TextStyle(fontSize: 10)),
// // // // // // // // // // // // // // //                       pw.SizedBox(height: 20),

// // // // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // // // //                         "Skills & Strengths",
// // // // // // // // // // // // // // //                         style: pw.TextStyle(
// // // // // // // // // // // // // // //                           fontSize: 14,
// // // // // // // // // // // // // // //                           fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                       pw.Wrap(
// // // // // // // // // // // // // // //                         spacing: 5,
// // // // // // // // // // // // // // //                         runSpacing: 5,
// // // // // // // // // // // // // // //                         children: skills
// // // // // // // // // // // // // // //                             .map(
// // // // // // // // // // // // // // //                               (s) => pw.Container(
// // // // // // // // // // // // // // //                                 padding: const pw.EdgeInsets.symmetric(
// // // // // // // // // // // // // // //                                   horizontal: 6,
// // // // // // // // // // // // // // //                                   vertical: 3,
// // // // // // // // // // // // // // //                                 ),
// // // // // // // // // // // // // // //                                 decoration: pw.BoxDecoration(
// // // // // // // // // // // // // // //                                   borderRadius: pw.BorderRadius.circular(6),
// // // // // // // // // // // // // // //                                   color: PdfColors.grey300,
// // // // // // // // // // // // // // //                                 ),
// // // // // // // // // // // // // // //                                 child: pw.Text(
// // // // // // // // // // // // // // //                                   s,
// // // // // // // // // // // // // // //                                   style: pw.TextStyle(fontSize: 8),
// // // // // // // // // // // // // // //                                 ),
// // // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // // //                             )
// // // // // // // // // // // // // // //                             .toList(),
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                     ],
// // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),

// // // // // // // // // // // // // // //               // RIGHT SIDE
// // // // // // // // // // // // // // //               pw.Container(
// // // // // // // // // // // // // // //                 width: 180,
// // // // // // // // // // // // // // //                 color: PdfColor.fromInt(0xff0C2742),
// // // // // // // // // // // // // // //                 padding: const pw.EdgeInsets.all(16),
// // // // // // // // // // // // // // //                 child: pw.Column(
// // // // // // // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                   children: [
// // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // //                       "Contact Info",
// // // // // // // // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // // //                         color: PdfColors.white,
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                     pw.SizedBox(height: 8),
// // // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // // //                       contactInfo,
// // // // // // // // // // // // // // //                       style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
// // // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // // //                   ],
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // // //           );
// // // // // // // // // // // // // // //         },
// // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // //     );

// // // // // // // // // // // // // // //     return pdf.save();
// // // // // // // // // // // // // // //   }

// // // // // // // // // // // // // // //   // ------------------ UI ------------------
// // // // // // // // // // // // // // //   @override
// // // // // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // // // // //     return Scaffold(
// // // // // // // // // // // // // // //       appBar: AppBar(
// // // // // // // // // // // // // // //         title: const Text("Resume"),
// // // // // // // // // // // // // // //         actions: [
// // // // // // // // // // // // // // //           IconButton(
// // // // // // // // // // // // // // //             icon: const Icon(Icons.print),
// // // // // // // // // // // // // // //             onPressed: () async {
// // // // // // // // // // // // // // //               // ✅ Print / Save PDF
// // // // // // // // // // // // // // //               await Printing.layoutPdf(onLayout: _buildPdf);
// // // // // // // // // // // // // // //             },
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // //       body: Row(
// // // // // // // // // // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // //         children: [
// // // // // // // // // // // // // // //           // LEFT SIDE UI
// // // // // // // // // // // // // // //           Expanded(
// // // // // // // // // // // // // // //             flex: 3,
// // // // // // // // // // // // // // //             child: Padding(
// // // // // // // // // // // // // // //               padding: const EdgeInsets.all(16),
// // // // // // // // // // // // // // //               child: Column(
// // // // // // // // // // // // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // // // //                   Row(
// // // // // // // // // // // // // // //                     children: [
// // // // // // // // // // // // // // //                       Container(
// // // // // // // // // // // // // // //                         width: 60,
// // // // // // // // // // // // // // //                         height: 60,
// // // // // // // // // // // // // // //                         decoration: const BoxDecoration(
// // // // // // // // // // // // // // //                           shape: BoxShape.circle,
// // // // // // // // // // // // // // //                           image: DecorationImage(
// // // // // // // // // // // // // // //                             image: AssetImage("assets/boy.png"),
// // // // // // // // // // // // // // //                             fit: BoxFit.cover,
// // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                       const SizedBox(width: 16),
// // // // // // // // // // // // // // //                       Column(
// // // // // // // // // // // // // // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // //                         children: [
// // // // // // // // // // // // // // //                           Text(
// // // // // // // // // // // // // // //                             fullName,
// // // // // // // // // // // // // // //                             style: const TextStyle(
// // // // // // // // // // // // // // //                               fontSize: 20,
// // // // // // // // // // // // // // //                               fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // //                           Text(
// // // // // // // // // // // // // // //                             jobTitle,
// // // // // // // // // // // // // // //                             style: const TextStyle(
// // // // // // // // // // // // // // //                               fontSize: 12,
// // // // // // // // // // // // // // //                               color: Colors.grey,
// // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // //                         ],
// // // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // // //                     ],
// // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // // // // //                   Text(about, style: const TextStyle(fontSize: 10)),
// // // // // // // // // // // // // // //                   const SizedBox(height: 20),
// // // // // // // // // // // // // // //                   const Text(
// // // // // // // // // // // // // // //                     "Skills & Strengths",
// // // // // // // // // // // // // // //                     style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
// // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // //                   Wrap(
// // // // // // // // // // // // // // //                     spacing: 5,
// // // // // // // // // // // // // // //                     runSpacing: 5,
// // // // // // // // // // // // // // //                     children: skills
// // // // // // // // // // // // // // //                         .map(
// // // // // // // // // // // // // // //                           (s) => Container(
// // // // // // // // // // // // // // //                             padding: const EdgeInsets.symmetric(
// // // // // // // // // // // // // // //                               horizontal: 6,
// // // // // // // // // // // // // // //                               vertical: 3,
// // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // //                             decoration: BoxDecoration(
// // // // // // // // // // // // // // //                               borderRadius: BorderRadius.circular(6),
// // // // // // // // // // // // // // //                               color: Colors.grey[300],
// // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // //                             child: Text(
// // // // // // // // // // // // // // //                               s,
// // // // // // // // // // // // // // //                               style: const TextStyle(fontSize: 10),
// // // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // // //                         )
// // // // // // // // // // // // // // //                         .toList(),
// // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // //                 ],
// // // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // //           ),

// // // // // // // // // // // // // // //           // RIGHT SIDE UI
// // // // // // // // // // // // // // //           Container(
// // // // // // // // // // // // // // //             width: 180,
// // // // // // // // // // // // // // //             color: const Color(0xff0C2742),
// // // // // // // // // // // // // // //             padding: const EdgeInsets.all(16),
// // // // // // // // // // // // // // //             child: Column(
// // // // // // // // // // // // // // //               crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // // //               children: [
// // // // // // // // // // // // // // //                 const Text(
// // // // // // // // // // // // // // //                   "Contact Info",
// // // // // // // // // // // // // // //                   style: TextStyle(
// // // // // // // // // // // // // // //                     fontWeight: FontWeight.bold,
// // // // // // // // // // // // // // //                     color: Colors.white,
// // // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //                 const SizedBox(height: 8),
// // // // // // // // // // // // // // //                 Text(
// // // // // // // // // // // // // // //                   contactInfo,
// // // // // // // // // // // // // // //                   style: const TextStyle(color: Colors.white, fontSize: 10),
// // // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // // //               ],
// // // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // // //           ),
// // // // // // // // // // // // // // //         ],
// // // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // // //     );
// // // // // // // // // // // // // // //   }
// // // // // // // // // // // // // // // }

// // // // // // // // // // // // // // import 'dart:typed_data';
// // // // // // // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // // // // // // // class Resume1Screen extends StatelessWidget {
// // // // // // // // // // // // // //   Resume1Screen({super.key});

// // // // // // // // // // // // // //   // ------------ Dummy Resume Data ------------
// // // // // // // // // // // // // //   final String fullName = "JOSHUA LUO";
// // // // // // // // // // // // // //   final String jobTitle = "Graphic Designer";

// // // // // // // // // // // // // //   final String aboutMe =
// // // // // // // // // // // // // //       "Founder of JLO studio. Graphic design, Web design, UI/UX Design and committed to Motion Graphic.\n\n"
// // // // // // // // // // // // // //       "Dolor sit in quam erat volutpat. Ut wisi enim ad minim veniam, quis nostrud exerci tation ullamcorper suscipit "
// // // // // // // // // // // // // //       "lobortis nisl ut aliquip ex ea commodo consequat.\n\n"
// // // // // // // // // // // // // //       "Lorem Ipsum is simply dummy text of the printing and typesetting industry.";

// // // // // // // // // // // // // //   final List<Map<String, dynamic>> skills = [
// // // // // // // // // // // // // //     {"name": "Photoshop", "value": 0.9},
// // // // // // // // // // // // // //     {"name": "Illustrator", "value": 0.8},
// // // // // // // // // // // // // //     {"name": "HTML & CSS", "value": 0.75},
// // // // // // // // // // // // // //     {"name": "Sketch", "value": 0.7},
// // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // //   final List<String> capabilities = [
// // // // // // // // // // // // // //     "WEB Design",
// // // // // // // // // // // // // //     "WEB Developer",
// // // // // // // // // // // // // //     "Graphic Design",
// // // // // // // // // // // // // //     "UI/UX",
// // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // //   final List<String> interests = [
// // // // // // // // // // // // // //     "Animate",
// // // // // // // // // // // // // //     "VideoGames",
// // // // // // // // // // // // // //     "Movie",
// // // // // // // // // // // // // //     "Drawing",
// // // // // // // // // // // // // //     "Reading",
// // // // // // // // // // // // // //   ];

// // // // // // // // // // // // // //   // ------------ PDF Generator ------------
// // // // // // // // // // // // // //   Future<Uint8List> _generatePdf() async {
// // // // // // // // // // // // // //     final pdf = pw.Document();

// // // // // // // // // // // // // //     pdf.addPage(
// // // // // // // // // // // // // //       pw.Page(
// // // // // // // // // // // // // //         pageFormat: PdfPageFormat.a4,
// // // // // // // // // // // // // //         margin: const pw.EdgeInsets.all(20),
// // // // // // // // // // // // // //         build: (pw.Context context) {
// // // // // // // // // // // // // //           return pw.Row(
// // // // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // //             children: [
// // // // // // // // // // // // // //               // Left side
// // // // // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // // // // //                 flex: 2,
// // // // // // // // // // // // // //                 child: pw.Column(
// // // // // // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // //                   children: [
// // // // // // // // // // // // // //                     // Name and Title
// // // // // // // // // // // // // //                     pw.Container(
// // // // // // // // // // // // // //                       color: PdfColors.teal,
// // // // // // // // // // // // // //                       padding: const pw.EdgeInsets.all(16),
// // // // // // // // // // // // // //                       child: pw.Column(
// // // // // // // // // // // // // //                         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // //                         children: [
// // // // // // // // // // // // // //                           pw.Text(
// // // // // // // // // // // // // //                             fullName,
// // // // // // // // // // // // // //                             style: pw.TextStyle(
// // // // // // // // // // // // // //                               fontSize: 22,
// // // // // // // // // // // // // //                               fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // //                               color: PdfColors.white,
// // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // //                           pw.Text(
// // // // // // // // // // // // // //                             jobTitle,
// // // // // // // // // // // // // //                             style: pw.TextStyle(
// // // // // // // // // // // // // //                               fontSize: 14,
// // // // // // // // // // // // // //                               color: PdfColors.white,
// // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // //                         ],
// // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // //                     pw.SizedBox(height: 20),
// // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // //                       "ABOUT ME",
// // // // // // // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // //                         fontSize: 14,
// // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // //                     pw.SizedBox(height: 8),
// // // // // // // // // // // // // //                     pw.Text(aboutMe, style: const pw.TextStyle(fontSize: 11)),
// // // // // // // // // // // // // //                     pw.SizedBox(height: 20),
// // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // //                       "EXPERIENCE",
// // // // // // // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // //                         fontSize: 14,
// // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // //                     pw.SizedBox(height: 8),
// // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // //                       "UI/UX Designer (2000 - Present)",
// // // // // // // // // // // // // //                       style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
// // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // //                       "Nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea consequat.",
// // // // // // // // // // // // // //                       style: const pw.TextStyle(fontSize: 11),
// // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // //                     pw.SizedBox(height: 8),
// // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // //                       "Web Designer (2000 - Present)",
// // // // // // // // // // // // // //                       style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
// // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // //                       "Nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea consequat.",
// // // // // // // // // // // // // //                       style: const pw.TextStyle(fontSize: 11),
// // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // //                     pw.SizedBox(height: 20),
// // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // //                       "INTEREST",
// // // // // // // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // //                         fontSize: 14,
// // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // //                     pw.SizedBox(height: 8),
// // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // //                       interests.join("  "),
// // // // // // // // // // // // // //                       style: const pw.TextStyle(fontSize: 11),
// // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // //                   ],
// // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // //               pw.SizedBox(width: 20),
// // // // // // // // // // // // // //               // Right side
// // // // // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // // // // //                 flex: 1,
// // // // // // // // // // // // // //                 child: pw.Column(
// // // // // // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // //                   children: [
// // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // //                       "CONTACT ME",
// // // // // // // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // //                         fontSize: 14,
// // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // //                     pw.SizedBox(height: 8),
// // // // // // // // // // // // // //                     pw.Text("Mobile: +886-912-345-678"),
// // // // // // // // // // // // // //                     pw.Text("Email: sunny7001@gmail.com"),
// // // // // // // // // // // // // //                     pw.Text("Facebook: Joshua Luo"),
// // // // // // // // // // // // // //                     pw.SizedBox(height: 20),
// // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // //                       "SKILLS",
// // // // // // // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // //                         fontSize: 14,
// // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // //                     pw.SizedBox(height: 8),
// // // // // // // // // // // // // //                     for (var skill in skills)
// // // // // // // // // // // // // //                       pw.Column(
// // // // // // // // // // // // // //                         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // // //                         children: [
// // // // // // // // // // // // // //                           pw.Text(skill["name"]),
// // // // // // // // // // // // // //                           pw.LinearProgressIndicator(
// // // // // // // // // // // // // //                             value: skill["value"],
// // // // // // // // // // // // // //                             minHeight: 6,
// // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // //                           pw.SizedBox(height: 8),
// // // // // // // // // // // // // //                         ],
// // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // //                     pw.SizedBox(height: 20),
// // // // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // // // //                       "CAPABILITIES",
// // // // // // // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // //                         fontSize: 14,
// // // // // // // // // // // // // //                       ),
// // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // //                     pw.SizedBox(height: 8),
// // // // // // // // // // // // // //                     pw.Wrap(
// // // // // // // // // // // // // //                       spacing: 10,
// // // // // // // // // // // // // //                       runSpacing: 10,
// // // // // // // // // // // // // //                       children: [
// // // // // // // // // // // // // //                         for (var cap in capabilities)
// // // // // // // // // // // // // //                           pw.Container(
// // // // // // // // // // // // // //                             padding: const pw.EdgeInsets.all(12),
// // // // // // // // // // // // // //                             decoration: pw.BoxDecoration(
// // // // // // // // // // // // // //                               color: PdfColors.teal200,
// // // // // // // // // // // // // //                               borderRadius: pw.BorderRadius.circular(8),
// // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // //                             child: pw.Text(
// // // // // // // // // // // // // //                               cap,
// // // // // // // // // // // // // //                               style: pw.TextStyle(
// // // // // // // // // // // // // //                                 fontSize: 11,
// // // // // // // // // // // // // //                                 fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // // //                               ),
// // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // //                       ],
// // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // //                   ],
// // // // // // // // // // // // // //                 ),
// // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // //             ],
// // // // // // // // // // // // // //           );
// // // // // // // // // // // // // //         },
// // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // //     );

// // // // // // // // // // // // // //     return pdf.save();
// // // // // // // // // // // // // //   }

// // // // // // // // // // // // // //   // ------------ Flutter UI ------------
// // // // // // // // // // // // // //   @override
// // // // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // // // //     return Scaffold(
// // // // // // // // // // // // // //       backgroundColor: Colors.white,
// // // // // // // // // // // // // //       floatingActionButton: FloatingActionButton(
// // // // // // // // // // // // // //         onPressed: () async {
// // // // // // // // // // // // // //           await Printing.layoutPdf(onLayout: (_) => _generatePdf());
// // // // // // // // // // // // // //         },
// // // // // // // // // // // // // //         child: const Icon(Icons.print),
// // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // //       body: Padding(
// // // // // // // // // // // // // //         padding: const EdgeInsets.all(16.0),
// // // // // // // // // // // // // //         child: Row(
// // // // // // // // // // // // // //           crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // //           children: [
// // // // // // // // // // // // // //             // Left side
// // // // // // // // // // // // // //             Expanded(
// // // // // // // // // // // // // //               flex: 2,
// // // // // // // // // // // // // //               child: ListView(
// // // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // // //                   Container(
// // // // // // // // // // // // // //                     color: Colors.teal,
// // // // // // // // // // // // // //                     padding: const EdgeInsets.all(16),
// // // // // // // // // // // // // //                     child: Column(
// // // // // // // // // // // // // //                       crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // //                       children: [
// // // // // // // // // // // // // //                         Text(
// // // // // // // // // // // // // //                           fullName,
// // // // // // // // // // // // // //                           style: const TextStyle(
// // // // // // // // // // // // // //                             fontSize: 22,
// // // // // // // // // // // // // //                             fontWeight: FontWeight.bold,
// // // // // // // // // // // // // //                             color: Colors.white,
// // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // //                         Text(
// // // // // // // // // // // // // //                           jobTitle,
// // // // // // // // // // // // // //                           style: const TextStyle(
// // // // // // // // // // // // // //                             fontSize: 14,
// // // // // // // // // // // // // //                             color: Colors.white,
// // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // //                       ],
// // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // //                   const SizedBox(height: 20),
// // // // // // // // // // // // // //                   Text(
// // // // // // // // // // // // // //                     "ABOUT ME",
// // // // // // // // // // // // // //                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
// // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // //                   const SizedBox(height: 8),
// // // // // // // // // // // // // //                   Text(aboutMe, style: const TextStyle(fontSize: 11)),
// // // // // // // // // // // // // //                   const SizedBox(height: 20),
// // // // // // // // // // // // // //                   Text(
// // // // // // // // // // // // // //                     "EXPERIENCE",
// // // // // // // // // // // // // //                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
// // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // //                   const SizedBox(height: 8),
// // // // // // // // // // // // // //                   Text(
// // // // // // // // // // // // // //                     "UI/UX Designer (2000 - Present)",
// // // // // // // // // // // // // //                     style: const TextStyle(fontWeight: FontWeight.bold),
// // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // //                   Text(
// // // // // // // // // // // // // //                     "Nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea consequat.",
// // // // // // // // // // // // // //                     style: const TextStyle(fontSize: 11),
// // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // //                   const SizedBox(height: 8),
// // // // // // // // // // // // // //                   Text(
// // // // // // // // // // // // // //                     "Web Designer (2000 - Present)",
// // // // // // // // // // // // // //                     style: const TextStyle(fontWeight: FontWeight.bold),
// // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // //                   Text(
// // // // // // // // // // // // // //                     "Nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea consequat.",
// // // // // // // // // // // // // //                     style: const TextStyle(fontSize: 11),
// // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // //                   const SizedBox(height: 20),
// // // // // // // // // // // // // //                   Text(
// // // // // // // // // // // // // //                     "INTEREST",
// // // // // // // // // // // // // //                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
// // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // //                   const SizedBox(height: 8),
// // // // // // // // // // // // // //                   Text(
// // // // // // // // // // // // // //                     interests.join("  "),
// // // // // // // // // // // // // //                     style: const TextStyle(fontSize: 11),
// // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // //                 ],
// // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // //             const SizedBox(width: 20),
// // // // // // // // // // // // // //             // Right side
// // // // // // // // // // // // // //             Expanded(
// // // // // // // // // // // // // //               flex: 1,
// // // // // // // // // // // // // //               child: ListView(
// // // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // // //                   Text(
// // // // // // // // // // // // // //                     "CONTACT ME",
// // // // // // // // // // // // // //                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
// // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // //                   const SizedBox(height: 8),
// // // // // // // // // // // // // //                   Text("Mobile: +886-912-345-678"),
// // // // // // // // // // // // // //                   Text("Email: sunny7001@gmail.com"),
// // // // // // // // // // // // // //                   Text("Facebook: Joshua Luo"),
// // // // // // // // // // // // // //                   const SizedBox(height: 20),
// // // // // // // // // // // // // //                   Text(
// // // // // // // // // // // // // //                     "SKILLS",
// // // // // // // // // // // // // //                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
// // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // //                   const SizedBox(height: 8),
// // // // // // // // // // // // // //                   for (var skill in skills)
// // // // // // // // // // // // // //                     Column(
// // // // // // // // // // // // // //                       crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // // //                       children: [
// // // // // // // // // // // // // //                         Text(skill["name"]),
// // // // // // // // // // // // // //                         LinearProgressIndicator(
// // // // // // // // // // // // // //                           value: skill["value"],
// // // // // // // // // // // // // //                           minHeight: 6,
// // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // //                         const SizedBox(height: 8),
// // // // // // // // // // // // // //                       ],
// // // // // // // // // // // // // //                     ),
// // // // // // // // // // // // // //                   const SizedBox(height: 20),
// // // // // // // // // // // // // //                   Text(
// // // // // // // // // // // // // //                     "CAPABILITIES",
// // // // // // // // // // // // // //                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
// // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // //                   const SizedBox(height: 8),
// // // // // // // // // // // // // //                   Wrap(
// // // // // // // // // // // // // //                     spacing: 10,
// // // // // // // // // // // // // //                     runSpacing: 10,
// // // // // // // // // // // // // //                     children: [
// // // // // // // // // // // // // //                       for (var cap in capabilities)
// // // // // // // // // // // // // //                         Container(
// // // // // // // // // // // // // //                           padding: const EdgeInsets.all(12),
// // // // // // // // // // // // // //                           decoration: BoxDecoration(
// // // // // // // // // // // // // //                             color: Colors.teal.shade200,
// // // // // // // // // // // // // //                             borderRadius: BorderRadius.circular(8),
// // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // //                           child: Text(
// // // // // // // // // // // // // //                             cap,
// // // // // // // // // // // // // //                             style: const TextStyle(
// // // // // // // // // // // // // //                               fontSize: 11,
// // // // // // // // // // // // // //                               fontWeight: FontWeight.bold,
// // // // // // // // // // // // // //                             ),
// // // // // // // // // // // // // //                           ),
// // // // // // // // // // // // // //                         ),
// // // // // // // // // // // // // //                     ],
// // // // // // // // // // // // // //                   ),
// // // // // // // // // // // // // //                 ],
// // // // // // // // // // // // // //               ),
// // // // // // // // // // // // // //             ),
// // // // // // // // // // // // // //           ],
// // // // // // // // // // // // // //         ),
// // // // // // // // // // // // // //       ),
// // // // // // // // // // // // // //     );
// // // // // // // // // // // // // //   }
// // // // // // // // // // // // // // }

// // // // // // // // // // // // // import 'dart:typed_data';
// // // // // // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // // // // // import 'package:flutter/services.dart' show rootBundle;
// // // // // // // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // // // // // // class Resume1Screen extends StatelessWidget {
// // // // // // // // // // // // //   Resume1Screen({super.key});

// // // // // // // // // // // // //   // ---------------- Data ----------------
// // // // // // // // // // // // //   final String fullName = "Kent Fantastic";
// // // // // // // // // // // // //   final String jobTitle = "Portfolio Seller | IBM Watson";
// // // // // // // // // // // // //   final String summary =
// // // // // // // // // // // // //       "Technology, data and account management come together to form the essence of my professional life. "
// // // // // // // // // // // // //       "I have worked with many companies over the years to help them realize and achieve their needs for BI and data solutions while excelling at creating long lasting professional relationships. "
// // // // // // // // // // // // //       "Having been on the technical side of the business building products, I offer a unique perspective and reliability to clients.";

// // // // // // // // // // // // //   // Skills with progress %
// // // // // // // // // // // // //   final List<Map<String, dynamic>> skills = [
// // // // // // // // // // // // //     {"name": ".Net", "level": 0.85},
// // // // // // // // // // // // //     {"name": "Business Analysis", "level": 0.8},
// // // // // // // // // // // // //     {"name": "Data Visualization", "level": 0.7},
// // // // // // // // // // // // //     {"name": "Digital Marketing", "level": 0.65},
// // // // // // // // // // // // //     {"name": "Product Management", "level": 0.9},
// // // // // // // // // // // // //   ];

// // // // // // // // // // // // //   // Experience
// // // // // // // // // // // // //   final List<Map<String, dynamic>> experiences = [
// // // // // // // // // // // // //     {
// // // // // // // // // // // // //       "title": "Account Executive",
// // // // // // // // // // // // //       "company": "WATSON CUSTOMER ENGAGEMENT / IBM - Atlanta, USA",
// // // // // // // // // // // // //       "duration": "Jan 2018 – Apr 2020",
// // // // // // // // // // // // //       "points": [
// // // // // // // // // // // // //         "Exceeded my annual revenue target by over 40%.",
// // // // // // // // // // // // //         "Appointed as a mentor for new employees.",
// // // // // // // // // // // // //         "Sold 4M across multiple sectors.",
// // // // // // // // // // // // //       ],
// // // // // // // // // // // // //     },
// // // // // // // // // // // // //     {
// // // // // // // // // // // // //       "title": "Partner",
// // // // // // // // // // // // //       "company": "TECHNOSOFT CONSULTING - Atlanta, GA",
// // // // // // // // // // // // //       "duration": "Dec 2013 – Present",
// // // // // // // // // // // // //       "points": [
// // // // // // // // // // // // //         "Focused on IT consulting, software development and recruitment.",
// // // // // // // // // // // // //         "Worked with senior management for strategic hiring.",
// // // // // // // // // // // // //       ],
// // // // // // // // // // // // //     },
// // // // // // // // // // // // //   ];

// // // // // // // // // // // // //   // Education
// // // // // // // // // // // // //   final List<Map<String, String>> education = [
// // // // // // // // // // // // //     {
// // // // // // // // // // // // //       "school": "Georgia State University",
// // // // // // // // // // // // //       "degree": "Masters of Education (2012)",
// // // // // // // // // // // // //       "gpa": "4.0 GPA",
// // // // // // // // // // // // //     },
// // // // // // // // // // // // //     {
// // // // // // // // // // // // //       "school": "Georgia Tech University",
// // // // // // // // // // // // //       "degree": "Art Education (2010)",
// // // // // // // // // // // // //       "gpa": "4.0 GPA",
// // // // // // // // // // // // //     },
// // // // // // // // // // // // //   ];

// // // // // // // // // // // // //   // Capabilities
// // // // // // // // // // // // //   final List<String> capabilities = [
// // // // // // // // // // // // //     "Web Design",
// // // // // // // // // // // // //     "Web Developer",
// // // // // // // // // // // // //     "Graphic Design",
// // // // // // // // // // // // //     "UI/UX",
// // // // // // // // // // // // //   ];

// // // // // // // // // // // // //   // Languages
// // // // // // // // // // // // //   final List<String> languages = [
// // // // // // // // // // // // //     "English – Native",
// // // // // // // // // // // // //     "Urdu – Native",
// // // // // // // // // // // // //     "Hindi – Native",
// // // // // // // // // // // // //     "Arabic – Beginner",
// // // // // // // // // // // // //   ];

// // // // // // // // // // // // //   // ---------------- Flutter UI ----------------
// // // // // // // // // // // // //   @override
// // // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // // //     return Scaffold(
// // // // // // // // // // // // //       appBar: AppBar(
// // // // // // // // // // // // //         title: const Text("Resume"),
// // // // // // // // // // // // //         backgroundColor: Colors.teal,
// // // // // // // // // // // // //         actions: [
// // // // // // // // // // // // //           IconButton(
// // // // // // // // // // // // //             icon: const Icon(Icons.print),
// // // // // // // // // // // // //             onPressed: () async {
// // // // // // // // // // // // //               await Printing.layoutPdf(
// // // // // // // // // // // // //                 onLayout: (format) => _generatePdf(format),
// // // // // // // // // // // // //               );
// // // // // // // // // // // // //             },
// // // // // // // // // // // // //           ),
// // // // // // // // // // // // //         ],
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //       body: _buildResumeUI(),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }

// // // // // // // // // // // // //   Widget _buildResumeUI() {
// // // // // // // // // // // // //     return SingleChildScrollView(
// // // // // // // // // // // // //       padding: const EdgeInsets.all(20),
// // // // // // // // // // // // //       child: Column(
// // // // // // // // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // //         children: [
// // // // // // // // // // // // //           // Header
// // // // // // // // // // // // //           Row(
// // // // // // // // // // // // //             children: [
// // // // // // // // // // // // //               Container(width: 70, height: 70, color: Colors.teal),
// // // // // // // // // // // // //               const SizedBox(width: 15),
// // // // // // // // // // // // //               Column(
// // // // // // // // // // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // //                   Text(
// // // // // // // // // // // // //                     fullName,
// // // // // // // // // // // // //                     style: const TextStyle(
// // // // // // // // // // // // //                       fontSize: 22,
// // // // // // // // // // // // //                       fontWeight: FontWeight.bold,
// // // // // // // // // // // // //                     ),
// // // // // // // // // // // // //                   ),
// // // // // // // // // // // // //                   Text(
// // // // // // // // // // // // //                     jobTitle,
// // // // // // // // // // // // //                     style: const TextStyle(color: Colors.teal, fontSize: 16),
// // // // // // // // // // // // //                   ),
// // // // // // // // // // // // //                 ],
// // // // // // // // // // // // //               ),
// // // // // // // // // // // // //             ],
// // // // // // // // // // // // //           ),
// // // // // // // // // // // // //           const SizedBox(height: 20),

// // // // // // // // // // // // //           Row(
// // // // // // // // // // // // //             crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // //             children: [
// // // // // // // // // // // // //               // Left Side
// // // // // // // // // // // // //               Expanded(
// // // // // // // // // // // // //                 child: Column(
// // // // // // // // // // // // //                   crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // //                   children: [
// // // // // // // // // // // // //                     _sectionTitle("ABOUT ME"),
// // // // // // // // // // // // //                     Text(summary, textAlign: TextAlign.justify),
// // // // // // // // // // // // //                     const SizedBox(height: 20),

// // // // // // // // // // // // //                     _sectionTitle("EXPERIENCE"),
// // // // // // // // // // // // //                     for (var exp in experiences) _experienceItem(exp),
// // // // // // // // // // // // //                   ],
// // // // // // // // // // // // //                 ),
// // // // // // // // // // // // //               ),

// // // // // // // // // // // // //               const SizedBox(width: 20),

// // // // // // // // // // // // //               // Right Side
// // // // // // // // // // // // //               Expanded(
// // // // // // // // // // // // //                 child: Column(
// // // // // // // // // // // // //                   crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // //                   children: [
// // // // // // // // // // // // //                     _sectionTitle("SKILLS"),
// // // // // // // // // // // // //                     for (var s in skills) _skillBar(s["name"], s["level"]),
// // // // // // // // // // // // //                     const SizedBox(height: 20),

// // // // // // // // // // // // //                     _sectionTitle("EDUCATION"),
// // // // // // // // // // // // //                     for (var edu in education) _educationItem(edu),
// // // // // // // // // // // // //                     const SizedBox(height: 20),

// // // // // // // // // // // // //                     _sectionTitle("CAPABILITIES"),
// // // // // // // // // // // // //                     Wrap(
// // // // // // // // // // // // //                       spacing: 10,
// // // // // // // // // // // // //                       runSpacing: 10,
// // // // // // // // // // // // //                       children: [for (var c in capabilities) _HexagonLabel(c)],
// // // // // // // // // // // // //                     ),
// // // // // // // // // // // // //                     const SizedBox(height: 20),

// // // // // // // // // // // // //                     _sectionTitle("LANGUAGES"),
// // // // // // // // // // // // //                     for (var l in languages) Text(l),
// // // // // // // // // // // // //                   ],
// // // // // // // // // // // // //                 ),
// // // // // // // // // // // // //               ),
// // // // // // // // // // // // //             ],
// // // // // // // // // // // // //           ),
// // // // // // // // // // // // //         ],
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }

// // // // // // // // // // // // //   Widget _sectionTitle(String title) {
// // // // // // // // // // // // //     return Padding(
// // // // // // // // // // // // //       padding: const EdgeInsets.only(bottom: 8.0, top: 12.0),
// // // // // // // // // // // // //       child: Text(
// // // // // // // // // // // // //         title,
// // // // // // // // // // // // //         style: const TextStyle(
// // // // // // // // // // // // //           fontSize: 16,
// // // // // // // // // // // // //           fontWeight: FontWeight.bold,
// // // // // // // // // // // // //           color: Colors.teal,
// // // // // // // // // // // // //         ),
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }

// // // // // // // // // // // // //   Widget _experienceItem(Map<String, dynamic> exp) {
// // // // // // // // // // // // //     return Padding(
// // // // // // // // // // // // //       padding: const EdgeInsets.only(bottom: 14.0),
// // // // // // // // // // // // //       child: Column(
// // // // // // // // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // //         children: [
// // // // // // // // // // // // //           Text(
// // // // // // // // // // // // //             exp["title"],
// // // // // // // // // // // // //             style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
// // // // // // // // // // // // //           ),
// // // // // // // // // // // // //           Text(
// // // // // // // // // // // // //             "${exp["company"]} | ${exp["duration"]}",
// // // // // // // // // // // // //             style: const TextStyle(color: Colors.grey),
// // // // // // // // // // // // //           ),
// // // // // // // // // // // // //           const SizedBox(height: 6),
// // // // // // // // // // // // //           Column(
// // // // // // // // // // // // //             crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // //             children: (exp["points"] as List<String>)
// // // // // // // // // // // // //                 .map(
// // // // // // // // // // // // //                   (p) => Row(
// // // // // // // // // // // // //                     crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // //                     children: [
// // // // // // // // // // // // //                       const Text("• "),
// // // // // // // // // // // // //                       Expanded(child: Text(p)),
// // // // // // // // // // // // //                     ],
// // // // // // // // // // // // //                   ),
// // // // // // // // // // // // //                 )
// // // // // // // // // // // // //                 .toList(),
// // // // // // // // // // // // //           ),
// // // // // // // // // // // // //         ],
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }

// // // // // // // // // // // // //   Widget _educationItem(Map<String, String> edu) {
// // // // // // // // // // // // //     return Padding(
// // // // // // // // // // // // //       padding: const EdgeInsets.only(bottom: 10.0),
// // // // // // // // // // // // //       child: Column(
// // // // // // // // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // //         children: [
// // // // // // // // // // // // //           Text(
// // // // // // // // // // // // //             edu["school"]!,
// // // // // // // // // // // // //             style: const TextStyle(fontWeight: FontWeight.bold),
// // // // // // // // // // // // //           ),
// // // // // // // // // // // // //           Text(edu["degree"]!),
// // // // // // // // // // // // //           Text(edu["gpa"]!),
// // // // // // // // // // // // //         ],
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }

// // // // // // // // // // // // //   Widget _skillBar(String skill, double level) {
// // // // // // // // // // // // //     return Padding(
// // // // // // // // // // // // //       padding: const EdgeInsets.only(bottom: 10),
// // // // // // // // // // // // //       child: Column(
// // // // // // // // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // //         children: [
// // // // // // // // // // // // //           Text(skill, style: const TextStyle(color: Colors.teal)),
// // // // // // // // // // // // //           const SizedBox(height: 5),
// // // // // // // // // // // // //           LinearProgressIndicator(
// // // // // // // // // // // // //             value: level,
// // // // // // // // // // // // //             minHeight: 6,
// // // // // // // // // // // // //             backgroundColor: Colors.grey[300],
// // // // // // // // // // // // //             color: Colors.teal,
// // // // // // // // // // // // //           ),
// // // // // // // // // // // // //         ],
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }

// // // // // // // // // // // // //   // -------------------- PDF Generation ---------------------
// // // // // // // // // // // // //   Future<Uint8List> _generatePdf(PdfPageFormat format) async {
// // // // // // // // // // // // //     final pdf = pw.Document();

// // // // // // // // // // // // //     pdf.addPage(
// // // // // // // // // // // // //       pw.Page(
// // // // // // // // // // // // //         margin: const pw.EdgeInsets.all(20),
// // // // // // // // // // // // //         build: (pw.Context context) => pw.Row(
// // // // // // // // // // // // //           crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // //           children: [
// // // // // // // // // // // // //             // Left
// // // // // // // // // // // // //             pw.Expanded(
// // // // // // // // // // // // //               child: pw.Column(
// // // // // // // // // // // // //                 crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // //                   pw.Row(
// // // // // // // // // // // // //                     children: [
// // // // // // // // // // // // //                       pw.Container(
// // // // // // // // // // // // //                         width: 70,
// // // // // // // // // // // // //                         height: 70,
// // // // // // // // // // // // //                         color: PdfColors.teal,
// // // // // // // // // // // // //                       ),
// // // // // // // // // // // // //                       pw.SizedBox(width: 15),
// // // // // // // // // // // // //                       pw.Column(
// // // // // // // // // // // // //                         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // //                         children: [
// // // // // // // // // // // // //                           pw.Text(
// // // // // // // // // // // // //                             fullName,
// // // // // // // // // // // // //                             style: pw.TextStyle(
// // // // // // // // // // // // //                               fontSize: 22,
// // // // // // // // // // // // //                               fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // //                             ),
// // // // // // // // // // // // //                           ),
// // // // // // // // // // // // //                           pw.Text(
// // // // // // // // // // // // //                             jobTitle,
// // // // // // // // // // // // //                             style: pw.TextStyle(
// // // // // // // // // // // // //                               color: PdfColors.teal,
// // // // // // // // // // // // //                               fontSize: 16,
// // // // // // // // // // // // //                             ),
// // // // // // // // // // // // //                           ),
// // // // // // // // // // // // //                         ],
// // // // // // // // // // // // //                       ),
// // // // // // // // // // // // //                     ],
// // // // // // // // // // // // //                   ),
// // // // // // // // // // // // //                   pw.SizedBox(height: 20),
// // // // // // // // // // // // //                   _pdfSection("ABOUT ME"),
// // // // // // // // // // // // //                   pw.Text(summary),
// // // // // // // // // // // // //                   pw.SizedBox(height: 20),
// // // // // // // // // // // // //                   _pdfSection("EXPERIENCE"),
// // // // // // // // // // // // //                   for (var exp in experiences) _pdfExperience(exp),
// // // // // // // // // // // // //                 ],
// // // // // // // // // // // // //               ),
// // // // // // // // // // // // //             ),

// // // // // // // // // // // // //             pw.SizedBox(width: 20),

// // // // // // // // // // // // //             // Right
// // // // // // // // // // // // //             pw.Expanded(
// // // // // // // // // // // // //               child: pw.Column(
// // // // // // // // // // // // //                 crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // //                   _pdfSection("SKILLS"),
// // // // // // // // // // // // //                   for (var s in skills) _pdfSkill(s["name"], s["level"]),
// // // // // // // // // // // // //                   pw.SizedBox(height: 20),
// // // // // // // // // // // // //                   _pdfSection("EDUCATION"),
// // // // // // // // // // // // //                   for (var edu in education) _pdfEducation(edu),
// // // // // // // // // // // // //                   pw.SizedBox(height: 20),
// // // // // // // // // // // // //                   _pdfSection("CAPABILITIES"),
// // // // // // // // // // // // //                   pw.Wrap(
// // // // // // // // // // // // //                     spacing: 10,
// // // // // // // // // // // // //                     runSpacing: 10,
// // // // // // // // // // // // //                     children: [for (var c in capabilities) _pdfHexagon(c)],
// // // // // // // // // // // // //                   ),
// // // // // // // // // // // // //                   pw.SizedBox(height: 20),
// // // // // // // // // // // // //                   _pdfSection("LANGUAGES"),
// // // // // // // // // // // // //                   for (var l in languages) pw.Text(l),
// // // // // // // // // // // // //                 ],
// // // // // // // // // // // // //               ),
// // // // // // // // // // // // //             ),
// // // // // // // // // // // // //           ],
// // // // // // // // // // // // //         ),
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );

// // // // // // // // // // // // //     return pdf.save();
// // // // // // // // // // // // //   }

// // // // // // // // // // // // //   pw.Widget _pdfSection(String title) {
// // // // // // // // // // // // //     return pw.Padding(
// // // // // // // // // // // // //       padding: const pw.EdgeInsets.only(bottom: 8.0, top: 12.0),
// // // // // // // // // // // // //       child: pw.Text(
// // // // // // // // // // // // //         title,
// // // // // // // // // // // // //         style: pw.TextStyle(
// // // // // // // // // // // // //           fontSize: 16,
// // // // // // // // // // // // //           fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // //           color: PdfColors.teal,
// // // // // // // // // // // // //         ),
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }

// // // // // // // // // // // // //   pw.Widget _pdfExperience(Map<String, dynamic> exp) {
// // // // // // // // // // // // //     return pw.Padding(
// // // // // // // // // // // // //       padding: const pw.EdgeInsets.only(bottom: 14.0),
// // // // // // // // // // // // //       child: pw.Column(
// // // // // // // // // // // // //         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // //         children: [
// // // // // // // // // // // // //           pw.Text(
// // // // // // // // // // // // //             exp["title"],
// // // // // // // // // // // // //             style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 14),
// // // // // // // // // // // // //           ),
// // // // // // // // // // // // //           pw.Text(
// // // // // // // // // // // // //             "${exp["company"]} | ${exp["duration"]}",
// // // // // // // // // // // // //             style: const pw.TextStyle(color: PdfColors.grey),
// // // // // // // // // // // // //           ),
// // // // // // // // // // // // //           pw.SizedBox(height: 6),
// // // // // // // // // // // // //           pw.Column(
// // // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // //             children: (exp["points"] as List<String>)
// // // // // // // // // // // // //                 .map(
// // // // // // // // // // // // //                   (p) => pw.Bullet(
// // // // // // // // // // // // //                     text: p,
// // // // // // // // // // // // //                     style: const pw.TextStyle(fontSize: 10),
// // // // // // // // // // // // //                   ),
// // // // // // // // // // // // //                 )
// // // // // // // // // // // // //                 .toList(),
// // // // // // // // // // // // //           ),
// // // // // // // // // // // // //         ],
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }

// // // // // // // // // // // // //   pw.Widget _pdfEducation(Map<String, String> edu) {
// // // // // // // // // // // // //     return pw.Padding(
// // // // // // // // // // // // //       padding: const pw.EdgeInsets.only(bottom: 10.0),
// // // // // // // // // // // // //       child: pw.Column(
// // // // // // // // // // // // //         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // //         children: [
// // // // // // // // // // // // //           pw.Text(
// // // // // // // // // // // // //             edu["school"]!,
// // // // // // // // // // // // //             style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
// // // // // // // // // // // // //           ),
// // // // // // // // // // // // //           pw.Text(edu["degree"]!),
// // // // // // // // // // // // //           pw.Text(edu["gpa"]!),
// // // // // // // // // // // // //         ],
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }

// // // // // // // // // // // // //   pw.Widget _pdfSkill(String skill, double level) {
// // // // // // // // // // // // //     return pw.Padding(
// // // // // // // // // // // // //       padding: const pw.EdgeInsets.only(bottom: 10),
// // // // // // // // // // // // //       child: pw.Column(
// // // // // // // // // // // // //         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // //         children: [
// // // // // // // // // // // // //           pw.Text(skill, style: pw.TextStyle(color: PdfColors.teal)),
// // // // // // // // // // // // //           pw.SizedBox(height: 5),
// // // // // // // // // // // // //           pw.LinearProgressIndicator(
// // // // // // // // // // // // //             value: level,
// // // // // // // // // // // // //             minHeight: 6,
// // // // // // // // // // // // //             backgroundColor: PdfColors.grey300,
// // // // // // // // // // // // //             valueColor: PdfColors.teal,
// // // // // // // // // // // // //           ),
// // // // // // // // // // // // //         ],
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }

// // // // // // // // // // // // //   pw.Widget _pdfHexagon(String text) {
// // // // // // // // // // // // //     return pw.Container(
// // // // // // // // // // // // //       width: 80,
// // // // // // // // // // // // //       height: 80,
// // // // // // // // // // // // //       alignment: pw.Alignment.center,
// // // // // // // // // // // // //       decoration: const pw.BoxDecoration(color: PdfColors.teal),
// // // // // // // // // // // // //       child: pw.Text(
// // // // // // // // // // // // //         text,
// // // // // // // // // // // // //         style: pw.TextStyle(color: PdfColors.white, fontSize: 10),
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }
// // // // // // // // // // // // // }

// // // // // // // // // // // // // // ------------------ Flutter Hexagon -----------------
// // // // // // // // // // // // // class _HexagonLabel extends StatelessWidget {
// // // // // // // // // // // // //   final String text;
// // // // // // // // // // // // //   const _HexagonLabel(this.text);

// // // // // // // // // // // // //   @override
// // // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // // //     return Container(
// // // // // // // // // // // // //       width: 80,
// // // // // // // // // // // // //       height: 80,
// // // // // // // // // // // // //       alignment: Alignment.center,
// // // // // // // // // // // // //       decoration: const BoxDecoration(
// // // // // // // // // // // // //         color: Colors.teal,
// // // // // // // // // // // // //         shape:
// // // // // // // // // // // // //             BoxShape.rectangle, // placeholder (real hexagon can use ClipPath)
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //       child: Text(
// // // // // // // // // // // // //         text,
// // // // // // // // // // // // //         style: const TextStyle(color: Colors.white, fontSize: 10),
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }
// // // // // // // // // // // // // }

// // // // // // // // // // // // // import 'dart:typed_data';
// // // // // // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // // // // // import 'package:flutter/services.dart' show rootBundle;
// // // // // // // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // // // // // // class ResumeScreen extends StatelessWidget {
// // // // // // // // // // // // //   ResumeScreen({super.key});

// // // // // // // // // // // // //   // ---------------- Data ----------------
// // // // // // // // // // // // //   final String fullName = "Kent Fantastic";
// // // // // // // // // // // // //   final String jobTitle = "Portfolio Seller | IBM Watson";
// // // // // // // // // // // // //   final String summary =
// // // // // // // // // // // // //       "Technology, data and account management come together to form the essence of my professional life. "
// // // // // // // // // // // // //       "I have worked with many companies over the years to help them realize and achieve their needs for BI and data solutions while excelling at creating long lasting professional relationships. "
// // // // // // // // // // // // //       "Having been on the technical side of the business building products, I offer a unique perspective and reliability to clients.";

// // // // // // // // // // // // //   final List<String> skills = [
// // // // // // // // // // // // //     ".Net",
// // // // // // // // // // // // //     "Business Analysis",
// // // // // // // // // // // // //     "Business Development",
// // // // // // // // // // // // //     "Data Analysis",
// // // // // // // // // // // // //     "Data Visualization",
// // // // // // // // // // // // //     "Digital Experience",
// // // // // // // // // // // // //     "Digital Marketing",
// // // // // // // // // // // // //     "ETL",
// // // // // // // // // // // // //     "Finance",
// // // // // // // // // // // // //     "Google Ad Words",
// // // // // // // // // // // // //     "Philosophizing",
// // // // // // // // // // // // //     "PowerPoint",
// // // // // // // // // // // // //     "Product Management",
// // // // // // // // // // // // //   ];

// // // // // // // // // // // // //   final List<Map<String, dynamic>> experiences = [
// // // // // // // // // // // // //     {
// // // // // // // // // // // // //       "title": "Account Executive",
// // // // // // // // // // // // //       "company": "WATSON CUSTOMER ENGAGEMENT / IBM - Atlanta, USA",
// // // // // // // // // // // // //       "duration": "Jan 2018 _ Apr 2020",
// // // // // // // // // // // // //       "points": [
// // // // // // // // // // // // //         "Exceeded my annual revenue target by over 40%.",
// // // // // // // // // // // // //         "Appointed as a mentor for new employees.",
// // // // // // // // // // // // //         "Sold 4M across multiple sectors with no footprints.",
// // // // // // // // // // // // //         "Came up with an innovative and bold idea later adopted company-wide.",
// // // // // // // // // // // // //         "Ranked as an innovator and top 4 in leadership track.",
// // // // // // // // // // // // //       ],
// // // // // // // // // // // // //     },
// // // // // // // // // // // // //     {
// // // // // // // // // // // // //       "title": "Partner",
// // // // // // // // // // // // //       "company": "TECHNOSOFT CONSULTING _ Atlanta, Georgia",
// // // // // // // // // // // // //       "duration": "Dec 2013 _ Present",
// // // // // // // // // // // // //       "points": [
// // // // // // // // // // // // //         "Focused on IT consulting, software development and recruitment.",
// // // // // // // // // // // // //         "Worked with senior management for strategic hiring.",
// // // // // // // // // // // // //         "Managed recruitment campaigns and client relations.",
// // // // // // // // // // // // //       ],
// // // // // // // // // // // // //     },
// // // // // // // // // // // // //   ];

// // // // // // // // // // // // //   final List<Map<String, String>> education = [
// // // // // // // // // // // // //     {
// // // // // // // // // // // // //       "school": "Georgia State University",
// // // // // // // // // // // // //       "degree": "Atlanta / Masters of Education (2012)",
// // // // // // // // // // // // //       "gpa": "4.0 GPA",
// // // // // // // // // // // // //     },
// // // // // // // // // // // // //     {
// // // // // // // // // // // // //       "school": "Georgia Tech University",
// // // // // // // // // // // // //       "degree": "Art Education (2010)",
// // // // // // // // // // // // //       "gpa": "4.0 GPA",
// // // // // // // // // // // // //     },
// // // // // // // // // // // // //   ];

// // // // // // // // // // // // //   final List<String> certifications = ["Google Analytics", "Google AdWords"];

// // // // // // // // // // // // //   final List<String> languages = [
// // // // // // // // // // // // //     "English _ Native",
// // // // // // // // // // // // //     "Urdu _ Native",
// // // // // // // // // // // // //     "Hindi _ Native",
// // // // // // // // // // // // //     "Arabic _ Beginner",
// // // // // // // // // // // // //     "Bengali _ Beginner",
// // // // // // // // // // // // //   ];

// // // // // // // // // // // // //   final List<String> capabilities = [
// // // // // // // // // // // // //     "Leadership",
// // // // // // // // // // // // //     "Problem Solving",
// // // // // // // // // // // // //     "Communication",
// // // // // // // // // // // // //     "Team Work",
// // // // // // // // // // // // //     "Creativity",
// // // // // // // // // // // // //     "Adaptability",
// // // // // // // // // // // // //   ];

// // // // // // // // // // // // //   // ---------------- Flutter UI ----------------
// // // // // // // // // // // // //   @override
// // // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // // //     return Scaffold(
// // // // // // // // // // // // //       appBar: AppBar(
// // // // // // // // // // // // //         title: const Text("Resume"),
// // // // // // // // // // // // //         actions: [
// // // // // // // // // // // // //           IconButton(
// // // // // // // // // // // // //             icon: const Icon(Icons.print),
// // // // // // // // // // // // //             onPressed: () async {
// // // // // // // // // // // // //               await _generatePdf();
// // // // // // // // // // // // //             },
// // // // // // // // // // // // //           ),
// // // // // // // // // // // // //         ],
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //       body: Row(
// // // // // // // // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // //         children: [
// // // // // // // // // // // // //           // Left side
// // // // // // // // // // // // //           Expanded(
// // // // // // // // // // // // //             flex: 2,
// // // // // // // // // // // // //             child: Padding(
// // // // // // // // // // // // //               padding: const EdgeInsets.all(16),
// // // // // // // // // // // // //               child: ListView(
// // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // //                   Row(
// // // // // // // // // // // // //                     children: [
// // // // // // // // // // // // //                       CircleAvatar(
// // // // // // // // // // // // //                         radius: 40,
// // // // // // // // // // // // //                         backgroundImage: AssetImage("images/b.png"),
// // // // // // // // // // // // //                       ),
// // // // // // // // // // // // //                       const SizedBox(width: 16),
// // // // // // // // // // // // //                       Column(
// // // // // // // // // // // // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // //                         children: [
// // // // // // // // // // // // //                           Text(
// // // // // // // // // // // // //                             fullName,
// // // // // // // // // // // // //                             style: const TextStyle(
// // // // // // // // // // // // //                               fontSize: 20,
// // // // // // // // // // // // //                               fontWeight: FontWeight.bold,
// // // // // // // // // // // // //                             ),
// // // // // // // // // // // // //                           ),
// // // // // // // // // // // // //                           Text(
// // // // // // // // // // // // //                             jobTitle,
// // // // // // // // // // // // //                             style: const TextStyle(color: Colors.red),
// // // // // // // // // // // // //                           ),
// // // // // // // // // // // // //                         ],
// // // // // // // // // // // // //                       ),
// // // // // // // // // // // // //                     ],
// // // // // // // // // // // // //                   ),
// // // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // // //                   _sectionTitle("SUMMARY"),
// // // // // // // // // // // // //                   Text(summary, textAlign: TextAlign.justify),
// // // // // // // // // // // // //                   const SizedBox(height: 24),

// // // // // // // // // // // // //                   _sectionTitle("SKILLS & STRENGTHS"),
// // // // // // // // // // // // //                   Wrap(
// // // // // // // // // // // // //                     spacing: 8,
// // // // // // // // // // // // //                     runSpacing: 8,
// // // // // // // // // // // // //                     children: [for (var c in skills) Chip(label: Text(c))],
// // // // // // // // // // // // //                   ),
// // // // // // // // // // // // //                   const SizedBox(height: 24),

// // // // // // // // // // // // //                   _sectionTitle("CAPABILITIES"),
// // // // // // // // // // // // //                   Wrap(
// // // // // // // // // // // // //                     spacing: 12,
// // // // // // // // // // // // //                     runSpacing: 12,
// // // // // // // // // // // // //                     children: [for (var c in capabilities) HexagonLabel(c)],
// // // // // // // // // // // // //                   ),

// // // // // // // // // // // // //                   const SizedBox(height: 24),
// // // // // // // // // // // // //                   _sectionTitle("EXPERIENCE"),
// // // // // // // // // // // // //                   for (var exp in experiences) ...[
// // // // // // // // // // // // //                     Text(
// // // // // // // // // // // // //                       exp["title"]!,
// // // // // // // // // // // // //                       style: const TextStyle(
// // // // // // // // // // // // //                         fontWeight: FontWeight.bold,
// // // // // // // // // // // // //                         fontSize: 16,
// // // // // // // // // // // // //                       ),
// // // // // // // // // // // // //                     ),
// // // // // // // // // // // // //                     Text(
// // // // // // // // // // // // //                       "${exp["company"]} | ${exp["duration"]}",
// // // // // // // // // // // // //                       style: const TextStyle(color: Colors.grey),
// // // // // // // // // // // // //                     ),
// // // // // // // // // // // // //                     const SizedBox(height: 8),
// // // // // // // // // // // // //                     Column(
// // // // // // // // // // // // //                       crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // //                       children: (exp["points"] as List<String>)
// // // // // // // // // // // // //                           .map(
// // // // // // // // // // // // //                             (p) => Row(
// // // // // // // // // // // // //                               crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // // //                               children: [
// // // // // // // // // // // // //                                 const Text("• "),
// // // // // // // // // // // // //                                 Expanded(child: Text(p)),
// // // // // // // // // // // // //                               ],
// // // // // // // // // // // // //                             ),
// // // // // // // // // // // // //                           )
// // // // // // // // // // // // //                           .toList(),
// // // // // // // // // // // // //                     ),
// // // // // // // // // // // // //                     const SizedBox(height: 16),
// // // // // // // // // // // // //                   ],
// // // // // // // // // // // // //                 ],
// // // // // // // // // // // // //               ),
// // // // // // // // // // // // //             ),
// // // // // // // // // // // // //           ),

// // // // // // // // // // // // //           // Right side
// // // // // // // // // // // // //           Expanded(
// // // // // // // // // // // // //             flex: 1,
// // // // // // // // // // // // //             child: Container(
// // // // // // // // // // // // //               color: Colors.grey.shade100,
// // // // // // // // // // // // //               padding: const EdgeInsets.all(16),
// // // // // // // // // // // // //               child: ListView(
// // // // // // // // // // // // //                 children: [
// // // // // // // // // // // // //                   _sectionTitle("CONTACT INFO"),
// // // // // // // // // // // // //                   Text("Atlanta GA, USA"),
// // // // // // // // // // // // //                   Text("KentF@gmail.com"),
// // // // // // // // // // // // //                   Text("678-887-5307"),
// // // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // // //                   _sectionTitle("EDUCATION"),
// // // // // // // // // // // // //                   for (var edu in education) ...[
// // // // // // // // // // // // //                     Text(
// // // // // // // // // // // // //                       edu["school"]!,
// // // // // // // // // // // // //                       style: const TextStyle(fontWeight: FontWeight.bold),
// // // // // // // // // // // // //                     ),
// // // // // // // // // // // // //                     Text(edu["degree"]!),
// // // // // // // // // // // // //                     Text(edu["gpa"]!),
// // // // // // // // // // // // //                     const SizedBox(height: 8),
// // // // // // // // // // // // //                   ],
// // // // // // // // // // // // //                   _sectionTitle("CERTIFICATIONS"),
// // // // // // // // // // // // //                   for (var c in certifications) Text(c),
// // // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // // //                   _sectionTitle("PORTFOLIO | WEBSITE"),
// // // // // // // // // // // // //                   Text("bit.ly/3efc7s"),
// // // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // // //                   _sectionTitle("LANGUAGES"),
// // // // // // // // // // // // //                   for (var l in languages) Text(l),
// // // // // // // // // // // // //                 ],
// // // // // // // // // // // // //               ),
// // // // // // // // // // // // //             ),
// // // // // // // // // // // // //           ),
// // // // // // // // // // // // //         ],
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }

// // // // // // // // // // // // //   Widget _sectionTitle(String title) {
// // // // // // // // // // // // //     return Padding(
// // // // // // // // // // // // //       padding: const EdgeInsets.symmetric(vertical: 8),
// // // // // // // // // // // // //       child: Text(
// // // // // // // // // // // // //         title.toUpperCase(),
// // // // // // // // // // // // //         style: const TextStyle(
// // // // // // // // // // // // //           fontSize: 16,
// // // // // // // // // // // // //           fontWeight: FontWeight.bold,
// // // // // // // // // // // // //           color: Colors.red,
// // // // // // // // // // // // //         ),
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }

// // // // // // // // // // // // //   // ---------------- PDF Generator ----------------
// // // // // // // // // // // // //   Future<void> _generatePdf() async {
// // // // // // // // // // // // //     final pdf = pw.Document();
// // // // // // // // // // // // //     final profileImage = (await rootBundle.load(
// // // // // // // // // // // // //       "images/b.png",
// // // // // // // // // // // // //     )).buffer.asUint8List();

// // // // // // // // // // // // //     pdf.addPage(
// // // // // // // // // // // // //       pw.Page(
// // // // // // // // // // // // //         margin: const pw.EdgeInsets.all(20),
// // // // // // // // // // // // //         build: (pw.Context context) {
// // // // // // // // // // // // //           return pw.Row(
// // // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // //             children: [
// // // // // // // // // // // // //               // Left column
// // // // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // // // //                 flex: 2,
// // // // // // // // // // // // //                 child: pw.Column(
// // // // // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // //                   children: [
// // // // // // // // // // // // //                     pw.Row(
// // // // // // // // // // // // //                       children: [
// // // // // // // // // // // // //                         pw.Container(
// // // // // // // // // // // // //                           width: 80,
// // // // // // // // // // // // //                           height: 80,
// // // // // // // // // // // // //                           decoration: pw.BoxDecoration(
// // // // // // // // // // // // //                             shape: pw.BoxShape.circle,
// // // // // // // // // // // // //                             image: pw.DecorationImage(
// // // // // // // // // // // // //                               image: pw.MemoryImage(profileImage),
// // // // // // // // // // // // //                               fit: pw.BoxFit.cover,
// // // // // // // // // // // // //                             ),
// // // // // // // // // // // // //                           ),
// // // // // // // // // // // // //                         ),
// // // // // // // // // // // // //                         pw.SizedBox(width: 16),
// // // // // // // // // // // // //                         pw.Column(
// // // // // // // // // // // // //                           crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // //                           children: [
// // // // // // // // // // // // //                             pw.Text(
// // // // // // // // // // // // //                               fullName,
// // // // // // // // // // // // //                               style: pw.TextStyle(
// // // // // // // // // // // // //                                 fontSize: 20,
// // // // // // // // // // // // //                                 fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // //                               ),
// // // // // // // // // // // // //                             ),
// // // // // // // // // // // // //                             pw.Text(
// // // // // // // // // // // // //                               jobTitle,
// // // // // // // // // // // // //                               style: pw.TextStyle(color: PdfColors.red),
// // // // // // // // // // // // //                             ),
// // // // // // // // // // // // //                           ],
// // // // // // // // // // // // //                         ),
// // // // // // // // // // // // //                       ],
// // // // // // // // // // // // //                     ),
// // // // // // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // // // // // //                     _pdfSectionTitle("SUMMARY"),
// // // // // // // // // // // // //                     pw.Text(summary),
// // // // // // // // // // // // //                     pw.SizedBox(height: 24),
// // // // // // // // // // // // //                     _pdfSectionTitle("SKILLS & STRENGTHS"),
// // // // // // // // // // // // //                     pw.Wrap(
// // // // // // // // // // // // //                       spacing: 6,
// // // // // // // // // // // // //                       runSpacing: 6,
// // // // // // // // // // // // //                       children: [
// // // // // // // // // // // // //                         for (var s in skills) pw.Chip(label: pw.Text(s)),
// // // // // // // // // // // // //                       ],
// // // // // // // // // // // // //                     ),
// // // // // // // // // // // // //                     pw.SizedBox(height: 24),
// // // // // // // // // // // // //                     _pdfSectionTitle("CAPABILITIES"),
// // // // // // // // // // // // //                     pw.Wrap(
// // // // // // // // // // // // //                       spacing: 12,
// // // // // // // // // // // // //                       runSpacing: 12,
// // // // // // // // // // // // //                       children: [for (var c in capabilities) _pdfHexagon(c)],
// // // // // // // // // // // // //                     ),
// // // // // // // // // // // // //                     pw.SizedBox(height: 24),
// // // // // // // // // // // // //                     _pdfSectionTitle("EXPERIENCE"),
// // // // // // // // // // // // //                     for (var exp in experiences) ...[
// // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // //                         exp["title"]!,
// // // // // // // // // // // // //                         style: pw.TextStyle(
// // // // // // // // // // // // //                           fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // //                           fontSize: 14,
// // // // // // // // // // // // //                         ),
// // // // // // // // // // // // //                       ),
// // // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // // //                         "${exp["company"]} | ${exp["duration"]}",
// // // // // // // // // // // // //                         style: pw.TextStyle(color: PdfColors.grey),
// // // // // // // // // // // // //                       ),
// // // // // // // // // // // // //                       pw.SizedBox(height: 8),
// // // // // // // // // // // // //                       pw.Column(
// // // // // // // // // // // // //                         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // //                         children: (exp["points"] as List<String>)
// // // // // // // // // // // // //                             .map((p) => pw.Bullet(text: p))
// // // // // // // // // // // // //                             .toList(),
// // // // // // // // // // // // //                       ),
// // // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // // //                     ],
// // // // // // // // // // // // //                   ],
// // // // // // // // // // // // //                 ),
// // // // // // // // // // // // //               ),
// // // // // // // // // // // // //               // Right column
// // // // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // // // //                 flex: 1,
// // // // // // // // // // // // //                 child: pw.Container(
// // // // // // // // // // // // //                   color: PdfColors.grey200,
// // // // // // // // // // // // //                   padding: const pw.EdgeInsets.all(16),
// // // // // // // // // // // // //                   child: pw.Column(
// // // // // // // // // // // // //                     crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // // //                     children: [
// // // // // // // // // // // // //                       _pdfSectionTitle("CONTACT INFO"),
// // // // // // // // // // // // //                       pw.Text("Atlanta GA, USA"),
// // // // // // // // // // // // //                       pw.Text("KentF@gmail.com"),
// // // // // // // // // // // // //                       pw.Text("678-887-5307"),
// // // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // // //                       _pdfSectionTitle("EDUCATION"),
// // // // // // // // // // // // //                       for (var edu in education) ...[
// // // // // // // // // // // // //                         pw.Text(
// // // // // // // // // // // // //                           edu["school"]!,
// // // // // // // // // // // // //                           style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
// // // // // // // // // // // // //                         ),
// // // // // // // // // // // // //                         pw.Text(edu["degree"]!),
// // // // // // // // // // // // //                         pw.Text(edu["gpa"]!),
// // // // // // // // // // // // //                         pw.SizedBox(height: 8),
// // // // // // // // // // // // //                       ],
// // // // // // // // // // // // //                       _pdfSectionTitle("CERTIFICATIONS"),
// // // // // // // // // // // // //                       for (var c in certifications) pw.Text(c),
// // // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // // //                       _pdfSectionTitle("PORTFOLIO | WEBSITE"),
// // // // // // // // // // // // //                       pw.Text("bit.ly/3efc7s"),
// // // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // // //                       _pdfSectionTitle("LANGUAGES"),
// // // // // // // // // // // // //                       for (var l in languages) pw.Text(l),
// // // // // // // // // // // // //                     ],
// // // // // // // // // // // // //                   ),
// // // // // // // // // // // // //                 ),
// // // // // // // // // // // // //               ),
// // // // // // // // // // // // //             ],
// // // // // // // // // // // // //           );
// // // // // // // // // // // // //         },
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );

// // // // // // // // // // // // //     await Printing.layoutPdf(
// // // // // // // // // // // // //       onLayout: (PdfPageFormat format) async => pdf.save(),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }

// // // // // // // // // // // // //   pw.Widget _pdfSectionTitle(String title) {
// // // // // // // // // // // // //     return pw.Padding(
// // // // // // // // // // // // //       padding: const pw.EdgeInsets.symmetric(vertical: 8),
// // // // // // // // // // // // //       child: pw.Text(
// // // // // // // // // // // // //         title.toUpperCase(),
// // // // // // // // // // // // //         style: pw.TextStyle(
// // // // // // // // // // // // //           fontSize: 14,
// // // // // // // // // // // // //           fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // // //           color: PdfColors.red,
// // // // // // // // // // // // //         ),
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }

// // // // // // // // // // // // //   // ---------------- Custom Widgets ----------------
// // // // // // // // // // // // // }

// // // // // // // // // // // // // class HexagonClipper extends CustomClipper<Path> {
// // // // // // // // // // // // //   @override
// // // // // // // // // // // // //   Path getClip(Size size) {
// // // // // // // // // // // // //     double w = size.width;
// // // // // // // // // // // // //     double h = size.height;
// // // // // // // // // // // // //     return Path()
// // // // // // // // // // // // //       ..moveTo(w * 0.25, 0)
// // // // // // // // // // // // //       ..lineTo(w * 0.75, 0)
// // // // // // // // // // // // //       ..lineTo(w, h * 0.5)
// // // // // // // // // // // // //       ..lineTo(w * 0.75, h)
// // // // // // // // // // // // //       ..lineTo(w * 0.25, h)
// // // // // // // // // // // // //       ..lineTo(0, h * 0.5)
// // // // // // // // // // // // //       ..close();
// // // // // // // // // // // // //   }

// // // // // // // // // // // // //   @override
// // // // // // // // // // // // //   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// // // // // // // // // // // // // }

// // // // // // // // // // // // // class HexagonLabel extends StatelessWidget {
// // // // // // // // // // // // //   final String text;
// // // // // // // // // // // // //   const HexagonLabel(this.text, {super.key});

// // // // // // // // // // // // //   @override
// // // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // // //     return ClipPath(
// // // // // // // // // // // // //       clipper: HexagonClipper(),
// // // // // // // // // // // // //       child: Container(
// // // // // // // // // // // // //         width: 90,
// // // // // // // // // // // // //         height: 90,
// // // // // // // // // // // // //         color: Colors.teal,
// // // // // // // // // // // // //         alignment: Alignment.center,
// // // // // // // // // // // // //         child: Text(
// // // // // // // // // // // // //           text,
// // // // // // // // // // // // //           textAlign: TextAlign.center,
// // // // // // // // // // // // //           style: const TextStyle(color: Colors.white, fontSize: 12),
// // // // // // // // // // // // //         ),
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     );
// // // // // // // // // // // // //   }
// // // // // // // // // // // // // }

// // // // // // // // // // // // // pw.Widget _pdfHexagon(String text) {
// // // // // // // // // // // // //   return pw.Container(
// // // // // // // // // // // // //     width: 90,
// // // // // // // // // // // // //     height: 90,
// // // // // // // // // // // // //     alignment: pw.Alignment.center,
// // // // // // // // // // // // //     child: pw.CustomPaint(
// // // // // // // // // // // // //       painter: (pw.Context context, pw.Canvas canvas, pw.Size size) {
// // // // // // // // // // // // //         final paint = pw.Paint()
// // // // // // // // // // // // //           ..color = PdfColors.teal
// // // // // // // // // // // // //           ..style = pw.PaintingStyle.fill;

// // // // // // // // // // // // //         final path = pw.Path()
// // // // // // // // // // // // //           ..moveTo(size.width * 0.25, 0)
// // // // // // // // // // // // //           ..lineTo(size.width * 0.75, 0)
// // // // // // // // // // // // //           ..lineTo(size.width, size.height * 0.5)
// // // // // // // // // // // // //           ..lineTo(size.width * 0.75, size.height)
// // // // // // // // // // // // //           ..lineTo(size.width * 0.25, size.height)
// // // // // // // // // // // // //           ..lineTo(0, size.height * 0.5)
// // // // // // // // // // // // //           ..close();

// // // // // // // // // // // // //         canvas.drawPath(path, paint);
// // // // // // // // // // // // //       },
// // // // // // // // // // // // //       child: pw.Center(
// // // // // // // // // // // // //         child: pw.Text(
// // // // // // // // // // // // //           text,
// // // // // // // // // // // // //           textAlign: pw.TextAlign.center,
// // // // // // // // // // // // //           style: pw.TextStyle(color: PdfColors.white, fontSize: 10),
// // // // // // // // // // // // //         ),
// // // // // // // // // // // // //       ),
// // // // // // // // // // // // //     ),
// // // // // // // // // // // // //   );
// // // // // // // // // // // // // }

// // // // // // // // // // // // import 'dart:typed_data';
// // // // // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // // // // import 'package:flutter/services.dart' show rootBundle;
// // // // // // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // // // // // // ----------------- Data -----------------
// // // // // // // // // // // // final String fullName = "Mary Fantastic";
// // // // // // // // // // // // final String jobTitle = "Flutter Developer";
// // // // // // // // // // // // final String summary =
// // // // // // // // // // // //     "Creative and detail-oriented Flutter developer with experience in building beautiful and functional cross-platform applications.";
// // // // // // // // // // // // final List<String> skills = [
// // // // // // // // // // // //   "Flutter",
// // // // // // // // // // // //   "Dart",
// // // // // // // // // // // //   "Firebase",
// // // // // // // // // // // //   "UI/UX Design",
// // // // // // // // // // // //   "REST APIs",
// // // // // // // // // // // //   "Git",
// // // // // // // // // // // // ];
// // // // // // // // // // // // final List<Map<String, String>> experiences = [
// // // // // // // // // // // //   {
// // // // // // // // // // // //     "role": "Flutter Developer",
// // // // // // // // // // // //     "company": "Tech Solutions",
// // // // // // // // // // // //     "duration": "2021 - Present",
// // // // // // // // // // // //     "description":
// // // // // // // // // // // //         "Developed and maintained mobile apps with Flutter, integrated REST APIs and Firebase.",
// // // // // // // // // // // //   },
// // // // // // // // // // // //   {
// // // // // // // // // // // //     "role": "Intern",
// // // // // // // // // // // //     "company": "Startup Hub",
// // // // // // // // // // // //     "duration": "2020 - 2021",
// // // // // // // // // // // //     "description": "Worked on UI design and testing of Flutter applications.",
// // // // // // // // // // // //   },
// // // // // // // // // // // // ];
// // // // // // // // // // // // final List<String> capabilities = [
// // // // // // // // // // // //   "WEB Design",
// // // // // // // // // // // //   "Web Developer",
// // // // // // // // // // // //   "Graphic Design",
// // // // // // // // // // // //   "UI/UX",
// // // // // // // // // // // // ];
// // // // // // // // // // // // final List<Map<String, String>> education = [
// // // // // // // // // // // //   {
// // // // // // // // // // // //     "degree": "BS Computer Science",
// // // // // // // // // // // //     "institution": "University of Tech",
// // // // // // // // // // // //     "year": "2020",
// // // // // // // // // // // //   },
// // // // // // // // // // // // ];
// // // // // // // // // // // // final List<String> certifications = [
// // // // // // // // // // // //   "Flutter Development Bootcamp",
// // // // // // // // // // // //   "Advanced Dart Programming",
// // // // // // // // // // // // ];
// // // // // // // // // // // // final List<String> portfolio = ["myportfolio.com", "github.com/myprofile"];
// // // // // // // // // // // // final List<String> languages = ["English", "Urdu"];

// // // // // // // // // // // // // ----------------- Hexagon Widget for Flutter -----------------
// // // // // // // // // // // // class HexagonClipper extends CustomClipper<Path> {
// // // // // // // // // // // //   @override
// // // // // // // // // // // //   Path getClip(Size size) {
// // // // // // // // // // // //     double w = size.width;
// // // // // // // // // // // //     double h = size.height;
// // // // // // // // // // // //     return Path()
// // // // // // // // // // // //       ..moveTo(w * 0.25, 0)
// // // // // // // // // // // //       ..lineTo(w * 0.75, 0)
// // // // // // // // // // // //       ..lineTo(w, h * 0.5)
// // // // // // // // // // // //       ..lineTo(w * 0.75, h)
// // // // // // // // // // // //       ..lineTo(w * 0.25, h)
// // // // // // // // // // // //       ..lineTo(0, h * 0.5)
// // // // // // // // // // // //       ..close();
// // // // // // // // // // // //   }

// // // // // // // // // // // //   @override
// // // // // // // // // // // //   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// // // // // // // // // // // // }

// // // // // // // // // // // // class HexagonLabel extends StatelessWidget {
// // // // // // // // // // // //   final String text;
// // // // // // // // // // // //   const HexagonLabel(this.text, {super.key});

// // // // // // // // // // // //   @override
// // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // //     return ClipPath(
// // // // // // // // // // // //       clipper: HexagonClipper(),
// // // // // // // // // // // //       child: Container(
// // // // // // // // // // // //         width: 90,
// // // // // // // // // // // //         height: 90,
// // // // // // // // // // // //         color: Colors.teal,
// // // // // // // // // // // //         alignment: Alignment.center,
// // // // // // // // // // // //         child: Text(
// // // // // // // // // // // //           text,
// // // // // // // // // // // //           textAlign: TextAlign.center,
// // // // // // // // // // // //           style: const TextStyle(color: Colors.white, fontSize: 12),
// // // // // // // // // // // //         ),
// // // // // // // // // // // //       ),
// // // // // // // // // // // //     );
// // // // // // // // // // // //   }
// // // // // // // // // // // // }

// // // // // // // // // // // // // ----------------- Main Resume Screen -----------------
// // // // // // // // // // // // class ResumeScreen extends StatelessWidget {
// // // // // // // // // // // //   ResumeScreen({super.key});

// // // // // // // // // // // //   // Generate PDF
// // // // // // // // // // // //   Future<Uint8List> _generatePdf() async {
// // // // // // // // // // // //     final pdf = pw.Document();
// // // // // // // // // // // //     final profileImage = pw.MemoryImage(
// // // // // // // // // // // //       (await rootBundle.load('assets/profile.jpg')).buffer.asUint8List(),
// // // // // // // // // // // //     );

// // // // // // // // // // // //     pdf.addPage(
// // // // // // // // // // // //       pw.MultiPage(
// // // // // // // // // // // //         margin: const pw.EdgeInsets.all(20),
// // // // // // // // // // // //         build: (pw.Context context) => [
// // // // // // // // // // // //           pw.Row(
// // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // //             children: [
// // // // // // // // // // // //               // LEFT PANEL
// // // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // // //                 flex: 2,
// // // // // // // // // // // //                 child: pw.Column(
// // // // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // //                   children: [
// // // // // // // // // // // //                     pw.Center(
// // // // // // // // // // // //                       child: pw.CircleAvatar(
// // // // // // // // // // // //                         radius: 50,
// // // // // // // // // // // //                         backgroundImage: profileImage,
// // // // // // // // // // // //                       ),
// // // // // // // // // // // //                     ),
// // // // // // // // // // // //                     pw.SizedBox(height: 10),
// // // // // // // // // // // //                     pw.Center(
// // // // // // // // // // // //                       child: pw.Text(
// // // // // // // // // // // //                         fullName,
// // // // // // // // // // // //                         style: pw.TextStyle(
// // // // // // // // // // // //                           fontSize: 20,
// // // // // // // // // // // //                           fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // //                         ),
// // // // // // // // // // // //                       ),
// // // // // // // // // // // //                     ),
// // // // // // // // // // // //                     pw.Center(
// // // // // // // // // // // //                       child: pw.Text(
// // // // // // // // // // // //                         jobTitle,
// // // // // // // // // // // //                         style: pw.TextStyle(
// // // // // // // // // // // //                           fontSize: 14,
// // // // // // // // // // // //                           color: PdfColors.teal,
// // // // // // // // // // // //                         ),
// // // // // // // // // // // //                       ),
// // // // // // // // // // // //                     ),
// // // // // // // // // // // //                     pw.SizedBox(height: 20),
// // // // // // // // // // // //                     _pdfSectionTitle("PROFESSIONAL SUMMARY"),
// // // // // // // // // // // //                     pw.Text(summary),
// // // // // // // // // // // //                     pw.SizedBox(height: 20),

// // // // // // // // // // // //                     _pdfSectionTitle("SKILLS & STRENGTHS"),
// // // // // // // // // // // //                     pw.Wrap(
// // // // // // // // // // // //                       spacing: 6,
// // // // // // // // // // // //                       runSpacing: 6,
// // // // // // // // // // // //                       children: [
// // // // // // // // // // // //                         for (var s in skills)
// // // // // // // // // // // //                           pw.Container(
// // // // // // // // // // // //                             padding: const pw.EdgeInsets.symmetric(
// // // // // // // // // // // //                               horizontal: 8,
// // // // // // // // // // // //                               vertical: 4,
// // // // // // // // // // // //                             ),
// // // // // // // // // // // //                             decoration: pw.BoxDecoration(
// // // // // // // // // // // //                               color: PdfColors.grey300,
// // // // // // // // // // // //                               borderRadius: pw.BorderRadius.circular(12),
// // // // // // // // // // // //                             ),
// // // // // // // // // // // //                             child: pw.Text(
// // // // // // // // // // // //                               s,
// // // // // // // // // // // //                               style: const pw.TextStyle(fontSize: 10),
// // // // // // // // // // // //                             ),
// // // // // // // // // // // //                           ),
// // // // // // // // // // // //                       ],
// // // // // // // // // // // //                     ),
// // // // // // // // // // // //                     pw.SizedBox(height: 20),

// // // // // // // // // // // //                     _pdfSectionTitle("EXPERIENCE"),
// // // // // // // // // // // //                     for (var e in experiences) ...[
// // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // //                         "${e['role']} - ${e['company']}",
// // // // // // // // // // // //                         style: pw.TextStyle(
// // // // // // // // // // // //                           fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // //                           fontSize: 12,
// // // // // // // // // // // //                         ),
// // // // // // // // // // // //                       ),
// // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // //                         e['duration'] ?? "",
// // // // // // // // // // // //                         style: pw.TextStyle(color: PdfColors.grey),
// // // // // // // // // // // //                       ),
// // // // // // // // // // // //                       pw.Text(e['description'] ?? ""),
// // // // // // // // // // // //                       pw.SizedBox(height: 10),
// // // // // // // // // // // //                     ],
// // // // // // // // // // // //                   ],
// // // // // // // // // // // //                 ),
// // // // // // // // // // // //               ),
// // // // // // // // // // // //               pw.SizedBox(width: 20),

// // // // // // // // // // // //               // RIGHT PANEL
// // // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // // //                 flex: 1,
// // // // // // // // // // // //                 child: pw.Column(
// // // // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // //                   children: [
// // // // // // // // // // // //                     _pdfSectionTitle("CONTACT"),
// // // // // // // // // // // //                     pw.Text("Phone: +92 123456789"),
// // // // // // // // // // // //                     pw.Text("Email: mary@example.com"),
// // // // // // // // // // // //                     pw.Text("Address: Karachi, Pakistan"),
// // // // // // // // // // // //                     pw.SizedBox(height: 20),

// // // // // // // // // // // //                     _pdfSectionTitle("EDUCATION"),
// // // // // // // // // // // //                     for (var e in education)
// // // // // // // // // // // //                       pw.Text(
// // // // // // // // // // // //                         "${e['degree']} - ${e['institution']} (${e['year']})",
// // // // // // // // // // // //                       ),
// // // // // // // // // // // //                     pw.SizedBox(height: 20),

// // // // // // // // // // // //                     _pdfSectionTitle("CERTIFICATIONS"),
// // // // // // // // // // // //                     for (var c in certifications) pw.Text("• $c"),
// // // // // // // // // // // //                     pw.SizedBox(height: 20),

// // // // // // // // // // // //                     _pdfSectionTitle("PORTFOLIO"),
// // // // // // // // // // // //                     for (var p in portfolio) pw.Text("• $p"),
// // // // // // // // // // // //                     pw.SizedBox(height: 20),

// // // // // // // // // // // //                     _pdfSectionTitle("LANGUAGES"),
// // // // // // // // // // // //                     for (var l in languages) pw.Text("• $l"),
// // // // // // // // // // // //                     pw.SizedBox(height: 20),

// // // // // // // // // // // //                     _pdfSectionTitle("CAPABILITIES"),
// // // // // // // // // // // //                     pw.Wrap(
// // // // // // // // // // // //                       spacing: 12,
// // // // // // // // // // // //                       runSpacing: 12,
// // // // // // // // // // // //                       children: [
// // // // // // // // // // // //                         for (var c in capabilities)
// // // // // // // // // // // //                           pw.Container(
// // // // // // // // // // // //                             width: 80,
// // // // // // // // // // // //                             height: 80,
// // // // // // // // // // // //                             alignment: pw.Alignment.center,
// // // // // // // // // // // //                             decoration: pw.BoxDecoration(
// // // // // // // // // // // //                               color: PdfColors.teal,
// // // // // // // // // // // //                               borderRadius: pw.BorderRadius.circular(8),
// // // // // // // // // // // //                             ),
// // // // // // // // // // // //                             child: pw.Text(
// // // // // // // // // // // //                               c,
// // // // // // // // // // // //                               textAlign: pw.TextAlign.center,
// // // // // // // // // // // //                               style: pw.TextStyle(
// // // // // // // // // // // //                                 color: PdfColors.white,
// // // // // // // // // // // //                                 fontSize: 10,
// // // // // // // // // // // //                               ),
// // // // // // // // // // // //                             ),
// // // // // // // // // // // //                           ),
// // // // // // // // // // // //                       ],
// // // // // // // // // // // //                     ),
// // // // // // // // // // // //                   ],
// // // // // // // // // // // //                 ),
// // // // // // // // // // // //               ),
// // // // // // // // // // // //             ],
// // // // // // // // // // // //           ),
// // // // // // // // // // // //         ],
// // // // // // // // // // // //       ),
// // // // // // // // // // // //     );

// // // // // // // // // // // //     return pdf.save();
// // // // // // // // // // // //   }

// // // // // // // // // // // //   // Flutter helper for section title
// // // // // // // // // // // //   static Widget _sectionTitle(String text) => Padding(
// // // // // // // // // // // //     padding: const EdgeInsets.symmetric(vertical: 8),
// // // // // // // // // // // //     child: Text(
// // // // // // // // // // // //       text,
// // // // // // // // // // // //       style: const TextStyle(
// // // // // // // // // // // //         fontSize: 16,
// // // // // // // // // // // //         fontWeight: FontWeight.bold,
// // // // // // // // // // // //         color: Colors.teal,
// // // // // // // // // // // //       ),
// // // // // // // // // // // //     ),
// // // // // // // // // // // //   );

// // // // // // // // // // // //   // PDF helper for section title
// // // // // // // // // // // //   pw.Widget _pdfSectionTitle(String text) => pw.Padding(
// // // // // // // // // // // //     padding: const pw.EdgeInsets.symmetric(vertical: 8),
// // // // // // // // // // // //     child: pw.Text(
// // // // // // // // // // // //       text,
// // // // // // // // // // // //       style: pw.TextStyle(
// // // // // // // // // // // //         fontSize: 14,
// // // // // // // // // // // //         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // //         color: PdfColors.teal,
// // // // // // // // // // // //       ),
// // // // // // // // // // // //     ),
// // // // // // // // // // // //   );

// // // // // // // // // // // //   @override
// // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // //     return Scaffold(
// // // // // // // // // // // //       appBar: AppBar(
// // // // // // // // // // // //         title: const Text("Resume"),
// // // // // // // // // // // //         actions: [
// // // // // // // // // // // //           IconButton(
// // // // // // // // // // // //             icon: const Icon(Icons.print),
// // // // // // // // // // // //             onPressed: () async {
// // // // // // // // // // // //               final pdf = await _generatePdf();
// // // // // // // // // // // //               await Printing.layoutPdf(onLayout: (format) async => pdf);
// // // // // // // // // // // //             },
// // // // // // // // // // // //           ),
// // // // // // // // // // // //         ],
// // // // // // // // // // // //       ),
// // // // // // // // // // // //       body: Row(
// // // // // // // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // //         children: [
// // // // // // // // // // // //           // LEFT PANEL
// // // // // // // // // // // //           Expanded(
// // // // // // // // // // // //             flex: 2,
// // // // // // // // // // // //             child: ListView(
// // // // // // // // // // // //               padding: const EdgeInsets.all(16),
// // // // // // // // // // // //               children: [
// // // // // // // // // // // //                 const CircleAvatar(
// // // // // // // // // // // //                   radius: 50,
// // // // // // // // // // // //                   backgroundImage: AssetImage("assets/profile.jpg"),
// // // // // // // // // // // //                 ),
// // // // // // // // // // // //                 const SizedBox(height: 10),
// // // // // // // // // // // //                 Text(
// // // // // // // // // // // //                   fullName,
// // // // // // // // // // // //                   textAlign: TextAlign.center,
// // // // // // // // // // // //                   style: const TextStyle(
// // // // // // // // // // // //                     fontSize: 20,
// // // // // // // // // // // //                     fontWeight: FontWeight.bold,
// // // // // // // // // // // //                   ),
// // // // // // // // // // // //                 ),
// // // // // // // // // // // //                 Text(
// // // // // // // // // // // //                   jobTitle,
// // // // // // // // // // // //                   textAlign: TextAlign.center,
// // // // // // // // // // // //                   style: const TextStyle(fontSize: 14, color: Colors.teal),
// // // // // // // // // // // //                 ),
// // // // // // // // // // // //                 const SizedBox(height: 20),
// // // // // // // // // // // //                 _sectionTitle("PROFESSIONAL SUMMARY"),
// // // // // // // // // // // //                 Text(summary),
// // // // // // // // // // // //                 const SizedBox(height: 20),
// // // // // // // // // // // //                 _sectionTitle("SKILLS & STRENGTHS"),
// // // // // // // // // // // //                 Wrap(
// // // // // // // // // // // //                   spacing: 6,
// // // // // // // // // // // //                   runSpacing: 6,
// // // // // // // // // // // //                   children: [
// // // // // // // // // // // //                     for (var s in skills)
// // // // // // // // // // // //                       Chip(
// // // // // // // // // // // //                         label: Text(s),
// // // // // // // // // // // //                         backgroundColor: Colors.grey.shade200,
// // // // // // // // // // // //                       ),
// // // // // // // // // // // //                   ],
// // // // // // // // // // // //                 ),
// // // // // // // // // // // //                 const SizedBox(height: 20),
// // // // // // // // // // // //                 _sectionTitle("EXPERIENCE"),
// // // // // // // // // // // //                 for (var e in experiences) ...[
// // // // // // // // // // // //                   Text(
// // // // // // // // // // // //                     "${e['role']} - ${e['company']}",
// // // // // // // // // // // //                     style: const TextStyle(fontWeight: FontWeight.bold),
// // // // // // // // // // // //                   ),
// // // // // // // // // // // //                   Text(
// // // // // // // // // // // //                     e['duration'] ?? "",
// // // // // // // // // // // //                     style: const TextStyle(color: Colors.grey),
// // // // // // // // // // // //                   ),
// // // // // // // // // // // //                   Text(e['description'] ?? ""),
// // // // // // // // // // // //                   const SizedBox(height: 10),
// // // // // // // // // // // //                 ],
// // // // // // // // // // // //               ],
// // // // // // // // // // // //             ),
// // // // // // // // // // // //           ),
// // // // // // // // // // // //           const SizedBox(width: 16),

// // // // // // // // // // // //           // RIGHT PANEL
// // // // // // // // // // // //           Expanded(
// // // // // // // // // // // //             flex: 1,
// // // // // // // // // // // //             child: ListView(
// // // // // // // // // // // //               padding: const EdgeInsets.all(16),
// // // // // // // // // // // //               children: [
// // // // // // // // // // // //                 _sectionTitle("CONTACT"),
// // // // // // // // // // // //                 const Text("Phone: +92 123456789"),
// // // // // // // // // // // //                 const Text("Email: mary@example.com"),
// // // // // // // // // // // //                 const Text("Address: Karachi, Pakistan"),
// // // // // // // // // // // //                 const SizedBox(height: 20),

// // // // // // // // // // // //                 _sectionTitle("EDUCATION"),
// // // // // // // // // // // //                 for (var e in education)
// // // // // // // // // // // //                   Text("${e['degree']} - ${e['institution']} (${e['year']})"),
// // // // // // // // // // // //                 const SizedBox(height: 20),

// // // // // // // // // // // //                 _sectionTitle("CERTIFICATIONS"),
// // // // // // // // // // // //                 for (var c in certifications) Text("• $c"),
// // // // // // // // // // // //                 const SizedBox(height: 20),

// // // // // // // // // // // //                 _sectionTitle("PORTFOLIO"),
// // // // // // // // // // // //                 for (var p in portfolio) Text("• $p"),
// // // // // // // // // // // //                 const SizedBox(height: 20),

// // // // // // // // // // // //                 _sectionTitle("LANGUAGES"),
// // // // // // // // // // // //                 for (var l in languages) Text("• $l"),
// // // // // // // // // // // //                 const SizedBox(height: 20),

// // // // // // // // // // // //                 _sectionTitle("CAPABILITIES"),
// // // // // // // // // // // //                 Wrap(
// // // // // // // // // // // //                   spacing: 10,
// // // // // // // // // // // //                   runSpacing: 10,
// // // // // // // // // // // //                   children: [for (var c in capabilities) HexagonLabel(c)],
// // // // // // // // // // // //                 ),
// // // // // // // // // // // //               ],
// // // // // // // // // // // //             ),
// // // // // // // // // // // //           ),
// // // // // // // // // // // //         ],
// // // // // // // // // // // //       ),
// // // // // // // // // // // //     );
// // // // // // // // // // // //   }
// // // // // // // // // // // // }
// // // // // // // // // // // // import 'dart:typed_data';
// // // // // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // // // // import 'package:flutter/services.dart' show rootBundle, Uint8List;
// // // // // // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // // // // // class Resume1Screen extends StatelessWidget {
// // // // // // // // // // // //   Resume1Screen({super.key});

// // // // // // // // // // // //   // ---------------- Profile Data ----------------
// // // // // // // // // // // //   final String fullName = "Mary Fantastic";
// // // // // // // // // // // //   final String jobTitle = "Flutter Developer";
// // // // // // // // // // // //   final String summary =
// // // // // // // // // // // //       "Passionate Flutter developer with 3+ years of experience building responsive and scalable mobile applications. Skilled in UI/UX, Firebase, and state management.";

// // // // // // // // // // // //   final List<String> skills = [
// // // // // // // // // // // //     "Flutter",
// // // // // // // // // // // //     "Dart",
// // // // // // // // // // // //     "Firebase",
// // // // // // // // // // // //     "REST API",
// // // // // // // // // // // //     "Git",
// // // // // // // // // // // //     "UI/UX",
// // // // // // // // // // // //   ];

// // // // // // // // // // // //   final List<String> capabilities = [
// // // // // // // // // // // //     "App Design",
// // // // // // // // // // // //     "Clean Code",
// // // // // // // // // // // //     "Team Work",
// // // // // // // // // // // //     "Problem Solving",
// // // // // // // // // // // //     "Debugging",
// // // // // // // // // // // //     "Agile",
// // // // // // // // // // // //   ];

// // // // // // // // // // // //   final List<String> experience = [
// // // // // // // // // // // //     "Flutter Developer @ ABC Tech (2021 - Present)",
// // // // // // // // // // // //     "Mobile Developer @ XYZ Solutions (2019 - 2021)",
// // // // // // // // // // // //   ];

// // // // // // // // // // // //   final List<String> education = [
// // // // // // // // // // // //     "BS Computer Science - University of Technology",
// // // // // // // // // // // //   ];

// // // // // // // // // // // //   final List<String> certifications = [
// // // // // // // // // // // //     "Flutter Development Bootcamp",
// // // // // // // // // // // //     "Google UX Design",
// // // // // // // // // // // //   ];

// // // // // // // // // // // //   final List<String> languages = ["English", "Urdu"];

// // // // // // // // // // // //   // ---------------- Flutter UI ----------------
// // // // // // // // // // // //   @override
// // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // //     return Scaffold(
// // // // // // // // // // // //       appBar: AppBar(
// // // // // // // // // // // //         title: const Text("Resume"),
// // // // // // // // // // // //         actions: [
// // // // // // // // // // // //           IconButton(
// // // // // // // // // // // //             icon: const Icon(Icons.print),
// // // // // // // // // // // //             onPressed: () async {
// // // // // // // // // // // //               await Printing.layoutPdf(
// // // // // // // // // // // //                 onLayout: (PdfPageFormat format) async {
// // // // // // // // // // // //                   final pdf = await _generatePdf(format);
// // // // // // // // // // // //                   return pdf.save();
// // // // // // // // // // // //                 },
// // // // // // // // // // // //               );
// // // // // // // // // // // //             },
// // // // // // // // // // // //           ),
// // // // // // // // // // // //         ],
// // // // // // // // // // // //       ),
// // // // // // // // // // // //       body: Row(
// // // // // // // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // //         children: [
// // // // // // // // // // // //           // -------- Left Section --------
// // // // // // // // // // // //           Expanded(
// // // // // // // // // // // //             flex: 2,
// // // // // // // // // // // //             child: SingleChildScrollView(
// // // // // // // // // // // //               padding: const EdgeInsets.all(16),
// // // // // // // // // // // //               child: Column(
// // // // // // // // // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // //                 children: [
// // // // // // // // // // // //                   const CircleAvatar(
// // // // // // // // // // // //                     radius: 50,
// // // // // // // // // // // //                     backgroundImage: AssetImage("assets/profile.jpg"),
// // // // // // // // // // // //                   ),
// // // // // // // // // // // //                   const SizedBox(height: 12),
// // // // // // // // // // // //                   Text(
// // // // // // // // // // // //                     fullName,
// // // // // // // // // // // //                     style: const TextStyle(
// // // // // // // // // // // //                       fontSize: 22,
// // // // // // // // // // // //                       fontWeight: FontWeight.bold,
// // // // // // // // // // // //                     ),
// // // // // // // // // // // //                   ),
// // // // // // // // // // // //                   Text(
// // // // // // // // // // // //                     jobTitle,
// // // // // // // // // // // //                     style: const TextStyle(
// // // // // // // // // // // //                       fontSize: 16,
// // // // // // // // // // // //                       fontStyle: FontStyle.italic,
// // // // // // // // // // // //                     ),
// // // // // // // // // // // //                   ),
// // // // // // // // // // // //                   const Divider(height: 32),
// // // // // // // // // // // //                   _sectionTitle("Summary"),
// // // // // // // // // // // //                   Text(summary),
// // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // //                   _sectionTitle("Skills & Strengths"),
// // // // // // // // // // // //                   Wrap(
// // // // // // // // // // // //                     spacing: 6,
// // // // // // // // // // // //                     runSpacing: 6,
// // // // // // // // // // // //                     children: [
// // // // // // // // // // // //                       for (var s in skills)
// // // // // // // // // // // //                         Chip(label: Text(s), backgroundColor: Colors.teal[100]),
// // // // // // // // // // // //                     ],
// // // // // // // // // // // //                   ),
// // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // //                   _sectionTitle("Capabilities"),
// // // // // // // // // // // //                   Wrap(
// // // // // // // // // // // //                     spacing: 12,
// // // // // // // // // // // //                     runSpacing: 12,
// // // // // // // // // // // //                     children: [for (var c in capabilities) _HexagonLabel(c)],
// // // // // // // // // // // //                   ),
// // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // //                   _sectionTitle("Experience"),
// // // // // // // // // // // //                   for (var e in experience) Text("• $e"),
// // // // // // // // // // // //                 ],
// // // // // // // // // // // //               ),
// // // // // // // // // // // //             ),
// // // // // // // // // // // //           ),

// // // // // // // // // // // //           // -------- Right Section --------
// // // // // // // // // // // //           Expanded(
// // // // // // // // // // // //             flex: 1,
// // // // // // // // // // // //             child: Container(
// // // // // // // // // // // //               color: Colors.grey[200],
// // // // // // // // // // // //               padding: const EdgeInsets.all(16),
// // // // // // // // // // // //               child: Column(
// // // // // // // // // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // // //                 children: [
// // // // // // // // // // // //                   _sectionTitle("Contact"),
// // // // // // // // // // // //                   const Text("📧 mary@example.com"),
// // // // // // // // // // // //                   const Text("📱 +92 300 1234567"),
// // // // // // // // // // // //                   const Text("🌐 www.maryportfolio.com"),
// // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // //                   _sectionTitle("Education"),
// // // // // // // // // // // //                   for (var edu in education) Text("• $edu"),
// // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // //                   _sectionTitle("Certifications"),
// // // // // // // // // // // //                   for (var c in certifications) Text("• $c"),
// // // // // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // // // // //                   _sectionTitle("Languages"),
// // // // // // // // // // // //                   for (var l in languages) Text("• $l"),
// // // // // // // // // // // //                 ],
// // // // // // // // // // // //               ),
// // // // // // // // // // // //             ),
// // // // // // // // // // // //           ),
// // // // // // // // // // // //         ],
// // // // // // // // // // // //       ),
// // // // // // // // // // // //     );
// // // // // // // // // // // //   }

// // // // // // // // // // // //   // ---------------- PDF Generator ----------------
// // // // // // // // // // // //   Future<pw.Document> _generatePdf(PdfPageFormat format) async {
// // // // // // // // // // // //     final pdf = pw.Document();

// // // // // // // // // // // //     final imageData = await rootBundle.load("assets/profile.jpg");
// // // // // // // // // // // //     final Uint8List imageBytes = imageData.buffer.asUint8List();
// // // // // // // // // // // //     final profileImage = pw.MemoryImage(imageBytes);

// // // // // // // // // // // //     pdf.addPage(
// // // // // // // // // // // //       pw.MultiPage(
// // // // // // // // // // // //         margin: const pw.EdgeInsets.all(16),
// // // // // // // // // // // //         build: (context) => [
// // // // // // // // // // // //           pw.Row(
// // // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // //             children: [
// // // // // // // // // // // //               // Left Section
// // // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // // //                 flex: 2,
// // // // // // // // // // // //                 child: pw.Column(
// // // // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // //                   children: [
// // // // // // // // // // // //                     pw.Center(
// // // // // // // // // // // //                       child: pw.Container(
// // // // // // // // // // // //                         width: 100,
// // // // // // // // // // // //                         height: 100,
// // // // // // // // // // // //                         decoration: pw.BoxDecoration(
// // // // // // // // // // // //                           shape: pw.BoxShape.circle,
// // // // // // // // // // // //                           image: pw.DecorationImage(
// // // // // // // // // // // //                             image: profileImage,
// // // // // // // // // // // //                             fit: pw.BoxFit.cover,
// // // // // // // // // // // //                           ),
// // // // // // // // // // // //                         ),
// // // // // // // // // // // //                       ),
// // // // // // // // // // // //                     ),
// // // // // // // // // // // //                     pw.SizedBox(height: 12),
// // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // //                       fullName,
// // // // // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // // // // //                         fontSize: 22,
// // // // // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // // //                       ),
// // // // // // // // // // // //                     ),
// // // // // // // // // // // //                     pw.Text(
// // // // // // // // // // // //                       jobTitle,
// // // // // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // // // // //                         fontSize: 16,
// // // // // // // // // // // //                         fontStyle: pw.FontStyle.italic,
// // // // // // // // // // // //                       ),
// // // // // // // // // // // //                     ),
// // // // // // // // // // // //                     pw.Divider(height: 32),
// // // // // // // // // // // //                     _pdfSectionTitle("Summary"),
// // // // // // // // // // // //                     pw.Text(summary),
// // // // // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // // // // //                     _pdfSectionTitle("Skills & Strengths"),
// // // // // // // // // // // //                     pw.Wrap(
// // // // // // // // // // // //                       spacing: 6,
// // // // // // // // // // // //                       runSpacing: 6,
// // // // // // // // // // // //                       children: [
// // // // // // // // // // // //                         for (var s in skills)
// // // // // // // // // // // //                           pw.Container(
// // // // // // // // // // // //                             padding: const pw.EdgeInsets.symmetric(
// // // // // // // // // // // //                               horizontal: 8,
// // // // // // // // // // // //                               vertical: 4,
// // // // // // // // // // // //                             ),
// // // // // // // // // // // //                             decoration: pw.BoxDecoration(
// // // // // // // // // // // //                               color: PdfColors.grey300,
// // // // // // // // // // // //                               borderRadius: pw.BorderRadius.circular(12),
// // // // // // // // // // // //                             ),
// // // // // // // // // // // //                             child: pw.Text(
// // // // // // // // // // // //                               s,
// // // // // // // // // // // //                               style: const pw.TextStyle(fontSize: 10),
// // // // // // // // // // // //                             ),
// // // // // // // // // // // //                           ),
// // // // // // // // // // // //                       ],
// // // // // // // // // // // //                     ),
// // // // // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // // // // //                     _pdfSectionTitle("Capabilities"),
// // // // // // // // // // // //                     pw.Wrap(
// // // // // // // // // // // //                       spacing: 12,
// // // // // // // // // // // //                       runSpacing: 12,
// // // // // // // // // // // //                       children: [
// // // // // // // // // // // //                         for (var c in capabilities)
// // // // // // // // // // // //                           pw.Container(
// // // // // // // // // // // //                             width: 90,
// // // // // // // // // // // //                             height: 90,
// // // // // // // // // // // //                             alignment: pw.Alignment.center,
// // // // // // // // // // // //                             decoration: pw.BoxDecoration(
// // // // // // // // // // // //                               color: PdfColors.teal,
// // // // // // // // // // // //                               borderRadius: pw.BorderRadius.circular(8),
// // // // // // // // // // // //                             ),
// // // // // // // // // // // //                             child: pw.Text(
// // // // // // // // // // // //                               c,
// // // // // // // // // // // //                               textAlign: pw.TextAlign.center,
// // // // // // // // // // // //                               style: pw.TextStyle(
// // // // // // // // // // // //                                 color: PdfColors.white,
// // // // // // // // // // // //                                 fontSize: 10,
// // // // // // // // // // // //                               ),
// // // // // // // // // // // //                             ),
// // // // // // // // // // // //                           ),
// // // // // // // // // // // //                       ],
// // // // // // // // // // // //                     ),
// // // // // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // // // // //                     _pdfSectionTitle("Experience"),
// // // // // // // // // // // //                     for (var e in experience) pw.Text("• $e"),
// // // // // // // // // // // //                   ],
// // // // // // // // // // // //                 ),
// // // // // // // // // // // //               ),

// // // // // // // // // // // //               pw.SizedBox(width: 16),

// // // // // // // // // // // //               // Right Section
// // // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // // //                 flex: 1,
// // // // // // // // // // // //                 child: pw.Container(
// // // // // // // // // // // //                   color: PdfColors.grey200,
// // // // // // // // // // // //                   padding: const pw.EdgeInsets.all(16),
// // // // // // // // // // // //                   child: pw.Column(
// // // // // // // // // // // //                     crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // // //                     children: [
// // // // // // // // // // // //                       _pdfSectionTitle("Contact"),
// // // // // // // // // // // //                       pw.Text("📧 mary@example.com"),
// // // // // // // // // // // //                       pw.Text("📱 +92 300 1234567"),
// // // // // // // // // // // //                       pw.Text("🌐 www.maryportfolio.com"),
// // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // //                       _pdfSectionTitle("Education"),
// // // // // // // // // // // //                       for (var edu in education) pw.Text("• $edu"),
// // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // //                       _pdfSectionTitle("Certifications"),
// // // // // // // // // // // //                       for (var c in certifications) pw.Text("• $c"),
// // // // // // // // // // // //                       pw.SizedBox(height: 16),
// // // // // // // // // // // //                       _pdfSectionTitle("Languages"),
// // // // // // // // // // // //                       for (var l in languages) pw.Text("• $l"),
// // // // // // // // // // // //                     ],
// // // // // // // // // // // //                   ),
// // // // // // // // // // // //                 ),
// // // // // // // // // // // //               ),
// // // // // // // // // // // //             ],
// // // // // // // // // // // //           ),
// // // // // // // // // // // //         ],
// // // // // // // // // // // //       ),
// // // // // // // // // // // //     );

// // // // // // // // // // // //     return pdf;
// // // // // // // // // // // //   }

// // // // // // // // // // // //   // ---------------- Helpers ----------------
// // // // // // // // // // // //   static Widget _sectionTitle(String title) {
// // // // // // // // // // // //     return Padding(
// // // // // // // // // // // //       padding: const EdgeInsets.symmetric(vertical: 6),
// // // // // // // // // // // //       child: Text(
// // // // // // // // // // // //         title,
// // // // // // // // // // // //         style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// // // // // // // // // // // //       ),
// // // // // // // // // // // //     );
// // // // // // // // // // // //   }

// // // // // // // // // // // //   static pw.Widget _pdfSectionTitle(String title) {
// // // // // // // // // // // //     return pw.Padding(
// // // // // // // // // // // //       padding: const pw.EdgeInsets.symmetric(vertical: 6),
// // // // // // // // // // // //       child: pw.Text(
// // // // // // // // // // // //         title,
// // // // // // // // // // // //         style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
// // // // // // // // // // // //       ),
// // // // // // // // // // // //     );
// // // // // // // // // // // //   }
// // // // // // // // // // // // }

// // // // // // // // // // // // // ---------------- Hexagon Widget (Flutter UI only) ----------------
// // // // // // // // // // // // class _HexagonLabel extends StatelessWidget {
// // // // // // // // // // // //   final String text;
// // // // // // // // // // // //   const _HexagonLabel(this.text);

// // // // // // // // // // // //   @override
// // // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // // //     return ClipPath(
// // // // // // // // // // // //       clipper: _HexagonClipper(),
// // // // // // // // // // // //       child: Container(
// // // // // // // // // // // //         width: 90,
// // // // // // // // // // // //         height: 90,
// // // // // // // // // // // //         color: Colors.teal,
// // // // // // // // // // // //         alignment: Alignment.center,
// // // // // // // // // // // //         child: Text(
// // // // // // // // // // // //           text,
// // // // // // // // // // // //           textAlign: TextAlign.center,
// // // // // // // // // // // //           style: const TextStyle(color: Colors.white, fontSize: 12),
// // // // // // // // // // // //         ),
// // // // // // // // // // // //       ),
// // // // // // // // // // // //     );
// // // // // // // // // // // //   }
// // // // // // // // // // // // }

// // // // // // // // // // // // class _HexagonClipper extends CustomClipper<Path> {
// // // // // // // // // // // //   @override
// // // // // // // // // // // //   Path getClip(Size size) {
// // // // // // // // // // // //     double w = size.width;
// // // // // // // // // // // //     double h = size.height;
// // // // // // // // // // // //     return Path()
// // // // // // // // // // // //       ..moveTo(w * 0.25, 0)
// // // // // // // // // // // //       ..lineTo(w * 0.75, 0)
// // // // // // // // // // // //       ..lineTo(w, h * 0.5)
// // // // // // // // // // // //       ..lineTo(w * 0.75, h)
// // // // // // // // // // // //       ..lineTo(w * 0.25, h)
// // // // // // // // // // // //       ..lineTo(0, h * 0.5)
// // // // // // // // // // // //       ..close();
// // // // // // // // // // // //   }

// // // // // // // // // // // //   @override
// // // // // // // // // // // //   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// // // // // // // // // // // // }

// // // // // // // // // // // import 'dart:typed_data';
// // // // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // // // import 'package:flutter/services.dart' show rootBundle;
// // // // // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // // // // void main() {
// // // // // // // // // // //   runApp(
// // // // // // // // // // //     const MaterialApp(debugShowCheckedModeBanner: false, home: ResumeScreen()),
// // // // // // // // // // //   );
// // // // // // // // // // // }

// // // // // // // // // // // class ResumeScreen extends StatelessWidget {
// // // // // // // // // // //   const ResumeScreen({super.key});

// // // // // // // // // // //   @override
// // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // //     return Scaffold(
// // // // // // // // // // //       appBar: AppBar(
// // // // // // // // // // //         title: const Text("Resume"),
// // // // // // // // // // //         actions: [
// // // // // // // // // // //           IconButton(
// // // // // // // // // // //             icon: const Icon(Icons.print),
// // // // // // // // // // //             onPressed: () async {
// // // // // // // // // // //               final pdf = await _generatePdf();
// // // // // // // // // // //               await Printing.layoutPdf(onLayout: (format) async => pdf);
// // // // // // // // // // //             },
// // // // // // // // // // //           ),
// // // // // // // // // // //         ],
// // // // // // // // // // //       ),
// // // // // // // // // // //       body: Padding(
// // // // // // // // // // //         padding: const EdgeInsets.all(20),
// // // // // // // // // // //         child: Row(
// // // // // // // // // // //           crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // //           children: [
// // // // // // // // // // //             /// LEFT SIDE
// // // // // // // // // // //             Expanded(
// // // // // // // // // // //               flex: 2,
// // // // // // // // // // //               child: Column(
// // // // // // // // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // //                 children: [
// // // // // // // // // // //                   // Name + Title
// // // // // // // // // // //                   Row(
// // // // // // // // // // //                     children: [
// // // // // // // // // // //                       Container(
// // // // // // // // // // //                         width: 70,
// // // // // // // // // // //                         height: 70,
// // // // // // // // // // //                         decoration: const BoxDecoration(
// // // // // // // // // // //                           color: Colors.teal,
// // // // // // // // // // //                           shape: BoxShape.circle,
// // // // // // // // // // //                         ),
// // // // // // // // // // //                       ),
// // // // // // // // // // //                       const SizedBox(width: 12),
// // // // // // // // // // //                       Column(
// // // // // // // // // // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // //                         children: const [
// // // // // // // // // // //                           Text(
// // // // // // // // // // //                             "JOSHUA LUO",
// // // // // // // // // // //                             style: TextStyle(
// // // // // // // // // // //                               fontSize: 20,
// // // // // // // // // // //                               fontWeight: FontWeight.bold,
// // // // // // // // // // //                             ),
// // // // // // // // // // //                           ),
// // // // // // // // // // //                           Text(
// // // // // // // // // // //                             "Graphic Designer",
// // // // // // // // // // //                             style: TextStyle(color: Colors.teal),
// // // // // // // // // // //                           ),
// // // // // // // // // // //                         ],
// // // // // // // // // // //                       ),
// // // // // // // // // // //                     ],
// // // // // // // // // // //                   ),
// // // // // // // // // // //                   const SizedBox(height: 20),

// // // // // // // // // // //                   /// About Me
// // // // // // // // // // //                   sectionTitle("ABOUT ME"),
// // // // // // // // // // //                   const Text(
// // // // // // // // // // //                     "Founder of JLO studio, Graphic design, Web design, UI/UX Design and committed to Motion Graphic.\n\n"
// // // // // // // // // // //                     "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
// // // // // // // // // // //                   ),
// // // // // // // // // // //                   const SizedBox(height: 20),

// // // // // // // // // // //                   /// Experience
// // // // // // // // // // //                   sectionTitle("EXPERIENCE"),
// // // // // // // // // // //                   timelineItem(
// // // // // // // // // // //                     "UI/UX Designer",
// // // // // // // // // // //                     "2000 - Present",
// // // // // // // // // // //                     "Nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea consequat.",
// // // // // // // // // // //                   ),
// // // // // // // // // // //                   timelineItem(
// // // // // // // // // // //                     "Web Designer",
// // // // // // // // // // //                     "2000 - Present",
// // // // // // // // // // //                     "Nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea consequat.",
// // // // // // // // // // //                   ),
// // // // // // // // // // //                   const SizedBox(height: 20),

// // // // // // // // // // //                   /// Interests
// // // // // // // // // // //                   sectionTitle("INTEREST"),
// // // // // // // // // // //                   const Text(
// // // // // // // // // // //                     "Animate   VideoGames   Movie   Drawing   Reading",
// // // // // // // // // // //                   ),
// // // // // // // // // // //                 ],
// // // // // // // // // // //               ),
// // // // // // // // // // //             ),

// // // // // // // // // // //             const SizedBox(width: 30),

// // // // // // // // // // //             /// RIGHT SIDE
// // // // // // // // // // //             Expanded(
// // // // // // // // // // //               flex: 1,
// // // // // // // // // // //               child: Column(
// // // // // // // // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // //                 children: [
// // // // // // // // // // //                   sectionTitle("CONTACT ME"),
// // // // // // // // // // //                   contactItem("Mobile:", "+886-912-345-678"),
// // // // // // // // // // //                   contactItem("e-mail:", "sunnyj7001@gmail.com"),
// // // // // // // // // // //                   contactItem("Facebook:", "Joshua Luo"),
// // // // // // // // // // //                   const SizedBox(height: 20),

// // // // // // // // // // //                   sectionTitle("SKILLS"),
// // // // // // // // // // //                   skillBar("PhotoShop", 0.9),
// // // // // // // // // // //                   skillBar("Illustrator", 0.6),
// // // // // // // // // // //                   skillBar("HTML & CSS", 0.7),
// // // // // // // // // // //                   skillBar("Sketch", 0.95),
// // // // // // // // // // //                   const SizedBox(height: 20),

// // // // // // // // // // //                   sectionTitle("CAPABILITIES"),
// // // // // // // // // // //                   Wrap(
// // // // // // // // // // //                     spacing: 10,
// // // // // // // // // // //                     runSpacing: 10,
// // // // // // // // // // //                     children: const [
// // // // // // // // // // //                       HexagonWidget(label: "WEB Design"),
// // // // // // // // // // //                       HexagonWidget(label: "WEB Developer"),
// // // // // // // // // // //                       HexagonWidget(label: "Graphic Design"),
// // // // // // // // // // //                       HexagonWidget(label: "UI/UX"),
// // // // // // // // // // //                     ],
// // // // // // // // // // //                   ),
// // // // // // // // // // //                 ],
// // // // // // // // // // //               ),
// // // // // // // // // // //             ),
// // // // // // // // // // //           ],
// // // // // // // // // // //         ),
// // // // // // // // // // //       ),
// // // // // // // // // // //     );
// // // // // // // // // // //   }
// // // // // // // // // // // }

// // // // // // // // // // // /// ------------------ UI HELPERS ------------------

// // // // // // // // // // // Widget sectionTitle(String text) {
// // // // // // // // // // //   return Padding(
// // // // // // // // // // //     padding: const EdgeInsets.symmetric(vertical: 8),
// // // // // // // // // // //     child: Text(
// // // // // // // // // // //       text,
// // // // // // // // // // //       style: const TextStyle(
// // // // // // // // // // //         fontSize: 16,
// // // // // // // // // // //         fontWeight: FontWeight.bold,
// // // // // // // // // // //         color: Colors.teal,
// // // // // // // // // // //       ),
// // // // // // // // // // //     ),
// // // // // // // // // // //   );
// // // // // // // // // // // }

// // // // // // // // // // // Widget contactItem(String title, String value) {
// // // // // // // // // // //   return Padding(
// // // // // // // // // // //     padding: const EdgeInsets.only(bottom: 6),
// // // // // // // // // // //     child: RichText(
// // // // // // // // // // //       text: TextSpan(
// // // // // // // // // // //         text: "$title ",
// // // // // // // // // // //         style: const TextStyle(
// // // // // // // // // // //           color: Colors.black,
// // // // // // // // // // //           fontWeight: FontWeight.bold,
// // // // // // // // // // //         ),
// // // // // // // // // // //         children: [
// // // // // // // // // // //           TextSpan(
// // // // // // // // // // //             text: value,
// // // // // // // // // // //             style: const TextStyle(
// // // // // // // // // // //               color: Colors.black,
// // // // // // // // // // //               fontWeight: FontWeight.normal,
// // // // // // // // // // //             ),
// // // // // // // // // // //           ),
// // // // // // // // // // //         ],
// // // // // // // // // // //       ),
// // // // // // // // // // //     ),
// // // // // // // // // // //   );
// // // // // // // // // // // }

// // // // // // // // // // // Widget skillBar(String skill, double level) {
// // // // // // // // // // //   return Padding(
// // // // // // // // // // //     padding: const EdgeInsets.symmetric(vertical: 6),
// // // // // // // // // // //     child: Column(
// // // // // // // // // // //       crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // //       children: [
// // // // // // // // // // //         Text(skill, style: const TextStyle(color: Colors.teal)),
// // // // // // // // // // //         const SizedBox(height: 4),
// // // // // // // // // // //         LinearProgressIndicator(
// // // // // // // // // // //           value: level,
// // // // // // // // // // //           backgroundColor: Colors.grey[300],
// // // // // // // // // // //           color: Colors.teal,
// // // // // // // // // // //           minHeight: 6,
// // // // // // // // // // //         ),
// // // // // // // // // // //       ],
// // // // // // // // // // //     ),
// // // // // // // // // // //   );
// // // // // // // // // // // }

// // // // // // // // // // // Widget timelineItem(String title, String years, String desc) {
// // // // // // // // // // //   return Padding(
// // // // // // // // // // //     padding: const EdgeInsets.symmetric(vertical: 10),
// // // // // // // // // // //     child: Column(
// // // // // // // // // // //       crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // // //       children: [
// // // // // // // // // // //         Text(
// // // // // // // // // // //           title,
// // // // // // // // // // //           style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
// // // // // // // // // // //         ),
// // // // // // // // // // //         Text(years, style: const TextStyle(color: Colors.teal)),
// // // // // // // // // // //         Text(desc),
// // // // // // // // // // //       ],
// // // // // // // // // // //     ),
// // // // // // // // // // //   );
// // // // // // // // // // // }

// // // // // // // // // // // /// ------------------ HEXAGON WIDGET ------------------

// // // // // // // // // // // class HexagonWidget extends StatelessWidget {
// // // // // // // // // // //   final String label;
// // // // // // // // // // //   const HexagonWidget({super.key, required this.label});

// // // // // // // // // // //   @override
// // // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // // //     return ClipPath(
// // // // // // // // // // //       clipper: HexagonClipper(),
// // // // // // // // // // //       child: Container(
// // // // // // // // // // //         color: Colors.teal,
// // // // // // // // // // //         width: 90,
// // // // // // // // // // //         height: 80,
// // // // // // // // // // //         child: Center(
// // // // // // // // // // //           child: Text(
// // // // // // // // // // //             label,
// // // // // // // // // // //             textAlign: TextAlign.center,
// // // // // // // // // // //             style: const TextStyle(color: Colors.white, fontSize: 12),
// // // // // // // // // // //           ),
// // // // // // // // // // //         ),
// // // // // // // // // // //       ),
// // // // // // // // // // //     );
// // // // // // // // // // //   }
// // // // // // // // // // // }

// // // // // // // // // // // class HexagonClipper extends CustomClipper<Path> {
// // // // // // // // // // //   @override
// // // // // // // // // // //   Path getClip(Size size) {
// // // // // // // // // // //     final w = size.width;
// // // // // // // // // // //     final h = size.height;
// // // // // // // // // // //     return Path()
// // // // // // // // // // //       ..moveTo(w * 0.25, 0)
// // // // // // // // // // //       ..lineTo(w * 0.75, 0)
// // // // // // // // // // //       ..lineTo(w, h * 0.5)
// // // // // // // // // // //       ..lineTo(w * 0.75, h)
// // // // // // // // // // //       ..lineTo(w * 0.25, h)
// // // // // // // // // // //       ..lineTo(0, h * 0.5)
// // // // // // // // // // //       ..close();
// // // // // // // // // // //   }

// // // // // // // // // // //   @override
// // // // // // // // // // //   bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
// // // // // // // // // // // }

// // // // // // // // // // // /// ------------------ PDF GENERATOR ------------------

// // // // // // // // // // // Future<Uint8List> _generatePdf() async {
// // // // // // // // // // //   final pdf = pw.Document();

// // // // // // // // // // //   pdf.addPage(
// // // // // // // // // // //     pw.Page(
// // // // // // // // // // //       pageFormat: PdfPageFormat.a4,
// // // // // // // // // // //       build: (pw.Context context) {
// // // // // // // // // // //         return pw.Padding(
// // // // // // // // // // //           padding: const pw.EdgeInsets.all(20),
// // // // // // // // // // //           child: pw.Row(
// // // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // //             children: [
// // // // // // // // // // //               /// LEFT SIDE PDF
// // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // //                 flex: 2,
// // // // // // // // // // //                 child: pw.Column(
// // // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // //                   children: [
// // // // // // // // // // //                     pw.Row(
// // // // // // // // // // //                       children: [
// // // // // // // // // // //                         pw.Container(
// // // // // // // // // // //                           width: 70,
// // // // // // // // // // //                           height: 70,
// // // // // // // // // // //                           decoration: const pw.BoxDecoration(
// // // // // // // // // // //                             color: PdfColors.teal,
// // // // // // // // // // //                             shape: pw.BoxShape.circle,
// // // // // // // // // // //                           ),
// // // // // // // // // // //                         ),
// // // // // // // // // // //                         pw.SizedBox(width: 12),
// // // // // // // // // // //                         pw.Column(
// // // // // // // // // // //                           crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // //                           children: [
// // // // // // // // // // //                             pw.Text(
// // // // // // // // // // //                               "JOSHUA LUO",
// // // // // // // // // // //                               style: pw.TextStyle(
// // // // // // // // // // //                                 fontSize: 20,
// // // // // // // // // // //                                 fontWeight: pw.FontWeight.bold,
// // // // // // // // // // //                               ),
// // // // // // // // // // //                             ),
// // // // // // // // // // //                             pw.Text(
// // // // // // // // // // //                               "Graphic Designer",
// // // // // // // // // // //                               style: const pw.TextStyle(color: PdfColors.teal),
// // // // // // // // // // //                             ),
// // // // // // // // // // //                           ],
// // // // // // // // // // //                         ),
// // // // // // // // // // //                       ],
// // // // // // // // // // //                     ),
// // // // // // // // // // //                     pw.SizedBox(height: 20),
// // // // // // // // // // //                     pdfSectionTitle("ABOUT ME"),
// // // // // // // // // // //                     pw.Text(
// // // // // // // // // // //                       "Founder of JLO studio, Graphic design, Web design, UI/UX Design and committed to Motion Graphic.\n\n"
// // // // // // // // // // //                       "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
// // // // // // // // // // //                     ),
// // // // // // // // // // //                     pw.SizedBox(height: 20),

// // // // // // // // // // //                     pdfSectionTitle("EXPERIENCE"),
// // // // // // // // // // //                     pdfTimelineItem(
// // // // // // // // // // //                       "UI/UX Designer",
// // // // // // // // // // //                       "2000 - Present",
// // // // // // // // // // //                       "Nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea consequat.",
// // // // // // // // // // //                     ),
// // // // // // // // // // //                     pdfTimelineItem(
// // // // // // // // // // //                       "Web Designer",
// // // // // // // // // // //                       "2000 - Present",
// // // // // // // // // // //                       "Nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea consequat.",
// // // // // // // // // // //                     ),
// // // // // // // // // // //                     pw.SizedBox(height: 20),

// // // // // // // // // // //                     pdfSectionTitle("INTEREST"),
// // // // // // // // // // //                     pw.Text("Animate   VideoGames   Movie   Drawing   Reading"),
// // // // // // // // // // //                   ],
// // // // // // // // // // //                 ),
// // // // // // // // // // //               ),

// // // // // // // // // // //               pw.SizedBox(width: 30),

// // // // // // // // // // //               /// RIGHT SIDE PDF
// // // // // // // // // // //               pw.Expanded(
// // // // // // // // // // //                 flex: 1,
// // // // // // // // // // //                 child: pw.Column(
// // // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // //                   children: [
// // // // // // // // // // //                     pdfSectionTitle("CONTACT ME"),
// // // // // // // // // // //                     pdfContactItem("Mobile:", "+886-912-345-678"),
// // // // // // // // // // //                     pdfContactItem("e-mail:", "sunnyj7001@gmail.com"),
// // // // // // // // // // //                     pdfContactItem("Facebook:", "Joshua Luo"),
// // // // // // // // // // //                     pw.SizedBox(height: 20),

// // // // // // // // // // //                     pdfSectionTitle("SKILLS"),
// // // // // // // // // // //                     pdfSkillBar("PhotoShop", 0.9),
// // // // // // // // // // //                     pdfSkillBar("Illustrator", 0.6),
// // // // // // // // // // //                     pdfSkillBar("HTML & CSS", 0.7),
// // // // // // // // // // //                     pdfSkillBar("Sketch", 0.95),
// // // // // // // // // // //                     pw.SizedBox(height: 20),

// // // // // // // // // // //                     pdfSectionTitle("CAPABILITIES"),
// // // // // // // // // // //                     pw.Wrap(
// // // // // // // // // // //                       spacing: 10,
// // // // // // // // // // //                       runSpacing: 10,
// // // // // // // // // // //                       children: [
// // // // // // // // // // //                         pdfHexagon("WEB Design"),
// // // // // // // // // // //                         pdfHexagon("WEB Developer"),
// // // // // // // // // // //                         pdfHexagon("Graphic Design"),
// // // // // // // // // // //                         pdfHexagon("UI/UX"),
// // // // // // // // // // //                       ],
// // // // // // // // // // //                     ),
// // // // // // // // // // //                   ],
// // // // // // // // // // //                 ),
// // // // // // // // // // //               ),
// // // // // // // // // // //             ],
// // // // // // // // // // //           ),
// // // // // // // // // // //         );
// // // // // // // // // // //       },
// // // // // // // // // // //     ),
// // // // // // // // // // //   );

// // // // // // // // // // //   return pdf.save();
// // // // // // // // // // // }

// // // // // // // // // // // /// PDF Helpers
// // // // // // // // // // // pw.Widget pdfSectionTitle(String text) => pw.Padding(
// // // // // // // // // // //   padding: const pw.EdgeInsets.symmetric(vertical: 8),
// // // // // // // // // // //   child: pw.Text(
// // // // // // // // // // //     text,
// // // // // // // // // // //     style: pw.TextStyle(
// // // // // // // // // // //       fontSize: 16,
// // // // // // // // // // //       fontWeight: pw.FontWeight.bold,
// // // // // // // // // // //       color: PdfColors.teal,
// // // // // // // // // // //     ),
// // // // // // // // // // //   ),
// // // // // // // // // // // );

// // // // // // // // // // // pw.Widget pdfContactItem(String title, String value) => pw.Padding(
// // // // // // // // // // //   padding: const pw.EdgeInsets.only(bottom: 6),
// // // // // // // // // // //   child: pw.RichText(
// // // // // // // // // // //     text: pw.TextSpan(
// // // // // // // // // // //       text: "$title ",
// // // // // // // // // // //       style: pw.TextStyle(
// // // // // // // // // // //         color: PdfColors.black,
// // // // // // // // // // //         fontWeight: pw.FontWeight.bold,
// // // // // // // // // // //       ),
// // // // // // // // // // //       children: [
// // // // // // // // // // //         pw.TextSpan(
// // // // // // // // // // //           text: value,
// // // // // // // // // // //           style: const pw.TextStyle(
// // // // // // // // // // //             color: PdfColors.black,
// // // // // // // // // // //             fontWeight: pw.FontWeight.normal,
// // // // // // // // // // //           ),
// // // // // // // // // // //         ),
// // // // // // // // // // //       ],
// // // // // // // // // // //     ),
// // // // // // // // // // //   ),
// // // // // // // // // // // );

// // // // // // // // // // // pw.Widget pdfSkillBar(String skill, double level) => pw.Padding(
// // // // // // // // // // //   padding: const pw.EdgeInsets.symmetric(vertical: 6),
// // // // // // // // // // //   child: pw.Column(
// // // // // // // // // // //     crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // //     children: [
// // // // // // // // // // //       pw.Text(skill, style: const pw.TextStyle(color: PdfColors.teal)),
// // // // // // // // // // //       pw.SizedBox(height: 4),
// // // // // // // // // // //       pw.Container(
// // // // // // // // // // //         height: 6,
// // // // // // // // // // //         width: double.infinity,
// // // // // // // // // // //         decoration: pw.BoxDecoration(color: PdfColors.grey300),
// // // // // // // // // // //         child: pw.Container(width: 200 * level, color: PdfColors.teal),
// // // // // // // // // // //       ),
// // // // // // // // // // //     ],
// // // // // // // // // // //   ),
// // // // // // // // // // // );

// // // // // // // // // // // pw.Widget pdfTimelineItem(String title, String years, String desc) =>
// // // // // // // // // // //     pw.Padding(
// // // // // // // // // // //       padding: const pw.EdgeInsets.symmetric(vertical: 10),
// // // // // // // // // // //       child: pw.Column(
// // // // // // // // // // //         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // // //         children: [
// // // // // // // // // // //           pw.Text(
// // // // // // // // // // //             title,
// // // // // // // // // // //             style: pw.TextStyle(fontSize: 15, fontWeight: pw.FontWeight.bold),
// // // // // // // // // // //           ),
// // // // // // // // // // //           pw.Text(years, style: const pw.TextStyle(color: PdfColors.teal)),
// // // // // // // // // // //           pw.Text(desc),
// // // // // // // // // // //         ],
// // // // // // // // // // //       ),
// // // // // // // // // // //     );

// // // // // // // // // // // /// Hexagon for PDF
// // // // // // // // // // // pw.Widget pdfHexagon(String text) {
// // // // // // // // // // //   final size = 80.0;
// // // // // // // // // // //   final path = pw.Path()
// // // // // // // // // // //     ..moveTo(size * 0.25, 0)
// // // // // // // // // // //     ..lineTo(size * 0.75, 0)
// // // // // // // // // // //     ..lineTo(size, size * 0.5)
// // // // // // // // // // //     ..lineTo(size * 0.75, size)
// // // // // // // // // // //     ..lineTo(size * 0.25, size)
// // // // // // // // // // //     ..lineTo(0, size * 0.5)
// // // // // // // // // // //     ..close();

// // // // // // // // // // //   return pw.Container(
// // // // // // // // // // //     width: size,
// // // // // // // // // // //     height: size,
// // // // // // // // // // //     child: pw.Stack(
// // // // // // // // // // //       alignment: pw.Alignment.center,
// // // // // // // // // // //       children: [
// // // // // // // // // // //         pw.ClipPath(
// // // // // // // // // // //           clipper: pw.ClipperPath(path),
// // // // // // // // // // //           child: pw.Container(color: PdfColors.teal),
// // // // // // // // // // //         ),
// // // // // // // // // // //         pw.Text(
// // // // // // // // // // //           text,
// // // // // // // // // // //           textAlign: pw.TextAlign.center,
// // // // // // // // // // //           style: const pw.TextStyle(color: PdfColors.white, fontSize: 10),
// // // // // // // // // // //         ),
// // // // // // // // // // //       ],
// // // // // // // // // // //     ),
// // // // // // // // // // //   );
// // // // // // // // // // // }

// // // // // // // // // // import 'dart:typed_data';
// // // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // // import 'package:flutter/services.dart' show rootBundle;
// // // // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // // // class ResumeScreen extends StatelessWidget {
// // // // // // // // // //   ResumeScreen({super.key});

// // // // // // // // // //   // ---------------- Profile Data ----------------
// // // // // // // // // //   final String fullName = "Joshua Luo";
// // // // // // // // // //   final String jobTitle = "Graphic Designer";
// // // // // // // // // //   final String aboutMe =
// // // // // // // // // //       "Founder of JLO studio, Graphic design, Web design, UI/UX Design and committed to Motion Graphic.\n\n"
// // // // // // // // // //       "Lorem Ipsum is simply dummy text of the printing and typesetting industry.";

// // // // // // // // // //   final List<Map<String, String>> experiences = [
// // // // // // // // // //     {
// // // // // // // // // //       "role": "UI/UX Designer",
// // // // // // // // // //       "duration": "2000 - Present",
// // // // // // // // // //       "desc":
// // // // // // // // // //           "Nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea consequat.",
// // // // // // // // // //     },
// // // // // // // // // //     {
// // // // // // // // // //       "role": "Web Designer",
// // // // // // // // // //       "duration": "2000 - Present",
// // // // // // // // // //       "desc":
// // // // // // // // // //           "Nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea consequat.",
// // // // // // // // // //     },
// // // // // // // // // //   ];

// // // // // // // // // //   final Map<String, double> skills = {
// // // // // // // // // //     "Photoshop": 0.8,
// // // // // // // // // //     "Illustrator": 0.6,
// // // // // // // // // //     "HTML & CSS": 0.7,
// // // // // // // // // //     "Sketch": 0.9,
// // // // // // // // // //   };

// // // // // // // // // //   final List<String> capabilities = [
// // // // // // // // // //     "WEB Design",
// // // // // // // // // //     "WEB Developer",
// // // // // // // // // //     "Graphic Design",
// // // // // // // // // //     "UI/UX",
// // // // // // // // // //   ];

// // // // // // // // // //   final List<String> interests = [
// // // // // // // // // //     "Animate",
// // // // // // // // // //     "VideoGames",
// // // // // // // // // //     "Movie",
// // // // // // // // // //     "Drawing",
// // // // // // // // // //     "Reading",
// // // // // // // // // //   ];

// // // // // // // // // //   // ---------------- Flutter UI ----------------
// // // // // // // // // //   @override
// // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // //     return Scaffold(
// // // // // // // // // //       appBar: AppBar(
// // // // // // // // // //         title: const Text("Resume"),
// // // // // // // // // //         actions: [
// // // // // // // // // //           IconButton(
// // // // // // // // // //             icon: const Icon(Icons.print),
// // // // // // // // // //             onPressed: () async {
// // // // // // // // // //               await Printing.layoutPdf(
// // // // // // // // // //                 onLayout: (PdfPageFormat format) async {
// // // // // // // // // //                   final pdf = await _generatePdf(format);
// // // // // // // // // //                   return pdf.save();
// // // // // // // // // //                 },
// // // // // // // // // //               );
// // // // // // // // // //             },
// // // // // // // // // //           ),
// // // // // // // // // //         ],
// // // // // // // // // //       ),
// // // // // // // // // //       body: Padding(
// // // // // // // // // //         padding: const EdgeInsets.all(16),
// // // // // // // // // //         child: Row(
// // // // // // // // // //           crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // //           children: [
// // // // // // // // // //             // Left Section
// // // // // // // // // //             Expanded(
// // // // // // // // // //               flex: 2,
// // // // // // // // // //               child: ListView(
// // // // // // // // // //                 children: [
// // // // // // // // // //                   Row(
// // // // // // // // // //                     children: [
// // // // // // // // // //                       const _HexagonWidget(size: 80),
// // // // // // // // // //                       const SizedBox(width: 12),
// // // // // // // // // //                       Column(
// // // // // // // // // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // //                         children: [
// // // // // // // // // //                           Text(
// // // // // // // // // //                             fullName,
// // // // // // // // // //                             style: const TextStyle(
// // // // // // // // // //                               fontSize: 22,
// // // // // // // // // //                               fontWeight: FontWeight.bold,
// // // // // // // // // //                             ),
// // // // // // // // // //                           ),
// // // // // // // // // //                           Text(
// // // // // // // // // //                             jobTitle,
// // // // // // // // // //                             style: const TextStyle(
// // // // // // // // // //                               fontSize: 16,
// // // // // // // // // //                               color: Colors.teal,
// // // // // // // // // //                             ),
// // // // // // // // // //                           ),
// // // // // // // // // //                         ],
// // // // // // // // // //                       ),
// // // // // // // // // //                     ],
// // // // // // // // // //                   ),
// // // // // // // // // //                   const SizedBox(height: 20),
// // // // // // // // // //                   _sectionTitle("ABOUT ME"),
// // // // // // // // // //                   Text(aboutMe),
// // // // // // // // // //                   const SizedBox(height: 20),
// // // // // // // // // //                   _sectionTitle("EXPERIENCE"),
// // // // // // // // // //                   for (var e in experiences)
// // // // // // // // // //                     Padding(
// // // // // // // // // //                       padding: const EdgeInsets.only(bottom: 12),
// // // // // // // // // //                       child: Column(
// // // // // // // // // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // // //                         children: [
// // // // // // // // // //                           Text(
// // // // // // // // // //                             e["role"] ?? "",
// // // // // // // // // //                             style: const TextStyle(fontWeight: FontWeight.bold),
// // // // // // // // // //                           ),
// // // // // // // // // //                           Text(
// // // // // // // // // //                             e["duration"] ?? "",
// // // // // // // // // //                             style: const TextStyle(color: Colors.grey),
// // // // // // // // // //                           ),
// // // // // // // // // //                           Text(e["desc"] ?? ""),
// // // // // // // // // //                         ],
// // // // // // // // // //                       ),
// // // // // // // // // //                     ),
// // // // // // // // // //                   const SizedBox(height: 20),
// // // // // // // // // //                   _sectionTitle("INTEREST"),
// // // // // // // // // //                   Wrap(
// // // // // // // // // //                     spacing: 8,
// // // // // // // // // //                     children: [for (var i in interests) Text(i)],
// // // // // // // // // //                   ),
// // // // // // // // // //                 ],
// // // // // // // // // //               ),
// // // // // // // // // //             ),

// // // // // // // // // //             const SizedBox(width: 20),

// // // // // // // // // //             // Right Section
// // // // // // // // // //             Expanded(
// // // // // // // // // //               flex: 1,
// // // // // // // // // //               child: ListView(
// // // // // // // // // //                 children: [
// // // // // // // // // //                   _sectionTitle("CONTACT ME"),
// // // // // // // // // //                   const Text("Mobile: +886-912-345-678"),
// // // // // // // // // //                   const Text("Email: sunnyj7001@gmail.com"),
// // // // // // // // // //                   const Text("Facebook: Joshua Luo"),
// // // // // // // // // //                   const SizedBox(height: 20),
// // // // // // // // // //                   _sectionTitle("SKILLS"),
// // // // // // // // // //                   for (var s in skills.entries) ...[
// // // // // // // // // //                     Text(s.key),
// // // // // // // // // //                     LinearProgressIndicator(
// // // // // // // // // //                       value: s.value,
// // // // // // // // // //                       color: Colors.teal,
// // // // // // // // // //                       backgroundColor: Colors.grey[300],
// // // // // // // // // //                     ),
// // // // // // // // // //                     const SizedBox(height: 8),
// // // // // // // // // //                   ],
// // // // // // // // // //                   const SizedBox(height: 20),
// // // // // // // // // //                   _sectionTitle("CAPABILITIES"),
// // // // // // // // // //                   Wrap(
// // // // // // // // // //                     spacing: 12,
// // // // // // // // // //                     runSpacing: 12,
// // // // // // // // // //                     children: [
// // // // // // // // // //                       for (var c in capabilities) _HexagonWidget(text: c),
// // // // // // // // // //                     ],
// // // // // // // // // //                   ),
// // // // // // // // // //                 ],
// // // // // // // // // //               ),
// // // // // // // // // //             ),
// // // // // // // // // //           ],
// // // // // // // // // //         ),
// // // // // // // // // //       ),
// // // // // // // // // //     );
// // // // // // // // // //   }

// // // // // // // // // //   // ---------------- PDF Generator ----------------
// // // // // // // // // //   Future<pw.Document> _generatePdf(PdfPageFormat format) async {
// // // // // // // // // //     final pdf = pw.Document();

// // // // // // // // // //     pdf.addPage(
// // // // // // // // // //       pw.MultiPage(
// // // // // // // // // //         margin: const pw.EdgeInsets.all(16),
// // // // // // // // // //         build: (context) => [
// // // // // // // // // //           pw.Row(
// // // // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // //             children: [
// // // // // // // // // //               // Left Section
// // // // // // // // // //               pw.Expanded(
// // // // // // // // // //                 flex: 2,
// // // // // // // // // //                 child: pw.Column(
// // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // //                   children: [
// // // // // // // // // //                     pw.Row(
// // // // // // // // // //                       children: [
// // // // // // // // // //                         pdfHexagon("", size: 80),
// // // // // // // // // //                         pw.SizedBox(width: 12),
// // // // // // // // // //                         pw.Column(
// // // // // // // // // //                           crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // //                           children: [
// // // // // // // // // //                             pw.Text(
// // // // // // // // // //                               fullName,
// // // // // // // // // //                               style: pw.TextStyle(
// // // // // // // // // //                                 fontSize: 22,
// // // // // // // // // //                                 fontWeight: pw.FontWeight.bold,
// // // // // // // // // //                               ),
// // // // // // // // // //                             ),
// // // // // // // // // //                             pw.Text(
// // // // // // // // // //                               jobTitle,
// // // // // // // // // //                               style: pw.TextStyle(
// // // // // // // // // //                                 fontSize: 16,
// // // // // // // // // //                                 color: PdfColors.teal,
// // // // // // // // // //                               ),
// // // // // // // // // //                             ),
// // // // // // // // // //                           ],
// // // // // // // // // //                         ),
// // // // // // // // // //                       ],
// // // // // // // // // //                     ),
// // // // // // // // // //                     pw.SizedBox(height: 20),
// // // // // // // // // //                     _pdfSectionTitle("ABOUT ME"),
// // // // // // // // // //                     pw.Text(aboutMe),
// // // // // // // // // //                     pw.SizedBox(height: 20),
// // // // // // // // // //                     _pdfSectionTitle("EXPERIENCE"),
// // // // // // // // // //                     for (var e in experiences)
// // // // // // // // // //                       pw.Padding(
// // // // // // // // // //                         padding: const pw.EdgeInsets.only(bottom: 12),
// // // // // // // // // //                         child: pw.Column(
// // // // // // // // // //                           crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // //                           children: [
// // // // // // // // // //                             pw.Text(
// // // // // // // // // //                               e["role"] ?? "",
// // // // // // // // // //                               style: pw.TextStyle(
// // // // // // // // // //                                 fontWeight: pw.FontWeight.bold,
// // // // // // // // // //                               ),
// // // // // // // // // //                             ),
// // // // // // // // // //                             pw.Text(
// // // // // // // // // //                               e["duration"] ?? "",
// // // // // // // // // //                               style: pw.TextStyle(color: PdfColors.grey),
// // // // // // // // // //                             ),
// // // // // // // // // //                             pw.Text(e["desc"] ?? ""),
// // // // // // // // // //                           ],
// // // // // // // // // //                         ),
// // // // // // // // // //                       ),
// // // // // // // // // //                     pw.SizedBox(height: 20),
// // // // // // // // // //                     _pdfSectionTitle("INTEREST"),
// // // // // // // // // //                     pw.Wrap(
// // // // // // // // // //                       spacing: 8,
// // // // // // // // // //                       children: [for (var i in interests) pw.Text(i)],
// // // // // // // // // //                     ),
// // // // // // // // // //                   ],
// // // // // // // // // //                 ),
// // // // // // // // // //               ),

// // // // // // // // // //               pw.SizedBox(width: 20),

// // // // // // // // // //               // Right Section
// // // // // // // // // //               pw.Expanded(
// // // // // // // // // //                 flex: 1,
// // // // // // // // // //                 child: pw.Column(
// // // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // // //                   children: [
// // // // // // // // // //                     _pdfSectionTitle("CONTACT ME"),
// // // // // // // // // //                     pw.Text("Mobile: +886-912-345-678"),
// // // // // // // // // //                     pw.Text("Email: sunnyj7001@gmail.com"),
// // // // // // // // // //                     pw.Text("Facebook: Joshua Luo"),
// // // // // // // // // //                     pw.SizedBox(height: 20),
// // // // // // // // // //                     _pdfSectionTitle("SKILLS"),
// // // // // // // // // //                     for (var s in skills.entries) ...[
// // // // // // // // // //                       pw.Text(s.key),
// // // // // // // // // //                       pw.Container(
// // // // // // // // // //                         height: 6,
// // // // // // // // // //                         width: double.infinity,
// // // // // // // // // //                         decoration: pw.BoxDecoration(
// // // // // // // // // //                           color: PdfColors.grey300,
// // // // // // // // // //                           borderRadius: pw.BorderRadius.circular(3),
// // // // // // // // // //                         ),
// // // // // // // // // //                         child: pw.Container(
// // // // // // // // // //                           width: 200 * s.value,
// // // // // // // // // //                           color: PdfColors.teal,
// // // // // // // // // //                         ),
// // // // // // // // // //                       ),
// // // // // // // // // //                       pw.SizedBox(height: 8),
// // // // // // // // // //                     ],
// // // // // // // // // //                     pw.SizedBox(height: 20),
// // // // // // // // // //                     _pdfSectionTitle("CAPABILITIES"),
// // // // // // // // // //                     pw.Wrap(
// // // // // // // // // //                       spacing: 12,
// // // // // // // // // //                       runSpacing: 12,
// // // // // // // // // //                       children: [for (var c in capabilities) pdfHexagon(c)],
// // // // // // // // // //                     ),
// // // // // // // // // //                   ],
// // // // // // // // // //                 ),
// // // // // // // // // //               ),
// // // // // // // // // //             ],
// // // // // // // // // //           ),
// // // // // // // // // //         ],
// // // // // // // // // //       ),
// // // // // // // // // //     );

// // // // // // // // // //     return pdf;
// // // // // // // // // //   }

// // // // // // // // // //   // ---------------- Helpers ----------------
// // // // // // // // // //   static Widget _sectionTitle(String title) {
// // // // // // // // // //     return Padding(
// // // // // // // // // //       padding: const EdgeInsets.symmetric(vertical: 6),
// // // // // // // // // //       child: Text(
// // // // // // // // // //         title,
// // // // // // // // // //         style: const TextStyle(
// // // // // // // // // //           fontSize: 16,
// // // // // // // // // //           fontWeight: FontWeight.bold,
// // // // // // // // // //           color: Colors.teal,
// // // // // // // // // //         ),
// // // // // // // // // //       ),
// // // // // // // // // //     );
// // // // // // // // // //   }

// // // // // // // // // //   static pw.Widget _pdfSectionTitle(String title) {
// // // // // // // // // //     return pw.Padding(
// // // // // // // // // //       padding: const pw.EdgeInsets.symmetric(vertical: 6),
// // // // // // // // // //       child: pw.Text(
// // // // // // // // // //         title,
// // // // // // // // // //         style: pw.TextStyle(
// // // // // // // // // //           fontSize: 16,
// // // // // // // // // //           fontWeight: pw.FontWeight.bold,
// // // // // // // // // //           color: PdfColors.teal,
// // // // // // // // // //         ),
// // // // // // // // // //       ),
// // // // // // // // // //     );
// // // // // // // // // //   }

// // // // // // // // // //   // ---------------- PDF Hexagon ----------------
// // // // // // // // // //   pw.Widget pdfHexagon(String text, {double size = 80}) {
// // // // // // // // // //     return pw.Container(
// // // // // // // // // //       width: size,
// // // // // // // // // //       height: size,
// // // // // // // // // //       child: pw.Stack(
// // // // // // // // // //         alignment: pw.Alignment.center,
// // // // // // // // // //         children: [
// // // // // // // // // //           pw.CustomPaint(
// // // // // // // // // //             size: PdfPoint(size, size),
// // // // // // // // // //             painter: (pw.Context context, pw.Canvas canvas, PdfPoint sz) {
// // // // // // // // // //               final path = pw.Path()
// // // // // // // // // //                 ..moveTo(sz.x * 0.25, 0)
// // // // // // // // // //                 ..lineTo(sz.x * 0.75, 0)
// // // // // // // // // //                 ..lineTo(sz.x, sz.y * 0.5)
// // // // // // // // // //                 ..lineTo(sz.x * 0.75, sz.y)
// // // // // // // // // //                 ..lineTo(sz.x * 0.25, sz.y)
// // // // // // // // // //                 ..lineTo(0, sz.y * 0.5)
// // // // // // // // // //                 ..close();

// // // // // // // // // //               canvas.drawPath(path, pw.Paint()..color = PdfColors.teal);
// // // // // // // // // //             },
// // // // // // // // // //           ),
// // // // // // // // // //           pw.Text(
// // // // // // // // // //             text,
// // // // // // // // // //             textAlign: pw.TextAlign.center,
// // // // // // // // // //             style: const pw.TextStyle(color: PdfColors.white, fontSize: 10),
// // // // // // // // // //           ),
// // // // // // // // // //         ],
// // // // // // // // // //       ),
// // // // // // // // // //     );
// // // // // // // // // //   }
// // // // // // // // // // }

// // // // // // // // // // // ---------------- Flutter Hexagon Widget ----------------
// // // // // // // // // // class _HexagonWidget extends StatelessWidget {
// // // // // // // // // //   final String text;
// // // // // // // // // //   final double size;
// // // // // // // // // //   const _HexagonWidget({this.text = "", this.size = 70, super.key});

// // // // // // // // // //   @override
// // // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // // //     return ClipPath(
// // // // // // // // // //       clipper: _HexagonClipper(),
// // // // // // // // // //       child: Container(
// // // // // // // // // //         width: size,
// // // // // // // // // //         height: size,
// // // // // // // // // //         color: Colors.teal,
// // // // // // // // // //         alignment: Alignment.center,
// // // // // // // // // //         child: Text(
// // // // // // // // // //           text,
// // // // // // // // // //           textAlign: TextAlign.center,
// // // // // // // // // //           style: const TextStyle(color: Colors.white, fontSize: 12),
// // // // // // // // // //         ),
// // // // // // // // // //       ),
// // // // // // // // // //     );
// // // // // // // // // //   }
// // // // // // // // // // }

// // // // // // // // // // class _HexagonClipper extends CustomClipper<Path> {
// // // // // // // // // //   @override
// // // // // // // // // //   Path getClip(Size size) {
// // // // // // // // // //     double w = size.width;
// // // // // // // // // //     double h = size.height;
// // // // // // // // // //     return Path()
// // // // // // // // // //       ..moveTo(w * 0.25, 0)
// // // // // // // // // //       ..lineTo(w * 0.75, 0)
// // // // // // // // // //       ..lineTo(w, h * 0.5)
// // // // // // // // // //       ..lineTo(w * 0.75, h)
// // // // // // // // // //       ..lineTo(w * 0.25, h)
// // // // // // // // // //       ..lineTo(0, h * 0.5)
// // // // // // // // // //       ..close();
// // // // // // // // // //   }

// // // // // // // // // //   @override
// // // // // // // // // //   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// // // // // // // // // // }

// // // // // // // // // import 'dart:typed_data';
// // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // import 'package:flutter/services.dart' show rootBundle;
// // // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // // class ResumeScreen extends StatelessWidget {
// // // // // // // // //   const ResumeScreen({super.key});

// // // // // // // // //   @override
// // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // //     return Scaffold(
// // // // // // // // //       appBar: AppBar(
// // // // // // // // //         title: const Text("My Resume"),
// // // // // // // // //         actions: [
// // // // // // // // //           IconButton(
// // // // // // // // //             icon: const Icon(Icons.print),
// // // // // // // // //             onPressed: () async {
// // // // // // // // //               final pdf = await _generatePdf();
// // // // // // // // //               await Printing.layoutPdf(onLayout: (format) async => pdf.save());
// // // // // // // // //             },
// // // // // // // // //           ),
// // // // // // // // //         ],
// // // // // // // // //       ),
// // // // // // // // //       body: Row(
// // // // // // // // //         children: [
// // // // // // // // //           // ---------- LEFT PANEL ----------
// // // // // // // // //           Expanded(
// // // // // // // // //             flex: 1,
// // // // // // // // //             child: Container(
// // // // // // // // //               color: Colors.teal.shade700,
// // // // // // // // //               padding: const EdgeInsets.all(16),
// // // // // // // // //               child: Column(
// // // // // // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // //                 children: const [
// // // // // // // // //                   CircleAvatar(
// // // // // // // // //                     radius: 50,
// // // // // // // // //                     backgroundImage: AssetImage("assets/profile.jpg"),
// // // // // // // // //                   ),
// // // // // // // // //                   SizedBox(height: 16),
// // // // // // // // //                   Text(
// // // // // // // // //                     "About Me",
// // // // // // // // //                     style: TextStyle(
// // // // // // // // //                       fontSize: 18,
// // // // // // // // //                       fontWeight: FontWeight.bold,
// // // // // // // // //                       color: Colors.white,
// // // // // // // // //                     ),
// // // // // // // // //                   ),
// // // // // // // // //                   SizedBox(height: 8),
// // // // // // // // //                   Text(
// // // // // // // // //                     "Passionate Flutter developer with a love for crafting beautiful apps.",
// // // // // // // // //                     style: TextStyle(color: Colors.white70),
// // // // // // // // //                   ),
// // // // // // // // //                   SizedBox(height: 16),
// // // // // // // // //                   Text(
// // // // // // // // //                     "Experience",
// // // // // // // // //                     style: TextStyle(
// // // // // // // // //                       fontSize: 18,
// // // // // // // // //                       fontWeight: FontWeight.bold,
// // // // // // // // //                       color: Colors.white,
// // // // // // // // //                     ),
// // // // // // // // //                   ),
// // // // // // // // //                   SizedBox(height: 8),
// // // // // // // // //                   Text(
// // // // // // // // //                     "2+ years in Flutter & Dart\nInternship at Tech Co.",
// // // // // // // // //                     style: TextStyle(color: Colors.white70),
// // // // // // // // //                   ),
// // // // // // // // //                 ],
// // // // // // // // //               ),
// // // // // // // // //             ),
// // // // // // // // //           ),

// // // // // // // // //           // ---------- RIGHT PANEL ----------
// // // // // // // // //           Expanded(
// // // // // // // // //             flex: 2,
// // // // // // // // //             child: Container(
// // // // // // // // //               color: Colors.white,
// // // // // // // // //               padding: const EdgeInsets.all(16),
// // // // // // // // //               child: Column(
// // // // // // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // //                 children: [
// // // // // // // // //                   const Text(
// // // // // // // // //                     "Contact",
// // // // // // // // //                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// // // // // // // // //                   ),
// // // // // // // // //                   const SizedBox(height: 8),
// // // // // // // // //                   const Text("📧 email@example.com\n📱 +92 300 1234567"),
// // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // //                   const Text(
// // // // // // // // //                     "Skills",
// // // // // // // // //                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// // // // // // // // //                   ),
// // // // // // // // //                   const SizedBox(height: 8),
// // // // // // // // //                   const Text("Flutter, Dart, Firebase, REST APIs"),
// // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // //                   const Text(
// // // // // // // // //                     "Capabilities",
// // // // // // // // //                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// // // // // // // // //                   ),
// // // // // // // // //                   const SizedBox(height: 12),
// // // // // // // // //                   Wrap(
// // // // // // // // //                     spacing: 12,
// // // // // // // // //                     runSpacing: 12,
// // // // // // // // //                     children: const [
// // // // // // // // //                       HexagonWidget("Teamwork"),
// // // // // // // // //                       HexagonWidget("Problem Solving"),
// // // // // // // // //                       HexagonWidget("Creativity"),
// // // // // // // // //                       HexagonWidget("Leadership"),
// // // // // // // // //                     ],
// // // // // // // // //                   ),
// // // // // // // // //                   const SizedBox(height: 16),
// // // // // // // // //                   const Text(
// // // // // // // // //                     "Interests",
// // // // // // // // //                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// // // // // // // // //                   ),
// // // // // // // // //                   const SizedBox(height: 8),
// // // // // // // // //                   const Text("Open Source, UI/UX Design, Teaching"),
// // // // // // // // //                 ],
// // // // // // // // //               ),
// // // // // // // // //             ),
// // // // // // // // //           ),
// // // // // // // // //         ],
// // // // // // // // //       ),
// // // // // // // // //     );
// // // // // // // // //   }
// // // // // // // // // }

// // // // // // // // // /// ---------------- HEXAGON WIDGET (Flutter UI) ----------------
// // // // // // // // // class HexagonWidget extends StatelessWidget {
// // // // // // // // //   final String text;
// // // // // // // // //   const HexagonWidget(this.text, {super.key});

// // // // // // // // //   @override
// // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // //     return ClipPath(
// // // // // // // // //       clipper: HexagonClipper(),
// // // // // // // // //       child: Container(
// // // // // // // // //         width: 90,
// // // // // // // // //         height: 90,
// // // // // // // // //         color: Colors.teal,
// // // // // // // // //         alignment: Alignment.center,
// // // // // // // // //         child: Text(
// // // // // // // // //           text,
// // // // // // // // //           style: const TextStyle(color: Colors.white, fontSize: 12),
// // // // // // // // //           textAlign: TextAlign.center,
// // // // // // // // //         ),
// // // // // // // // //       ),
// // // // // // // // //     );
// // // // // // // // //   }
// // // // // // // // // }

// // // // // // // // // class HexagonClipper extends CustomClipper<Path> {
// // // // // // // // //   @override
// // // // // // // // //   Path getClip(Size size) {
// // // // // // // // //     final path = Path();
// // // // // // // // //     path.moveTo(size.width * 0.25, 0);
// // // // // // // // //     path.lineTo(size.width * 0.75, 0);
// // // // // // // // //     path.lineTo(size.width, size.height * 0.5);
// // // // // // // // //     path.lineTo(size.width * 0.75, size.height);
// // // // // // // // //     path.lineTo(size.width * 0.25, size.height);
// // // // // // // // //     path.lineTo(0, size.height * 0.5);
// // // // // // // // //     path.close();
// // // // // // // // //     return path;
// // // // // // // // //   }

// // // // // // // // //   @override
// // // // // // // // //   bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
// // // // // // // // // }

// // // // // // // // // /// ---------------- PDF GENERATOR ----------------
// // // // // // // // // Future<pw.Document> _generatePdf() async {
// // // // // // // // //   final pdf = pw.Document();

// // // // // // // // //   // Profile Image
// // // // // // // // //   final imageData = await rootBundle.load("assets/profile.jpg");
// // // // // // // // //   final profileImage = pw.MemoryImage(imageData.buffer.asUint8List());

// // // // // // // // //   pdf.addPage(
// // // // // // // // //     pw.Page(
// // // // // // // // //       build: (context) {
// // // // // // // // //         return pw.Row(
// // // // // // // // //           children: [
// // // // // // // // //             // LEFT PANEL
// // // // // // // // //             pw.Expanded(
// // // // // // // // //               flex: 1,
// // // // // // // // //               child: pw.Container(
// // // // // // // // //                 color: PdfColors.teal700,
// // // // // // // // //                 padding: const pw.EdgeInsets.all(16),
// // // // // // // // //                 child: pw.Column(
// // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // //                   children: [
// // // // // // // // //                     pw.Center(
// // // // // // // // //                       child: pw.Container(
// // // // // // // // //                         width: 100,
// // // // // // // // //                         height: 100,
// // // // // // // // //                         decoration: pw.BoxDecoration(
// // // // // // // // //                           shape: pw.BoxShape.circle,
// // // // // // // // //                           image: pw.DecorationImage(
// // // // // // // // //                             image: profileImage,
// // // // // // // // //                             fit: pw.BoxFit.cover,
// // // // // // // // //                           ),
// // // // // // // // //                         ),
// // // // // // // // //                       ),
// // // // // // // // //                     ),
// // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // //                     pw.Text(
// // // // // // // // //                       "About Me",
// // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // //                         fontSize: 18,
// // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // //                         color: PdfColors.white,
// // // // // // // // //                       ),
// // // // // // // // //                     ),
// // // // // // // // //                     pw.SizedBox(height: 8),
// // // // // // // // //                     pw.Text(
// // // // // // // // //                       "Passionate Flutter developer with a love for crafting beautiful apps.",
// // // // // // // // //                       style: pw.TextStyle(color: PdfColors.white70),
// // // // // // // // //                     ),
// // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // //                     pw.Text(
// // // // // // // // //                       "Experience",
// // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // //                         fontSize: 18,
// // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // //                         color: PdfColors.white,
// // // // // // // // //                       ),
// // // // // // // // //                     ),
// // // // // // // // //                     pw.SizedBox(height: 8),
// // // // // // // // //                     pw.Text(
// // // // // // // // //                       "2+ years in Flutter & Dart\nInternship at Tech Co.",
// // // // // // // // //                       style: pw.TextStyle(color: PdfColors.white70),
// // // // // // // // //                     ),
// // // // // // // // //                   ],
// // // // // // // // //                 ),
// // // // // // // // //               ),
// // // // // // // // //             ),

// // // // // // // // //             // RIGHT PANEL
// // // // // // // // //             pw.Expanded(
// // // // // // // // //               flex: 2,
// // // // // // // // //               child: pw.Container(
// // // // // // // // //                 color: PdfColors.white,
// // // // // // // // //                 padding: const pw.EdgeInsets.all(16),
// // // // // // // // //                 child: pw.Column(
// // // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // // //                   children: [
// // // // // // // // //                     pw.Text(
// // // // // // // // //                       "Contact",
// // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // //                         fontSize: 18,
// // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // //                       ),
// // // // // // // // //                     ),
// // // // // // // // //                     pw.SizedBox(height: 8),
// // // // // // // // //                     pw.Text("📧 email@example.com\n📱 +92 300 1234567"),
// // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // //                     pw.Text(
// // // // // // // // //                       "Skills",
// // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // //                         fontSize: 18,
// // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // //                       ),
// // // // // // // // //                     ),
// // // // // // // // //                     pw.SizedBox(height: 8),
// // // // // // // // //                     pw.Text("Flutter, Dart, Firebase, REST APIs"),
// // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // //                     pw.Text(
// // // // // // // // //                       "Capabilities",
// // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // //                         fontSize: 18,
// // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // //                       ),
// // // // // // // // //                     ),
// // // // // // // // //                     pw.SizedBox(height: 12),
// // // // // // // // //                     pw.Wrap(
// // // // // // // // //                       spacing: 12,
// // // // // // // // //                       runSpacing: 12,
// // // // // // // // //                       children: [
// // // // // // // // //                         pdfHexagon("Teamwork"),
// // // // // // // // //                         pdfHexagon("Problem Solving"),
// // // // // // // // //                         pdfHexagon("Creativity"),
// // // // // // // // //                         pdfHexagon("Leadership"),
// // // // // // // // //                       ],
// // // // // // // // //                     ),
// // // // // // // // //                     pw.SizedBox(height: 16),
// // // // // // // // //                     pw.Text(
// // // // // // // // //                       "Interests",
// // // // // // // // //                       style: pw.TextStyle(
// // // // // // // // //                         fontSize: 18,
// // // // // // // // //                         fontWeight: pw.FontWeight.bold,
// // // // // // // // //                       ),
// // // // // // // // //                     ),
// // // // // // // // //                     pw.SizedBox(height: 8),
// // // // // // // // //                     pw.Text("Open Source, UI/UX Design, Teaching"),
// // // // // // // // //                   ],
// // // // // // // // //                 ),
// // // // // // // // //               ),
// // // // // // // // //             ),
// // // // // // // // //           ],
// // // // // // // // //         );
// // // // // // // // //       },
// // // // // // // // //     ),
// // // // // // // // //   );

// // // // // // // // //   return pdf;
// // // // // // // // // }

// // // // // // // // // /// ---------------- HEXAGON WIDGET (PDF) ----------------
// // // // // // // // // pw.Widget pdfHexagon(String text) {
// // // // // // // // //   const double size = 80;

// // // // // // // // //   return pw.Container(
// // // // // // // // //     width: size,
// // // // // // // // //     height: size,
// // // // // // // // //     child: pw.Stack(
// // // // // // // // //       alignment: pw.Alignment.center,
// // // // // // // // //       children: [
// // // // // // // // //         pw.ClipPath(
// // // // // // // // //           clipper: (sz) {
// // // // // // // // //             return pw.Path()
// // // // // // // // //               ..moveTo(sz.width * 0.25, 0)
// // // // // // // // //               ..lineTo(sz.width * 0.75, 0)
// // // // // // // // //               ..lineTo(sz.width, sz.height * 0.5)
// // // // // // // // //               ..lineTo(sz.width * 0.75, sz.height)
// // // // // // // // //               ..lineTo(sz.width * 0.25, sz.height)
// // // // // // // // //               ..lineTo(0, sz.height * 0.5)
// // // // // // // // //               ..close();
// // // // // // // // //           },
// // // // // // // // //           child: pw.Container(color: PdfColors.teal),
// // // // // // // // //         ),
// // // // // // // // //         pw.Text(
// // // // // // // // //           text,
// // // // // // // // //           style: pw.TextStyle(color: PdfColors.white, fontSize: 10),
// // // // // // // // //           textAlign: pw.TextAlign.center,
// // // // // // // // //         ),
// // // // // // // // //       ],
// // // // // // // // //     ),
// // // // // // // // //   );
// // // // // // // // // }
// // // // // // // // import 'dart:typed_data';
// // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // // import 'package:printing/printing.dart';

// // // // // // // // class ResumeScreen extends StatelessWidget {
// // // // // // // //   ResumeScreen({super.key});

// // // // // // // //   // ------------ Resume Data ------------
// // // // // // // //   final String fullName = "JOSHUA LUO";
// // // // // // // //   final String jobTitle = "Graphic Designer";

// // // // // // // //   final String aboutMe =
// // // // // // // //       "Founder of JLO studio. Graphic design, Web design, UI/UX Design and committed to Motion Graphic.\n\n"
// // // // // // // //       "Dolor sit in quam erat volutpat. Ut wisi enim ad minim veniam, quis nostrud exerci tation ullamcorper suscipit "
// // // // // // // //       "lobortis nisl ut aliquip ex ea commodo consequat.\n\n"
// // // // // // // //       "Lorem Ipsum is simply dummy text of the printing and typesetting industry.";

// // // // // // // //   final List<Map<String, dynamic>> skills = [
// // // // // // // //     {"name": "Photoshop", "value": 0.9},
// // // // // // // //     {"name": "Illustrator", "value": 0.8},
// // // // // // // //     {"name": "HTML & CSS", "value": 0.75},
// // // // // // // //     {"name": "Sketch", "value": 0.7},
// // // // // // // //   ];

// // // // // // // //   final List<String> capabilities = [
// // // // // // // //     "WEB Design",
// // // // // // // //     "WEB Developer",
// // // // // // // //     "Graphic Design",
// // // // // // // //     "UI/UX",
// // // // // // // //   ];

// // // // // // // //   final List<String> interests = [
// // // // // // // //     "Animate",
// // // // // // // //     "VideoGames",
// // // // // // // //     "Movie",
// // // // // // // //     "Drawing",
// // // // // // // //     "Reading",
// // // // // // // //   ];

// // // // // // // //   // ------------ PDF Generator ------------
// // // // // // // //   Future<Uint8List> _generatePdf() async {
// // // // // // // //     final pdf = pw.Document();

// // // // // // // //     pdf.addPage(
// // // // // // // //       pw.Page(
// // // // // // // //         pageFormat: PdfPageFormat.a4,
// // // // // // // //         margin: const pw.EdgeInsets.all(20),
// // // // // // // //         build: (pw.Context context) {
// // // // // // // //           return pw.Row(
// // // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // //             children: [
// // // // // // // //               // Left side
// // // // // // // //               pw.Expanded(
// // // // // // // //                 flex: 2,
// // // // // // // //                 child: pw.Column(
// // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // //                   children: [
// // // // // // // //                     // Header with Hexagon
// // // // // // // //                     pw.Row(
// // // // // // // //                       children: [
// // // // // // // //                         pw.Container(
// // // // // // // //                           width: 60,
// // // // // // // //                           height: 60,
// // // // // // // //                           child: pw.CustomPaint(
// // // // // // // //                             size: const PdfPoint(60, 60),
// // // // // // // //                             painter:
// // // // // // // //                                 (
// // // // // // // //                                   pw.Context context,
// // // // // // // //                                   pw.Canvas canvas,
// // // // // // // //                                   PdfPoint size,
// // // // // // // //                                 ) {
// // // // // // // //                                   final path = pw.Path();
// // // // // // // //                                   path.moveTo(size.x * 0.5, 0);
// // // // // // // //                                   path.lineTo(size.x, size.y * 0.25);
// // // // // // // //                                   path.lineTo(size.x, size.y * 0.75);
// // // // // // // //                                   path.lineTo(size.x * 0.5, size.y);
// // // // // // // //                                   path.lineTo(0, size.y * 0.75);
// // // // // // // //                                   path.lineTo(0, size.y * 0.25);
// // // // // // // //                                   path.close();
// // // // // // // //                                   canvas.drawPath(
// // // // // // // //                                     path,
// // // // // // // //                                     pw.Paint()..color = PdfColors.teal,
// // // // // // // //                                   );
// // // // // // // //                                 },
// // // // // // // //                           ),
// // // // // // // //                         ),
// // // // // // // //                         pw.SizedBox(width: 12),
// // // // // // // //                         pw.Column(
// // // // // // // //                           crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // //                           children: [
// // // // // // // //                             pw.Text(
// // // // // // // //                               fullName,
// // // // // // // //                               style: pw.TextStyle(
// // // // // // // //                                 fontSize: 20,
// // // // // // // //                                 fontWeight: pw.FontWeight.bold,
// // // // // // // //                                 color: PdfColors.black,
// // // // // // // //                               ),
// // // // // // // //                             ),
// // // // // // // //                             pw.Text(
// // // // // // // //                               jobTitle,
// // // // // // // //                               style: pw.TextStyle(
// // // // // // // //                                 fontSize: 12,
// // // // // // // //                                 color: PdfColors.teal,
// // // // // // // //                               ),
// // // // // // // //                             ),
// // // // // // // //                           ],
// // // // // // // //                         ),
// // // // // // // //                       ],
// // // // // // // //                     ),
// // // // // // // //                     pw.SizedBox(height: 20),

// // // // // // // //                     _pdfSectionTitle("ABOUT ME"),
// // // // // // // //                     pw.Text(aboutMe, style: const pw.TextStyle(fontSize: 11)),
// // // // // // // //                     pw.SizedBox(height: 20),

// // // // // // // //                     _pdfSectionTitle("EXPERIENCE"),
// // // // // // // //                     _pdfExperience("UI/UX Designer", "2000 - Present"),
// // // // // // // //                     _pdfExperience("Web Designer", "2000 - Present"),

// // // // // // // //                     pw.SizedBox(height: 20),
// // // // // // // //                     _pdfSectionTitle("INTEREST"),
// // // // // // // //                     pw.Text(
// // // // // // // //                       interests.join("   "),
// // // // // // // //                       style: const pw.TextStyle(fontSize: 11),
// // // // // // // //                     ),
// // // // // // // //                   ],
// // // // // // // //                 ),
// // // // // // // //               ),
// // // // // // // //               pw.SizedBox(width: 20),

// // // // // // // //               // Right side
// // // // // // // //               pw.Expanded(
// // // // // // // //                 flex: 1,
// // // // // // // //                 child: pw.Column(
// // // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // //                   children: [
// // // // // // // //                     _pdfSectionTitle("CONTACT ME"),
// // // // // // // //                     pw.Text("Mobile: +886-912-345-678"),
// // // // // // // //                     pw.Text("Email: sunny7001@gmail.com"),
// // // // // // // //                     pw.Text("Facebook: Joshua Luo"),
// // // // // // // //                     pw.SizedBox(height: 20),

// // // // // // // //                     _pdfSectionTitle("SKILLS"),
// // // // // // // //                     for (var skill in skills)
// // // // // // // //                       pw.Column(
// // // // // // // //                         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // //                         children: [
// // // // // // // //                           pw.Text(skill["name"]),
// // // // // // // //                           pw.LinearProgressIndicator(
// // // // // // // //                             value: skill["value"],
// // // // // // // //                             minHeight: 6,
// // // // // // // //                           ),
// // // // // // // //                           pw.SizedBox(height: 8),
// // // // // // // //                         ],
// // // // // // // //                       ),
// // // // // // // //                     pw.SizedBox(height: 20),

// // // // // // // //                     _pdfSectionTitle("CAPABILITIES"),
// // // // // // // //                     pw.Wrap(
// // // // // // // //                       spacing: 10,
// // // // // // // //                       runSpacing: 10,
// // // // // // // //                       children: [
// // // // // // // //                         for (var cap in capabilities)
// // // // // // // //                           pw.Container(
// // // // // // // //                             width: 80,
// // // // // // // //                             height: 80,
// // // // // // // //                             child: pw.CustomPaint(
// // // // // // // //                               size: const PdfPoint(80, 80),
// // // // // // // //                               painter:
// // // // // // // //                                   (
// // // // // // // //                                     pw.Context context,
// // // // // // // //                                     pw.Canvas canvas,
// // // // // // // //                                     PdfPoint size,
// // // // // // // //                                   ) {
// // // // // // // //                                     final path = pw.Path();
// // // // // // // //                                     path.moveTo(size.x * 0.5, 0);
// // // // // // // //                                     path.lineTo(size.x, size.y * 0.25);
// // // // // // // //                                     path.lineTo(size.x, size.y * 0.75);
// // // // // // // //                                     path.lineTo(size.x * 0.5, size.y);
// // // // // // // //                                     path.lineTo(0, size.y * 0.75);
// // // // // // // //                                     path.lineTo(0, size.y * 0.25);
// // // // // // // //                                     path.close();
// // // // // // // //                                     canvas.drawPath(
// // // // // // // //                                       path,
// // // // // // // //                                       pw.Paint()..color = PdfColors.teal200,
// // // // // // // //                                     );
// // // // // // // //                                   },
// // // // // // // //                             ),
// // // // // // // //                           ),
// // // // // // // //                         for (var cap in capabilities)
// // // // // // // //                           pw.Positioned(
// // // // // // // //                             child: pw.Text(
// // // // // // // //                               cap,
// // // // // // // //                               textAlign: pw.TextAlign.center,
// // // // // // // //                               style: const pw.TextStyle(
// // // // // // // //                                 fontSize: 10,
// // // // // // // //                                 fontWeight: pw.FontWeight.bold,
// // // // // // // //                               ),
// // // // // // // //                             ),
// // // // // // // //                           ),
// // // // // // // //                       ],
// // // // // // // //                     ),
// // // // // // // //                   ],
// // // // // // // //                 ),
// // // // // // // //               ),
// // // // // // // //             ],
// // // // // // // //           );
// // // // // // // //         },
// // // // // // // //       ),
// // // // // // // //     );

// // // // // // // //     return pdf.save();
// // // // // // // //   }

// // // // // // // //   static pw.Widget _pdfSectionTitle(String title) {
// // // // // // // //     return pw.Padding(
// // // // // // // //       padding: const pw.EdgeInsets.only(bottom: 6),
// // // // // // // //       child: pw.Text(
// // // // // // // //         title,
// // // // // // // //         style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   static pw.Widget _pdfExperience(String role, String time) {
// // // // // // // //     return pw.Padding(
// // // // // // // //       padding: const pw.EdgeInsets.only(bottom: 12),
// // // // // // // //       child: pw.Column(
// // // // // // // //         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // // //         children: [
// // // // // // // //           pw.Text(
// // // // // // // //             role,
// // // // // // // //             style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12),
// // // // // // // //           ),
// // // // // // // //           pw.Text(time, style: const pw.TextStyle(fontSize: 11)),
// // // // // // // //           pw.Text(
// // // // // // // //             "Nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea consequat.",
// // // // // // // //             style: const pw.TextStyle(fontSize: 11),
// // // // // // // //           ),
// // // // // // // //         ],
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   // ------------ Flutter UI ------------
// // // // // // // //   @override
// // // // // // // //   Widget build(BuildContext context) {
// // // // // // // //     return Scaffold(
// // // // // // // //       backgroundColor: Colors.white,
// // // // // // // //       floatingActionButton: FloatingActionButton(
// // // // // // // //         onPressed: () async {
// // // // // // // //           await Printing.layoutPdf(onLayout: (_) => _generatePdf());
// // // // // // // //         },
// // // // // // // //         child: const Icon(Icons.print),
// // // // // // // //       ),
// // // // // // // //       body: Padding(
// // // // // // // //         padding: const EdgeInsets.all(16.0),
// // // // // // // //         child: Row(
// // // // // // // //           crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // //           children: [
// // // // // // // //             // Left side
// // // // // // // //             Expanded(
// // // // // // // //               flex: 2,
// // // // // // // //               child: ListView(
// // // // // // // //                 children: [
// // // // // // // //                   Row(
// // // // // // // //                     children: [
// // // // // // // //                       _hexagonBox(60, Colors.teal),
// // // // // // // //                       const SizedBox(width: 12),
// // // // // // // //                       Column(
// // // // // // // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // //                         children: [
// // // // // // // //                           Text(
// // // // // // // //                             fullName,
// // // // // // // //                             style: const TextStyle(
// // // // // // // //                               fontSize: 20,
// // // // // // // //                               fontWeight: FontWeight.bold,
// // // // // // // //                             ),
// // // // // // // //                           ),
// // // // // // // //                           Text(
// // // // // // // //                             jobTitle,
// // // // // // // //                             style: TextStyle(fontSize: 12, color: Colors.teal),
// // // // // // // //                           ),
// // // // // // // //                         ],
// // // // // // // //                       ),
// // // // // // // //                     ],
// // // // // // // //                   ),
// // // // // // // //                   const SizedBox(height: 20),
// // // // // // // //                   _sectionTitle("ABOUT ME"),
// // // // // // // //                   Text(aboutMe, style: const TextStyle(fontSize: 11)),
// // // // // // // //                   const SizedBox(height: 20),
// // // // // // // //                   _sectionTitle("EXPERIENCE"),
// // // // // // // //                   _experience("UI/UX Designer", "2000 - Present"),
// // // // // // // //                   _experience("Web Designer", "2000 - Present"),
// // // // // // // //                   const SizedBox(height: 20),
// // // // // // // //                   _sectionTitle("INTEREST"),
// // // // // // // //                   Text(
// // // // // // // //                     interests.join("   "),
// // // // // // // //                     style: const TextStyle(fontSize: 11),
// // // // // // // //                   ),
// // // // // // // //                 ],
// // // // // // // //               ),
// // // // // // // //             ),
// // // // // // // //             const SizedBox(width: 20),

// // // // // // // //             // Right side
// // // // // // // //             Expanded(
// // // // // // // //               flex: 1,
// // // // // // // //               child: ListView(
// // // // // // // //                 children: [
// // // // // // // //                   _sectionTitle("CONTACT ME"),
// // // // // // // //                   const Text("Mobile: +886-912-345-678"),
// // // // // // // //                   const Text("Email: sunny7001@gmail.com"),
// // // // // // // //                   const Text("Facebook: Joshua Luo"),
// // // // // // // //                   const SizedBox(height: 20),

// // // // // // // //                   _sectionTitle("SKILLS"),
// // // // // // // //                   for (var skill in skills)
// // // // // // // //                     Column(
// // // // // // // //                       crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // //                       children: [
// // // // // // // //                         Text(skill["name"]),
// // // // // // // //                         LinearProgressIndicator(
// // // // // // // //                           value: skill["value"],
// // // // // // // //                           minHeight: 6,
// // // // // // // //                         ),
// // // // // // // //                         const SizedBox(height: 8),
// // // // // // // //                       ],
// // // // // // // //                     ),
// // // // // // // //                   const SizedBox(height: 20),

// // // // // // // //                   _sectionTitle("CAPABILITIES"),
// // // // // // // //                   Wrap(
// // // // // // // //                     spacing: 10,
// // // // // // // //                     runSpacing: 10,
// // // // // // // //                     children: [
// // // // // // // //                       for (var cap in capabilities)
// // // // // // // //                         _hexagonBox(80, Colors.teal.shade200, text: cap),
// // // // // // // //                     ],
// // // // // // // //                   ),
// // // // // // // //                 ],
// // // // // // // //               ),
// // // // // // // //             ),
// // // // // // // //           ],
// // // // // // // //         ),
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   static Widget _sectionTitle(String title) {
// // // // // // // //     return Padding(
// // // // // // // //       padding: const EdgeInsets.only(bottom: 6),
// // // // // // // //       child: Text(
// // // // // // // //         title,
// // // // // // // //         style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   static Widget _experience(String role, String time) {
// // // // // // // //     return Padding(
// // // // // // // //       padding: const EdgeInsets.only(bottom: 12),
// // // // // // // //       child: Column(
// // // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // //         children: [
// // // // // // // //           Text(
// // // // // // // //             role,
// // // // // // // //             style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
// // // // // // // //           ),
// // // // // // // //           Text(time, style: const TextStyle(fontSize: 11, color: Colors.teal)),
// // // // // // // //           const Text(
// // // // // // // //             "Nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea consequat.",
// // // // // // // //             style: TextStyle(fontSize: 11),
// // // // // // // //           ),
// // // // // // // //         ],
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   static Widget _hexagonBox(double size, Color color, {String? text}) {
// // // // // // // //     return ClipPath(
// // // // // // // //       clipper: _HexagonClipper(),
// // // // // // // //       child: Container(
// // // // // // // //         width: size,
// // // // // // // //         height: size,
// // // // // // // //         color: color,
// // // // // // // //         alignment: Alignment.center,
// // // // // // // //         child: text != null
// // // // // // // //             ? Text(
// // // // // // // //                 text,
// // // // // // // //                 textAlign: TextAlign.center,
// // // // // // // //                 style: const TextStyle(
// // // // // // // //                   fontSize: 10,
// // // // // // // //                   fontWeight: FontWeight.bold,
// // // // // // // //                 ),
// // // // // // // //               )
// // // // // // // //             : null,
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }
// // // // // // // // }

// // // // // // // // // Custom Hexagon Clipper for Flutter UI
// // // // // // // // class _HexagonClipper extends CustomClipper<Path> {
// // // // // // // //   @override
// // // // // // // //   Path getClip(Size size) {
// // // // // // // //     return Path()
// // // // // // // //       ..moveTo(size.width * 0.5, 0)
// // // // // // // //       ..lineTo(size.width, size.height * 0.25)
// // // // // // // //       ..lineTo(size.width, size.height * 0.75)
// // // // // // // //       ..lineTo(size.width * 0.5, size.height)
// // // // // // // //       ..lineTo(0, size.height * 0.75)
// // // // // // // //       ..lineTo(0, size.height * 0.25)
// // // // // // // //       ..close();
// // // // // // // //   }

// // // // // // // //   @override
// // // // // // // //   bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
// // // // // // // // }

// // // // // // // import 'dart:typed_data';
// // // // // // // import 'package:flutter/material.dart';
// // // // // // // import 'package:pdf/pdf.dart';
// // // // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // // // import 'package:printing/printing.dart';

// // // // // // // class ResumeScreen extends StatelessWidget {
// // // // // // //   ResumeScreen({super.key});

// // // // // // //   // ------------ Resume Data ------------
// // // // // // //   final String fullName = "JOSHUA LUO";
// // // // // // //   final String jobTitle = "Graphic Designer";

// // // // // // //   final String aboutMe =
// // // // // // //       "Founder of JLO studio. Graphic design, Web design, UI/UX Design and committed to Motion Graphic.\n\n"
// // // // // // //       "Dolor sit in quam erat volutpat. Ut wisi enim ad minim veniam, quis nostrud exerci tation ullamcorper suscipit "
// // // // // // //       "lobortis nisl ut aliquip ex ea commodo consequat.\n\n"
// // // // // // //       "Lorem Ipsum is simply dummy text of the printing and typesetting industry.";

// // // // // // //   final List<Map<String, dynamic>> skills = [
// // // // // // //     {"name": "Photoshop", "value": 0.9},
// // // // // // //     {"name": "Illustrator", "value": 0.8},
// // // // // // //     {"name": "HTML & CSS", "value": 0.75},
// // // // // // //     {"name": "Sketch", "value": 0.7},
// // // // // // //   ];

// // // // // // //   final List<String> capabilities = [
// // // // // // //     "WEB Design",
// // // // // // //     "WEB Developer",
// // // // // // //     "Graphic Design",
// // // // // // //     "UI/UX",
// // // // // // //   ];

// // // // // // //   final List<String> interests = [
// // // // // // //     "Animate",
// // // // // // //     "VideoGames",
// // // // // // //     "Movie",
// // // // // // //     "Drawing",
// // // // // // //     "Reading",
// // // // // // //   ];

// // // // // // //   // ------------ PDF Generator ------------
// // // // // // //   Future<Uint8List> _generatePdf() async {
// // // // // // //     final pdf = pw.Document();

// // // // // // //     pdf.addPage(
// // // // // // //       pw.Page(
// // // // // // //         pageFormat: PdfPageFormat.a4,
// // // // // // //         margin: const pw.EdgeInsets.all(20),
// // // // // // //         build: (pw.Context context) {
// // // // // // //           return pw.Row(
// // // // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // //             children: [
// // // // // // //               // Left side
// // // // // // //               pw.Expanded(
// // // // // // //                 flex: 2,
// // // // // // //                 child: pw.Column(
// // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // //                   children: [
// // // // // // //                     // Header with hexagon
// // // // // // //                     pw.Row(
// // // // // // //                       children: [
// // // // // // //                         _pdfHexagon(60, PdfColors.teal),
// // // // // // //                         pw.SizedBox(width: 12),
// // // // // // //                         pw.Column(
// // // // // // //                           crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // //                           children: [
// // // // // // //                             pw.Text(
// // // // // // //                               fullName,
// // // // // // //                               style: pw.TextStyle(
// // // // // // //                                 fontSize: 20,
// // // // // // //                                 fontWeight: pw.FontWeight.bold,
// // // // // // //                               ),
// // // // // // //                             ),
// // // // // // //                             pw.Text(
// // // // // // //                               jobTitle,
// // // // // // //                               style: pw.TextStyle(
// // // // // // //                                 fontSize: 12,
// // // // // // //                                 color: PdfColors.teal,
// // // // // // //                               ),
// // // // // // //                             ),
// // // // // // //                           ],
// // // // // // //                         ),
// // // // // // //                       ],
// // // // // // //                     ),
// // // // // // //                     pw.SizedBox(height: 20),

// // // // // // //                     _pdfSectionTitle("ABOUT ME"),
// // // // // // //                     pw.Text(aboutMe, style: const pw.TextStyle(fontSize: 11)),
// // // // // // //                     pw.SizedBox(height: 20),

// // // // // // //                     _pdfSectionTitle("EXPERIENCE"),
// // // // // // //                     _pdfExperience("UI/UX Designer", "2000 - Present"),
// // // // // // //                     _pdfExperience("Web Designer", "2000 - Present"),

// // // // // // //                     pw.SizedBox(height: 20),
// // // // // // //                     _pdfSectionTitle("INTEREST"),
// // // // // // //                     pw.Text(
// // // // // // //                       interests.join("   "),
// // // // // // //                       style: const pw.TextStyle(fontSize: 11),
// // // // // // //                     ),
// // // // // // //                   ],
// // // // // // //                 ),
// // // // // // //               ),
// // // // // // //               pw.SizedBox(width: 20),

// // // // // // //               // Right side
// // // // // // //               pw.Expanded(
// // // // // // //                 flex: 1,
// // // // // // //                 child: pw.Column(
// // // // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // //                   children: [
// // // // // // //                     _pdfSectionTitle("CONTACT ME"),
// // // // // // //                     pw.Text("Mobile: +886-912-345-678"),
// // // // // // //                     pw.Text("Email: sunny7001@gmail.com"),
// // // // // // //                     pw.Text("Facebook: Joshua Luo"),
// // // // // // //                     pw.SizedBox(height: 20),

// // // // // // //                     _pdfSectionTitle("SKILLS"),
// // // // // // //                     for (var skill in skills)
// // // // // // //                       pw.Padding(
// // // // // // //                         padding: const pw.EdgeInsets.only(bottom: 8),
// // // // // // //                         child: pw.Column(
// // // // // // //                           crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // //                           children: [
// // // // // // //                             pw.Text(skill["name"]),
// // // // // // //                             pw.LinearProgressIndicator(
// // // // // // //                               value: skill["value"],
// // // // // // //                               minHeight: 6,
// // // // // // //                             ),
// // // // // // //                           ],
// // // // // // //                         ),
// // // // // // //                       ),
// // // // // // //                     pw.SizedBox(height: 20),

// // // // // // //                     _pdfSectionTitle("CAPABILITIES"),
// // // // // // //                     pw.Wrap(
// // // // // // //                       spacing: 10,
// // // // // // //                       runSpacing: 10,
// // // // // // //                       children: [
// // // // // // //                         for (var cap in capabilities)
// // // // // // //                           pw.Stack(
// // // // // // //                             alignment: pw.Alignment.center,
// // // // // // //                             children: [
// // // // // // //                               _pdfHexagon(80, PdfColors.teal200),
// // // // // // //                               pw.Text(
// // // // // // //                                 cap,
// // // // // // //                                 textAlign: pw.TextAlign.center,
// // // // // // //                                 style: pw.TextStyle(
// // // // // // //                                   fontSize: 10,
// // // // // // //                                   fontWeight: pw.FontWeight.bold,
// // // // // // //                                 ),
// // // // // // //                               ),
// // // // // // //                             ],
// // // // // // //                           ),
// // // // // // //                       ],
// // // // // // //                     ),
// // // // // // //                   ],
// // // // // // //                 ),
// // // // // // //               ),
// // // // // // //             ],
// // // // // // //           );
// // // // // // //         },
// // // // // // //       ),
// // // // // // //     );

// // // // // // //     return pdf.save();
// // // // // // //   }

// // // // // // //   // Helpers for PDF
// // // // // // //   static pw.Widget _pdfSectionTitle(String title) {
// // // // // // //     return pw.Padding(
// // // // // // //       padding: const pw.EdgeInsets.only(bottom: 6),
// // // // // // //       child: pw.Text(
// // // // // // //         title,
// // // // // // //         style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }

// // // // // // //   static pw.Widget _pdfExperience(String role, String time) {
// // // // // // //     return pw.Padding(
// // // // // // //       padding: const pw.EdgeInsets.only(bottom: 12),
// // // // // // //       child: pw.Column(
// // // // // // //         crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // // // //         children: [
// // // // // // //           pw.Text(
// // // // // // //             role,
// // // // // // //             style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12),
// // // // // // //           ),
// // // // // // //           pw.Text(
// // // // // // //             time,
// // // // // // //             style: const pw.TextStyle(fontSize: 11, color: PdfColors.teal),
// // // // // // //           ),
// // // // // // //           pw.Text(
// // // // // // //             "Nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea consequat.",
// // // // // // //             style: const pw.TextStyle(fontSize: 11),
// // // // // // //           ),
// // // // // // //         ],
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }

// // // // // // //   static pw.Widget _pdfHexagon(double size, PdfColor color) {
// // // // // // //     return pw.Container(
// // // // // // //       width: size,
// // // // // // //       height: size,
// // // // // // //       child: pw.CustomPaint(
// // // // // // //         size: PdfPoint(size, size),
// // // // // // //         painter: (pw.Context context, pw.Canvas canvas, PdfPoint sz) {
// // // // // // //           final path = pw.Path()
// // // // // // //             ..moveTo(sz.x * 0.5, 0)
// // // // // // //             ..lineTo(sz.x, sz.y * 0.25)
// // // // // // //             ..lineTo(sz.x, sz.y * 0.75)
// // // // // // //             ..lineTo(sz.x * 0.5, sz.y)
// // // // // // //             ..lineTo(0, sz.y * 0.75)
// // // // // // //             ..lineTo(0, sz.y * 0.25)
// // // // // // //             ..close();
// // // // // // //           canvas.drawPath(path, pw.Paint()..color = color);
// // // // // // //         },
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }

// // // // // // //   // ------------ Flutter UI ------------
// // // // // // //   @override
// // // // // // //   Widget build(BuildContext context) {
// // // // // // //     return Scaffold(
// // // // // // //       backgroundColor: Colors.white,
// // // // // // //       floatingActionButton: FloatingActionButton(
// // // // // // //         onPressed: () async {
// // // // // // //           await Printing.layoutPdf(onLayout: (_) => _generatePdf());
// // // // // // //         },
// // // // // // //         child: const Icon(Icons.print),
// // // // // // //       ),
// // // // // // //       body: Padding(
// // // // // // //         padding: const EdgeInsets.all(16.0),
// // // // // // //         child: Row(
// // // // // // //           crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // //           children: [
// // // // // // //             // Left side
// // // // // // //             Expanded(
// // // // // // //               flex: 2,
// // // // // // //               child: ListView(
// // // // // // //                 children: [
// // // // // // //                   Row(
// // // // // // //                     children: [
// // // // // // //                       _hexagonBox(60, Colors.teal),
// // // // // // //                       const SizedBox(width: 12),
// // // // // // //                       Column(
// // // // // // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // //                         children: [
// // // // // // //                           Text(
// // // // // // //                             fullName,
// // // // // // //                             style: const TextStyle(
// // // // // // //                               fontSize: 20,
// // // // // // //                               fontWeight: FontWeight.bold,
// // // // // // //                             ),
// // // // // // //                           ),
// // // // // // //                           Text(
// // // // // // //                             jobTitle,
// // // // // // //                             style: const TextStyle(
// // // // // // //                               fontSize: 12,
// // // // // // //                               color: Colors.teal,
// // // // // // //                             ),
// // // // // // //                           ),
// // // // // // //                         ],
// // // // // // //                       ),
// // // // // // //                     ],
// // // // // // //                   ),
// // // // // // //                   const SizedBox(height: 20),
// // // // // // //                   _sectionTitle("ABOUT ME"),
// // // // // // //                   Text(aboutMe, style: const TextStyle(fontSize: 11)),
// // // // // // //                   const SizedBox(height: 20),
// // // // // // //                   _sectionTitle("EXPERIENCE"),
// // // // // // //                   _experience("UI/UX Designer", "2000 - Present"),
// // // // // // //                   _experience("Web Designer", "2000 - Present"),
// // // // // // //                   const SizedBox(height: 20),
// // // // // // //                   _sectionTitle("INTEREST"),
// // // // // // //                   Text(
// // // // // // //                     interests.join("   "),
// // // // // // //                     style: const TextStyle(fontSize: 11),
// // // // // // //                   ),
// // // // // // //                 ],
// // // // // // //               ),
// // // // // // //             ),
// // // // // // //             const SizedBox(width: 20),

// // // // // // //             // Right side
// // // // // // //             Expanded(
// // // // // // //               flex: 1,
// // // // // // //               child: ListView(
// // // // // // //                 children: [
// // // // // // //                   _sectionTitle("CONTACT ME"),
// // // // // // //                   const Text("Mobile: +886-912-345-678"),
// // // // // // //                   const Text("Email: sunny7001@gmail.com"),
// // // // // // //                   const Text("Facebook: Joshua Luo"),
// // // // // // //                   const SizedBox(height: 20),

// // // // // // //                   _sectionTitle("SKILLS"),
// // // // // // //                   for (var skill in skills)
// // // // // // //                     Padding(
// // // // // // //                       padding: const EdgeInsets.only(bottom: 8),
// // // // // // //                       child: Column(
// // // // // // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // //                         children: [
// // // // // // //                           Text(skill["name"]),
// // // // // // //                           LinearProgressIndicator(
// // // // // // //                             value: skill["value"],
// // // // // // //                             minHeight: 6,
// // // // // // //                           ),
// // // // // // //                         ],
// // // // // // //                       ),
// // // // // // //                     ),
// // // // // // //                   const SizedBox(height: 20),

// // // // // // //                   _sectionTitle("CAPABILITIES"),
// // // // // // //                   Wrap(
// // // // // // //                     spacing: 10,
// // // // // // //                     runSpacing: 10,
// // // // // // //                     children: [
// // // // // // //                       for (var cap in capabilities)
// // // // // // //                         _hexagonBox(80, Colors.teal.shade200, text: cap),
// // // // // // //                     ],
// // // // // // //                   ),
// // // // // // //                 ],
// // // // // // //               ),
// // // // // // //             ),
// // // // // // //           ],
// // // // // // //         ),
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }

// // // // // // //   // Helpers for Flutter UI
// // // // // // //   static Widget _sectionTitle(String title) {
// // // // // // //     return Padding(
// // // // // // //       padding: const EdgeInsets.only(bottom: 6),
// // // // // // //       child: Text(
// // // // // // //         title,
// // // // // // //         style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }

// // // // // // //   static Widget _experience(String role, String time) {
// // // // // // //     return Padding(
// // // // // // //       padding: const EdgeInsets.only(bottom: 12),
// // // // // // //       child: Column(
// // // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // //         children: [
// // // // // // //           Text(
// // // // // // //             role,
// // // // // // //             style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
// // // // // // //           ),
// // // // // // //           Text(time, style: const TextStyle(fontSize: 11, color: Colors.teal)),
// // // // // // //           const Text(
// // // // // // //             "Nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea consequat.",
// // // // // // //             style: TextStyle(fontSize: 11),
// // // // // // //           ),
// // // // // // //         ],
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }

// // // // // // //   static Widget _hexagonBox(double size, Color color, {String? text}) {
// // // // // // //     return ClipPath(
// // // // // // //       clipper: _HexagonClipper(),
// // // // // // //       child: Container(
// // // // // // //         width: size,
// // // // // // //         height: size,
// // // // // // //         color: color,
// // // // // // //         alignment: Alignment.center,
// // // // // // //         child: text != null
// // // // // // //             ? Text(
// // // // // // //                 text,
// // // // // // //                 textAlign: TextAlign.center,
// // // // // // //                 style: const TextStyle(
// // // // // // //                   fontSize: 10,
// // // // // // //                   fontWeight: FontWeight.bold,
// // // // // // //                 ),
// // // // // // //               )
// // // // // // //             : null,
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }
// // // // // // // }

// // // // // // // // Custom Hexagon Clipper for Flutter UI
// // // // // // // class _HexagonClipper extends CustomClipper<Path> {
// // // // // // //   @override
// // // // // // //   Path getClip(Size size) {
// // // // // // //     return Path()
// // // // // // //       ..moveTo(size.width * 0.5, 0)
// // // // // // //       ..lineTo(size.width, size.height * 0.25)
// // // // // // //       ..lineTo(size.width, size.height * 0.75)
// // // // // // //       ..lineTo(size.width * 0.5, size.height)
// // // // // // //       ..lineTo(0, size.height * 0.75)
// // // // // // //       ..lineTo(0, size.height * 0.25)
// // // // // // //       ..close();
// // // // // // //   }

// // // // // // //   @override
// // // // // // //   bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
// // // // // // // }

// // // // // // // lib/resume_ui_exact.dart
// // // // // // import 'package:flutter/material.dart';

// // // // // // /// Exact-looking resume UI (ONLY UI, no PDF).
// // // // // // /// Paste into your project and push into the widget tree:
// // // // // // ///   Navigator.push(context, MaterialPageRoute(builder: (_) => ResumeUiExact()));
// // // // // // ///
// // // // // // /// To use a real image replace the AssetImage placeholder with NetworkImage/FileImage etc.

// // // // // // class Pdf3Screen extends StatelessWidget {
// // // // // //   Pdf3Screen({super.key});

// // // // // //   // ---------- Data (change as needed) ----------
// // // // // //   final String fullName = "JOSHUA LUO";
// // // // // //   final String jobTitle = "Graphic Designer";

// // // // // //   final String aboutMe =
// // // // // //       "Founder of JLO studio. Graphic design, Web design, UI/UX Design and committed to Motion Graphic.\n\n"
// // // // // //       "Dolor sit in quam erat volutpat. Ut wisi enim ad minim veniam, quis nostrud exerci tation ullamcorper suscipit "
// // // // // //       "lobortis nisl ut aliquip ex ea commodo consequat.\n\n"
// // // // // //       "Lorem Ipsum is simply dummy text of the printing and typesetting industry.";

// // // // // //   final List<Map<String, String>> experience = [
// // // // // //     {
// // // // // //       "role": "UI/UX Designer (2000 - Present)",
// // // // // //       "desc":
// // // // // //           "Nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea consequat.",
// // // // // //     },
// // // // // //     {
// // // // // //       "role": "Web Designer (2000 - Present)",
// // // // // //       "desc":
// // // // // //           "Nostrud exerci tation ullamcorper suscipit lobortis nisl ut aliquip ex ea consequat.",
// // // // // //     },
// // // // // //   ];

// // // // // //   final List<Map<String, dynamic>> skills = [
// // // // // //     {"name": "Photoshop", "value": 0.9},
// // // // // //     {"name": "Illustrator", "value": 0.8},
// // // // // //     {"name": "HTML & CSS", "value": 0.75},
// // // // // //     {"name": "Sketch", "value": 0.7},
// // // // // //   ];

// // // // // //   final List<String> capabilities = [
// // // // // //     "WEB Design",
// // // // // //     "WEB Developer",
// // // // // //     "Graphic Design",
// // // // // //     "UI/UX",
// // // // // //   ];

// // // // // //   final List<String> interests = [
// // // // // //     "Animate",
// // // // // //     "VideoGames",
// // // // // //     "Movie",
// // // // // //     "Drawing",
// // // // // //     "Reading",
// // // // // //   ];

// // // // // //   final Map<String, String> contact = {
// // // // // //     "Mobile": "+886-912-345-678",
// // // // // //     "Email": "sunny7001@gmail.com",
// // // // // //     "Facebook": "Joshua Luo",
// // // // // //   };

// // // // // //   // ---------- Styling constants ----------
// // // // // //   static const Color teal = Color(0xFF3BD295);
// // // // // //   static const double headerHeight = 140.0;
// // // // // //   static const double hexagonWidth = 120.0;
// // // // // //   static const double hexagonHeight = 100.0;
// // // // // //   static const double avatarSize = 72.0;

// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     // make text sizes consistent with the design you asked for
// // // // // //     const sectionTitleStyle = TextStyle(
// // // // // //       fontWeight: FontWeight.w700,
// // // // // //       fontSize: 14.0,
// // // // // //     );
// // // // // //     const bodyTextStyle = TextStyle(fontSize: 11.0, height: 1.25);

// // // // // //     return Scaffold(
// // // // // //       backgroundColor: Colors.white,
// // // // // //       body: SafeArea(
// // // // // //         child: Padding(
// // // // // //           padding: const EdgeInsets.all(16.0),
// // // // // //           child: Row(
// // // // // //             crossAxisAlignment: CrossAxisAlignment.start,
// // // // // //             children: [
// // // // // //               // ---------------- LEFT (2x) ----------------
// // // // // //               Expanded(
// // // // // //                 flex: 2,
// // // // // //                 child: SingleChildScrollView(
// // // // // //                   child: Column(
// // // // // //                     crossAxisAlignment: CrossAxisAlignment.start,
// // // // // //                     children: [
// // // // // //                       // Header area: teal bar, hexagon, avatar, name/title
// // // // // //                       SizedBox(
// // // // // //                         height: headerHeight,
// // // // // //                         child: Stack(
// // // // // //                           clipBehavior: Clip.none,
// // // // // //                           children: [
// // // // // //                             // teal background bar
// // // // // //                             Container(
// // // // // //                               height: headerHeight,
// // // // // //                               decoration: const BoxDecoration(
// // // // // //                                 color: teal,
// // // // // //                                 borderRadius: BorderRadius.all(
// // // // // //                                   Radius.circular(4),
// // // // // //                                 ),
// // // // // //                               ),
// // // // // //                             ),

// // // // // //                             // left hexagon decorative shape
// // // // // //                             Positioned(
// // // // // //                               left: 0,
// // // // // //                               top: 16,
// // // // // //                               child: SizedBox(
// // // // // //                                 width: hexagonWidth,
// // // // // //                                 height: hexagonHeight,
// // // // // //                                 child: CustomPaint(
// // // // // //                                   painter: _HexagonPainter(
// // // // // //                                     color: Color(0xff3BD295),
// // // // // //                                     // color: teal,
// // // // // //                                   ), // same color
// // // // // //                                 ),
// // // // // //                               ),
// // // // // //                             ),

// // // // // //                             // avatar circle overlapping hexagon
// // // // // //                             Positioned(
// // // // // //                               left: 28,
// // // // // //                               top: 24,
// // // // // //                               child: Container(
// // // // // //                                 width: avatarSize,
// // // // // //                                 height: avatarSize,
// // // // // //                                 decoration: BoxDecoration(
// // // // // //                                   shape: BoxShape.circle,
// // // // // //                                   color: Colors.white,
// // // // // //                                   border: Border.all(
// // // // // //                                     color: Colors.white.withOpacity(0.9),
// // // // // //                                     width: 2,
// // // // // //                                   ),
// // // // // //                                   boxShadow: [
// // // // // //                                     BoxShadow(
// // // // // //                                       color: Colors.black.withOpacity(0.12),
// // // // // //                                       blurRadius: 6,
// // // // // //                                       offset: const Offset(0, 2),
// // // // // //                                     ),
// // // // // //                                   ],
// // // // // //                                 ),
// // // // // //                                 child: ClipOval(
// // // // // //                                   child: Container(
// // // // // //                                     color: Colors.white,
// // // // // //                                     child: Center(
// // // // // //                                       // Replace this with Image.asset/NetworkImage as needed
// // // // // //                                       child: Text(
// // // // // //                                         "JL",
// // // // // //                                         style: TextStyle(
// // // // // //                                           fontSize: 24,
// // // // // //                                           fontWeight: FontWeight.bold,
// // // // // //                                           color: Color(0xff3BD295),
// // // // // //                                         ),
// // // // // //                                       ),
// // // // // //                                     ),
// // // // // //                                   ),
// // // // // //                                 ),
// // // // // //                               ),
// // // // // //                             ),

// // // // // //                             // Name & Title aligned inside teal bar (to the right of avatar)
// // // // // //                             Positioned(
// // // // // //                               left: hexagonWidth - 10 + avatarSize * 0.2,
// // // // // //                               top: headerHeight * 0.22,
// // // // // //                               child: Column(
// // // // // //                                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // //                                 children: [
// // // // // //                                   Text(
// // // // // //                                     fullName,
// // // // // //                                     style: const TextStyle(
// // // // // //                                       fontSize: 22,
// // // // // //                                       fontWeight: FontWeight.bold,
// // // // // //                                       color: Colors.white,
// // // // // //                                     ),
// // // // // //                                   ),
// // // // // //                                   const SizedBox(height: 6),
// // // // // //                                   Text(
// // // // // //                                     jobTitle,
// // // // // //                                     style: const TextStyle(
// // // // // //                                       fontSize: 14,
// // // // // //                                       color: Colors.white70,
// // // // // //                                     ),
// // // // // //                                   ),
// // // // // //                                 ],
// // // // // //                               ),
// // // // // //                             ),
// // // // // //                           ],
// // // // // //                         ),
// // // // // //                       ),

// // // // // //                       const SizedBox(height: 18),

// // // // // //                       // ABOUT ME
// // // // // //                       const Text("ABOUT ME", style: sectionTitleStyle),
// // // // // //                       const SizedBox(height: 8),
// // // // // //                       Text(aboutMe, style: bodyTextStyle),
// // // // // //                       const SizedBox(height: 18),

// // // // // //                       // EXPERIENCE
// // // // // //                       const Text("EXPERIENCE", style: sectionTitleStyle),
// // // // // //                       const SizedBox(height: 8),
// // // // // //                       ...experience
// // // // // //                           .map(
// // // // // //                             (e) => Padding(
// // // // // //                               padding: const EdgeInsets.symmetric(
// // // // // //                                 vertical: 6.0,
// // // // // //                               ),
// // // // // //                               child: Column(
// // // // // //                                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // //                                 children: [
// // // // // //                                   Text(
// // // // // //                                     e["role"] ?? "",
// // // // // //                                     style: const TextStyle(
// // // // // //                                       fontWeight: FontWeight.w700,
// // // // // //                                     ),
// // // // // //                                   ),
// // // // // //                                   const SizedBox(height: 4),
// // // // // //                                   Text(e["desc"] ?? "", style: bodyTextStyle),
// // // // // //                                 ],
// // // // // //                               ),
// // // // // //                             ),
// // // // // //                           )
// // // // // //                           .toList(),
// // // // // //                       const SizedBox(height: 12),

// // // // // //                       // INTERESTS
// // // // // //                       const Text("INTEREST", style: sectionTitleStyle),
// // // // // //                       const SizedBox(height: 8),
// // // // // //                       Text(interests.join("  "), style: bodyTextStyle),

// // // // // //                       const SizedBox(height: 24),
// // // // // //                     ],
// // // // // //                   ),
// // // // // //                 ),
// // // // // //               ),

// // // // // //               const SizedBox(width: 16),

// // // // // //               // ---------------- RIGHT (1x) ----------------
// // // // // //               Expanded(
// // // // // //                 flex: 1,
// // // // // //                 child: SingleChildScrollView(
// // // // // //                   child: Column(
// // // // // //                     crossAxisAlignment: CrossAxisAlignment.start,
// // // // // //                     children: [
// // // // // //                       const Text("CONTACT ME", style: sectionTitleStyle),
// // // // // //                       const SizedBox(height: 8),
// // // // // //                       ...contact.entries.map(
// // // // // //                         (e) => Padding(
// // // // // //                           padding: const EdgeInsets.only(bottom: 6.0),
// // // // // //                           child: Text(
// // // // // //                             "${e.key}: ${e.value}",
// // // // // //                             style: bodyTextStyle,
// // // // // //                           ),
// // // // // //                         ),
// // // // // //                       ),
// // // // // //                       const SizedBox(height: 18),

// // // // // //                       const Text("SKILLS", style: sectionTitleStyle),
// // // // // //                       const SizedBox(height: 8),
// // // // // //                       ...skills
// // // // // //                           .map(
// // // // // //                             (s) => _SkillRow(
// // // // // //                               name: s["name"] as String,
// // // // // //                               value: (s["value"] as double),
// // // // // //                             ),
// // // // // //                           )
// // // // // //                           .toList(),
// // // // // //                       const SizedBox(height: 18),

// // // // // //                       const Text("CAPABILITIES", style: sectionTitleStyle),
// // // // // //                       const SizedBox(height: 8),
// // // // // //                       Wrap(
// // // // // //                         spacing: 8,
// // // // // //                         runSpacing: 8,
// // // // // //                         children: capabilities
// // // // // //                             .map(
// // // // // //                               (c) => Container(
// // // // // //                                 padding: const EdgeInsets.symmetric(
// // // // // //                                   horizontal: 12,
// // // // // //                                   vertical: 8,
// // // // // //                                 ),
// // // // // //                                 decoration: BoxDecoration(
// // // // // //                                   color: Color(0xff3BD295),
// // // // // //                                   borderRadius: BorderRadius.circular(8),
// // // // // //                                 ),
// // // // // //                                 child: Text(
// // // // // //                                   c,
// // // // // //                                   style: const TextStyle(
// // // // // //                                     fontSize: 11,
// // // // // //                                     fontWeight: FontWeight.w700,
// // // // // //                                   ),
// // // // // //                                 ),
// // // // // //                               ),
// // // // // //                             )
// // // // // //                             .toList(),
// // // // // //                       ),
// // // // // //                     ],
// // // // // //                   ),
// // // // // //                 ),
// // // // // //               ),
// // // // // //             ],
// // // // // //           ),
// // // // // //         ),
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // // }

// // // // // // // ------------------ Hexagon painter (UI) ------------------
// // // // // // class _HexagonPainter extends CustomPainter {
// // // // // //   final Color color;
// // // // // //   const _HexagonPainter({required this.color});

// // // // // //   @override
// // // // // //   void paint(Canvas canvas, Size size) {
// // // // // //     final p = Paint()..color = color;
// // // // // //     final path = Path();

// // // // // //     path.moveTo(size.width * 0.25, 0);
// // // // // //     path.lineTo(size.width * 0.75, 0);
// // // // // //     path.lineTo(size.width, size.height * 0.5);
// // // // // //     path.lineTo(size.width * 0.75, size.height);
// // // // // //     path.lineTo(size.width * 0.25, size.height);
// // // // // //     path.lineTo(0, size.height * 0.5);
// // // // // //     path.close();

// // // // // //     canvas.drawPath(path, p);
// // // // // //   }

// // // // // //   @override
// // // // // //   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// // // // // // }

// // // // // // // ------------------ Skill row (custom progress bar to match design) ------------------
// // // // // // class _SkillRow extends StatelessWidget {
// // // // // //   final String name;
// // // // // //   final double value;
// // // // // //   const _SkillRow({required this.name, required this.value});

// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     return Padding(
// // // // // //       padding: const EdgeInsets.only(bottom: 10.0),
// // // // // //       child: Column(
// // // // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // // // //         children: [
// // // // // //           Text(name, style: const TextStyle(fontSize: 12)),
// // // // // //           const SizedBox(height: 6),
// // // // // //           ClipRRect(
// // // // // //             borderRadius: BorderRadius.circular(1),

// // // // // //             child: Container(
// // // // // //               decoration: BoxDecoration(
// // // // // //                 border: Border.all(color: Color(0xff3BD294)),

// // // // // //                 color: Colors.grey.shade300,
// // // // // //               ),
// // // // // //               height: 16,
// // // // // //               child: FractionallySizedBox(
// // // // // //                 alignment: Alignment.centerLeft,
// // // // // //                 widthFactor: value.clamp(0.0, 1.0),
// // // // // //                 child: Container(
// // // // // //                   // progress fill
// // // // // //                   decoration: BoxDecoration(
// // // // // //                     border: Border.all(color: Color(0xff3BD294)),
// // // // // //                     color: const Color(0xFF3BD294),
// // // // // //                     borderRadius: BorderRadius.circular(1),
// // // // // //                   ),
// // // // // //                 ),
// // // // // //               ),
// // // // // //             ),
// // // // // //           ),
// // // // // //         ],
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // // }

// // // // // import 'dart:typed_data';
// // // // // import 'package:flutter/material.dart';
// // // // // import 'package:pdf/pdf.dart';
// // // // // import 'package:pdf/widgets.dart' as pw;
// // // // // import 'package:printing/printing.dart';

// // // // // void main() {
// // // // //   runApp(const MyApp());
// // // // // }

// // // // // class MyApp extends StatelessWidget {
// // // // //   const MyApp({super.key});

// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return MaterialApp(debugShowCheckedModeBanner: false, home: ResumeScreen());
// // // // //   }
// // // // // }

// // // // // class Pdf3Screen extends StatelessWidget {
// // // // //   final String name = "JOSHUA LUO";
// // // // //   final String role = "Graphic Designer";

// // // // //   final List<Map<String, dynamic>> skills = [
// // // // //     {"title": "PhotoShop", "level": 0.7},
// // // // //     {"title": "Illustrator", "level": 0.5},
// // // // //     {"title": "HTML & CSS", "level": 0.6},
// // // // //     {"title": "Sketch", "level": 0.8},
// // // // //   ];

// // // // //   final List<String> capabilities = [
// // // // //     "WEB Design",
// // // // //     "WEB Developer",
// // // // //     "Graphic Design",
// // // // //     "UI/UX",
// // // // //   ];

// // // // //   Future<void> _printResume() async {
// // // // //     final pdf = pw.Document();

// // // // //     pdf.addPage(
// // // // //       pw.Page(
// // // // //         margin: const pw.EdgeInsets.all(32),
// // // // //         pageFormat: PdfPageFormat.a4,
// // // // //         build: (pw.Context context) {
// // // // //           return pw.Row(
// // // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // //             children: [
// // // // //               // LEFT SIDE
// // // // //               pw.Expanded(
// // // // //                 flex: 2,
// // // // //                 child: pw.Column(
// // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // //                   children: [
// // // // //                     _pdfHexagon(80, PdfColors.teal400),
// // // // //                     pw.SizedBox(height: 20),
// // // // //                     pw.Text(
// // // // //                       name,
// // // // //                       style: pw.TextStyle(
// // // // //                         fontSize: 20,
// // // // //                         fontWeight: pw.FontWeight.bold,
// // // // //                       ),
// // // // //                     ),
// // // // //                     pw.Text(
// // // // //                       role,
// // // // //                       style: pw.TextStyle(
// // // // //                         fontSize: 14,
// // // // //                         color: PdfColors.teal600,
// // // // //                       ),
// // // // //                     ),
// // // // //                     pw.SizedBox(height: 20),
// // // // //                     _pdfTitle("ABOUT ME"),
// // // // //                     pw.Text(
// // // // //                       "Founder of JLO studio, Graphic design, Web design, UI/UX Design and committed to Motion Graphic.\n\nLorem ipsum is simply dummy text of the printing and typesetting industry.",
// // // // //                     ),
// // // // //                     pw.SizedBox(height: 20),
// // // // //                     _pdfTitle("EXPERIENCE"),
// // // // //                     pw.Bullet(text: "UI/UX Designer (2000 - Present)"),
// // // // //                     pw.Bullet(text: "Web Designer (2000 - Present)"),
// // // // //                     pw.SizedBox(height: 20),
// // // // //                     _pdfTitle("INTEREST"),
// // // // //                     pw.Text("Animate  VideoGames  Movie  Drawing  Reading"),
// // // // //                   ],
// // // // //                 ),
// // // // //               ),

// // // // //               pw.SizedBox(width: 40),

// // // // //               // RIGHT SIDE
// // // // //               pw.Expanded(
// // // // //                 flex: 2,
// // // // //                 child: pw.Column(
// // // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // // //                   children: [
// // // // //                     _pdfTitle("CONTACT ME"),
// // // // //                     pw.Text("Mobile: +886-912-345-678"),
// // // // //                     pw.Text("e-mail: sunnyj7001@gmail.com"),
// // // // //                     pw.Text("Facebook: Joshua Luo"),
// // // // //                     pw.SizedBox(height: 20),
// // // // //                     _pdfTitle("SKILLS"),
// // // // //                     for (var s in skills) ...[
// // // // //                       pw.Text(s["title"]),
// // // // //                       pw.LinearProgressIndicator(
// // // // //                         value: s["level"],
// // // // //                         minHeight: 8,
// // // // //                         backgroundColor: PdfColors.grey300,
// // // // //                         valueColor: PdfColors.teal400,
// // // // //                       ),
// // // // //                       pw.SizedBox(height: 10),
// // // // //                     ],
// // // // //                     pw.SizedBox(height: 20),
// // // // //                     _pdfTitle("CAPABILITIES"),
// // // // //                     pw.Wrap(
// // // // //                       spacing: 10,
// // // // //                       runSpacing: 10,
// // // // //                       children: [
// // // // //                         for (var cap in capabilities) _pdfHexagonText(cap),
// // // // //                       ],
// // // // //                     ),
// // // // //                   ],
// // // // //                 ),
// // // // //               ),
// // // // //             ],
// // // // //           );
// // // // //         },
// // // // //       ),
// // // // //     );

// // // // //     await Printing.layoutPdf(
// // // // //       onLayout: (PdfPageFormat format) async => pdf.save(),
// // // // //     );
// // // // //   }

// // // // //   // ---------- PDF HELPERS ----------
// // // // //   pw.Widget _pdfTitle(String text) => pw.Padding(
// // // // //     padding: const pw.EdgeInsets.symmetric(vertical: 4),
// // // // //     child: pw.Text(
// // // // //       text,
// // // // //       style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
// // // // //     ),
// // // // //   );

// // // // //   pw.Widget _pdfHexagon(double size, PdfColor color) {
// // // // //     return pw.Container(
// // // // //       width: size,
// // // // //       height: size,
// // // // //       decoration: pw.BoxDecoration(color: color, shape: pw.BoxShape.circle),
// // // // //     );
// // // // //   }

// // // // //   pw.Widget _pdfHexagonText(String text) {
// // // // //     return pw.Container(
// // // // //       width: 80,
// // // // //       height: 70,
// // // // //       alignment: pw.Alignment.center,
// // // // //       decoration: pw.BoxDecoration(
// // // // //         color: PdfColors.teal400,
// // // // //         borderRadius: pw.BorderRadius.circular(12),
// // // // //       ),
// // // // //       child: pw.Text(
// // // // //         text,
// // // // //         style: pw.TextStyle(color: PdfColors.white, fontSize: 10),
// // // // //         textAlign: pw.TextAlign.center,
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   // ---------- UI HELPERS ----------
// // // // //   Widget _sectionTitle(String text) {
// // // // //     return Padding(
// // // // //       padding: const EdgeInsets.symmetric(vertical: 4.0),
// // // // //       child: Text(
// // // // //         text,
// // // // //         style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return Scaffold(
// // // // //       appBar: AppBar(
// // // // //         title: const Text("Resume"),
// // // // //         actions: [
// // // // //           IconButton(
// // // // //             onPressed: _printResume,
// // // // //             icon: const Icon(Icons.print, color: Colors.white),
// // // // //           ),
// // // // //         ],
// // // // //         backgroundColor: Colors.teal,
// // // // //       ),
// // // // //       body: Padding(
// // // // //         padding: const EdgeInsets.all(16.0),
// // // // //         child: Row(
// // // // //           crossAxisAlignment: CrossAxisAlignment.start,
// // // // //           children: [
// // // // //             // LEFT
// // // // //             Expanded(
// // // // //               flex: 2,
// // // // //               child: Column(
// // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // //                 children: [
// // // // //                   const _Hexagon(size: 80, color: Colors.teal),
// // // // //                   const SizedBox(height: 20),
// // // // //                   Text(
// // // // //                     name,
// // // // //                     style: const TextStyle(
// // // // //                       fontSize: 20,
// // // // //                       fontWeight: FontWeight.bold,
// // // // //                     ),
// // // // //                   ),
// // // // //                   Text(
// // // // //                     role,
// // // // //                     style: const TextStyle(fontSize: 14, color: Colors.teal),
// // // // //                   ),
// // // // //                   const SizedBox(height: 20),
// // // // //                   _sectionTitle("ABOUT ME"),
// // // // //                   const Text(
// // // // //                     "Founder of JLO studio, Graphic design, Web design, UI/UX Design and committed to Motion Graphic.\n\nLorem ipsum is simply dummy text of the printing and typesetting industry.",
// // // // //                   ),
// // // // //                   const SizedBox(height: 20),
// // // // //                   _sectionTitle("EXPERIENCE"),
// // // // //                   const ListTile(
// // // // //                     title: Text("UI/UX Designer (2000 - Present)"),
// // // // //                   ),
// // // // //                   const ListTile(title: Text("Web Designer (2000 - Present)")),
// // // // //                   const SizedBox(height: 20),
// // // // //                   _sectionTitle("INTEREST"),
// // // // //                   const Text("Animate  VideoGames  Movie  Drawing  Reading"),
// // // // //                 ],
// // // // //               ),
// // // // //             ),

// // // // //             const SizedBox(width: 40),

// // // // //             // RIGHT
// // // // //             Expanded(
// // // // //               flex: 2,
// // // // //               child: Column(
// // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // //                 children: [
// // // // //                   _sectionTitle("CONTACT ME"),
// // // // //                   const Text("Mobile: +886-912-345-678"),
// // // // //                   const Text("e-mail: sunnyj7001@gmail.com"),
// // // // //                   const Text("Facebook: Joshua Luo"),
// // // // //                   const SizedBox(height: 20),
// // // // //                   _sectionTitle("SKILLS"),
// // // // //                   for (var s in skills) ...[
// // // // //                     Text(s["title"]),
// // // // //                     LinearProgressIndicator(
// // // // //                       value: s["level"],
// // // // //                       minHeight: 8,
// // // // //                       backgroundColor: Colors.grey.shade300,
// // // // //                       color: Colors.teal,
// // // // //                     ),
// // // // //                     const SizedBox(height: 10),
// // // // //                   ],
// // // // //                   const SizedBox(height: 20),
// // // // //                   _sectionTitle("CAPABILITIES"),
// // // // //                   Wrap(
// // // // //                     spacing: 10,
// // // // //                     runSpacing: 10,
// // // // //                     children: [for (var cap in capabilities) _HexagonText(cap)],
// // // // //                   ),
// // // // //                 ],
// // // // //               ),
// // // // //             ),
// // // // //           ],
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }

// // // // // // ---------- UI Hexagon Widgets ----------
// // // // // class _Hexagon extends StatelessWidget {
// // // // //   final double size;
// // // // //   final Color color;
// // // // //   const _Hexagon({required this.size, required this.color});
// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return CustomPaint(size: Size(size, size), painter: _HexagonPainter(color));
// // // // //   }
// // // // // }

// // // // // class _HexagonPainter extends CustomPainter {
// // // // //   final Color color;
// // // // //   _HexagonPainter(this.color);

// // // // //   @override
// // // // //   void paint(Canvas canvas, Size size) {
// // // // //     final paint = Paint()..color = color;
// // // // //     final path = Path();
// // // // //     double w = size.width;
// // // // //     double h = size.height;
// // // // //     path.moveTo(w * 0.5, 0);
// // // // //     path.lineTo(w, h * 0.25);
// // // // //     path.lineTo(w, h * 0.75);
// // // // //     path.lineTo(w * 0.5, h);
// // // // //     path.lineTo(0, h * 0.75);
// // // // //     path.lineTo(0, h * 0.25);
// // // // //     path.close();
// // // // //     canvas.drawPath(path, paint);
// // // // //   }

// // // // //   @override
// // // // //   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// // // // // }

// // // // // class _HexagonText extends StatelessWidget {
// // // // //   final String text;
// // // // //   const _HexagonText(this.text);

// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return CustomPaint(
// // // // //       painter: _HexagonPainter(Colors.teal),
// // // // //       child: SizedBox(
// // // // //         width: 80,
// // // // //         height: 70,
// // // // //         child: Center(
// // // // //           child: Text(
// // // // //             text,
// // // // //             textAlign: TextAlign.center,
// // // // //             style: const TextStyle(color: Colors.white, fontSize: 10),
// // // // //           ),
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }

// // // // import 'dart:typed_data';
// // // // import 'package:flutter/material.dart';
// // // // import 'package:pdf/pdf.dart';
// // // // import 'package:pdf/widgets.dart' as pw;
// // // // import 'package:printing/printing.dart';

// // // // class Pdf3Screen extends StatelessWidget {
// // // //   final String name = "JOSHUA LUO";
// // // //   final String role = "Graphic Designer";

// // // //   final List<Map<String, dynamic>> skills = [
// // // //     {"title": "PhotoShop", "level": 0.7},
// // // //     {"title": "Illustrator", "level": 0.5},
// // // //     {"title": "HTML & CSS", "level": 0.6},
// // // //     {"title": "Sketch", "level": 0.8},
// // // //   ];

// // // //   final List<String> capabilities = [
// // // //     "WEB Design",
// // // //     "WEB Developer",
// // // //     "Graphic Design",
// // // //     "UI/UX",
// // // //   ];

// // // //   Future<void> _printResume() async {
// // // //     final pdf = pw.Document();

// // // //     pdf.addPage(
// // // //       pw.Page(
// // // //         margin: pw.EdgeInsets.all(32),
// // // //         pageFormat: PdfPageFormat.a4,
// // // //         build: (pw.Context context) {
// // // //           return pw.Row(
// // // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // //             children: [
// // // //               // LEFT SIDE
// // // //               pw.Expanded(
// // // //                 flex: 2,
// // // //                 child: pw.Column(
// // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // //                   children: [
// // // //                     _pdfHexagon(80, PdfColors.teal400),
// // // //                     pw.SizedBox(height: 20),
// // // //                     pw.Text(
// // // //                       name,
// // // //                       style: pw.TextStyle(
// // // //                         fontSize: 20,
// // // //                         fontWeight: pw.FontWeight.bold,
// // // //                       ),
// // // //                     ),
// // // //                     pw.Text(
// // // //                       role,
// // // //                       style: pw.TextStyle(
// // // //                         fontSize: 14,
// // // //                         color: PdfColors.teal600,
// // // //                       ),
// // // //                     ),
// // // //                     pw.SizedBox(height: 20),
// // // //                     _pdfTitle("ABOUT ME"),
// // // //                     pw.Text(
// // // //                       "Founder of JLO studio, Graphic design, Web design, UI/UX Design and committed to Motion Graphic.\n\nLorem ipsum is simply dummy text of the printing and typesetting industry.",
// // // //                     ),
// // // //                     pw.SizedBox(height: 20),
// // // //                     _pdfTitle("EXPERIENCE"),
// // // //                     pw.Bullet(text: "UI/UX Designer (2000 - Present)"),
// // // //                     pw.Bullet(text: "Web Designer (2000 - Present)"),
// // // //                     pw.SizedBox(height: 20),
// // // //                     _pdfTitle("INTEREST"),
// // // //                     pw.Text("Animate  VideoGames  Movie  Drawing  Reading"),
// // // //                   ],
// // // //                 ),
// // // //               ),

// // // //               pw.SizedBox(width: 40),

// // // //               // RIGHT SIDE
// // // //               pw.Expanded(
// // // //                 flex: 2,
// // // //                 child: pw.Column(
// // // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // // //                   children: [
// // // //                     _pdfTitle("CONTACT ME"),
// // // //                     pw.Text("Mobile: +886-912-345-678"),
// // // //                     pw.Text("e-mail: sunnyj7001@gmail.com"),
// // // //                     pw.Text("Facebook: Joshua Luo"),
// // // //                     pw.SizedBox(height: 20),
// // // //                     _pdfTitle("SKILLS"),
// // // //                     for (var s in skills) ...[
// // // //                       pw.Text(s["title"]),
// // // //                       pw.LinearProgressIndicator(
// // // //                         value: s["level"],
// // // //                         minHeight: 8,
// // // //                         backgroundColor: PdfColors.grey300,
// // // //                         valueColor: PdfColors.teal400,
// // // //                       ),
// // // //                       pw.SizedBox(height: 10),
// // // //                     ],
// // // //                     pw.SizedBox(height: 20),
// // // //                     _pdfTitle("CAPABILITIES"),
// // // //                     pw.Wrap(
// // // //                       spacing: 10,
// // // //                       runSpacing: 10,
// // // //                       children: [
// // // //                         for (var cap in capabilities) _pdfHexagonText(cap),
// // // //                       ],
// // // //                     ),
// // // //                   ],
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           );
// // // //         },
// // // //       ),
// // // //     );

// // // //     await Printing.layoutPdf(
// // // //       onLayout: (PdfPageFormat format) async => pdf.save(),
// // // //     );
// // // //   }

// // // //   // ---------- PDF HELPERS ----------
// // // //   pw.Widget _pdfTitle(String text) => pw.Padding(
// // // //     padding: pw.EdgeInsets.symmetric(vertical: 4),
// // // //     child: pw.Text(
// // // //       text,
// // // //       style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
// // // //     ),
// // // //   );

// // // //   pw.Widget _pdfHexagon(double size, PdfColor color) {
// // // //     return pw.Container(
// // // //       transform: Matrix4.identity(),
// // // //       width: size,
// // // //       height: size,
// // // //       decoration: pw.BoxDecoration(color: color),
// // // //     );
// // // //   }

// // // //   pw.Widget _pdfHexagonText(String text) {
// // // //     return pw.Container(
// // // //       width: 80,
// // // //       height: 70,
// // // //       alignment: pw.Alignment.center,
// // // //       decoration: pw.BoxDecoration(
// // // //         color: PdfColors.teal400,
// // // //         borderRadius: pw.BorderRadius.circular(12),
// // // //       ),
// // // //       child: pw.Text(
// // // //         text,
// // // //         style: pw.TextStyle(color: PdfColors.white, fontSize: 10),
// // // //         textAlign: pw.TextAlign.center,
// // // //       ),
// // // //     );
// // // //   }

// // // //   // ---------- UI HELPERS ----------
// // // //   Widget _sectionTitle(String text) {
// // // //     return Padding(
// // // //       padding: const EdgeInsets.symmetric(vertical: 4.0),
// // // //       child: Text(
// // // //         text,
// // // //         style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
// // // //       ),
// // // //     );
// // // //   }

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       appBar: AppBar(
// // // //         title: const Text("Resume"),
// // // //         actions: [
// // // //           IconButton(
// // // //             onPressed: _printResume,
// // // //             icon: const Icon(Icons.print, color: Colors.white),
// // // //           ),
// // // //         ],
// // // //         backgroundColor: Colors.teal,
// // // //       ),
// // // //       body: Padding(
// // // //         padding: const EdgeInsets.all(16.0),
// // // //         child: Row(
// // // //           crossAxisAlignment: CrossAxisAlignment.start,
// // // //           children: [
// // // //             // LEFT
// // // //             Expanded(
// // // //               flex: 2,
// // // //               child: Column(
// // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // //                 children: [
// // // //                   _Hexagon(size: 80, color: Colors.teal), // 🔥 const hata diya
// // // //                   const SizedBox(height: 20),
// // // //                   Text(
// // // //                     name,
// // // //                     style: const TextStyle(
// // // //                       fontSize: 20,
// // // //                       fontWeight: FontWeight.bold,
// // // //                     ),
// // // //                   ),
// // // //                   Text(
// // // //                     role,
// // // //                     style: const TextStyle(fontSize: 14, color: Colors.teal),
// // // //                   ),
// // // //                   const SizedBox(height: 20),
// // // //                   _sectionTitle("ABOUT ME"),
// // // //                   const Text(
// // // //                     "Founder of JLO studio, Graphic design, Web design, UI/UX Design and committed to Motion Graphic.\n\nLorem ipsum is simply dummy text of the printing and typesetting industry.",
// // // //                   ),
// // // //                   const SizedBox(height: 20),
// // // //                   _sectionTitle("EXPERIENCE"),
// // // //                   const ListTile(
// // // //                     title: Text("UI/UX Designer (2000 - Present)"),
// // // //                   ),
// // // //                   const ListTile(title: Text("Web Designer (2000 - Present)")),
// // // //                   const SizedBox(height: 20),
// // // //                   _sectionTitle("INTEREST"),
// // // //                   const Text("Animate  VideoGames  Movie  Drawing  Reading"),
// // // //                 ],
// // // //               ),
// // // //             ),

// // // //             const SizedBox(width: 40),

// // // //             // RIGHT
// // // //             Expanded(
// // // //               flex: 2,
// // // //               child: Column(
// // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // //                 children: [
// // // //                   _sectionTitle("CONTACT ME"),
// // // //                   const Text("Mobile: +886-912-345-678"),
// // // //                   const Text("e-mail: sunnyj7001@gmail.com"),
// // // //                   const Text("Facebook: Joshua Luo"),
// // // //                   const SizedBox(height: 20),
// // // //                   _sectionTitle("SKILLS"),
// // // //                   for (var s in skills) ...[
// // // //                     Text(s["title"]),
// // // //                     LinearProgressIndicator(
// // // //                       value: s["level"],
// // // //                       minHeight: 8,
// // // //                       backgroundColor: Colors.grey.shade300,
// // // //                       color: Colors.teal,
// // // //                     ),
// // // //                     const SizedBox(height: 10),
// // // //                   ],
// // // //                   const SizedBox(height: 20),
// // // //                   _sectionTitle("CAPABILITIES"),
// // // //                   Wrap(
// // // //                     spacing: 10,
// // // //                     runSpacing: 10,
// // // //                     children: [for (var cap in capabilities) _HexagonText(cap)],
// // // //                   ),
// // // //                 ],
// // // //               ),
// // // //             ),
// // // //           ],
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }

// // // // // ---------- UI Hexagon Widgets ----------
// // // // class _Hexagon extends StatelessWidget {
// // // //   final double size;
// // // //   final Color color;
// // // //   const _Hexagon({
// // // //     required this.size,
// // // //     required this.color,
// // // //   }); // ✅ const allowed here

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return CustomPaint(size: Size(size, size), painter: _HexagonPainter(color));
// // // //   }
// // // // }

// // // // class _HexagonPainter extends CustomPainter {
// // // //   final Color color;
// // // //   _HexagonPainter(this.color);

// // // //   @override
// // // //   void paint(Canvas canvas, Size size) {
// // // //     final paint = Paint()..color = color;
// // // //     final path = Path();
// // // //     double w = size.width;
// // // //     double h = size.height;
// // // //     path.moveTo(w * 0.5, 0);
// // // //     path.lineTo(w, h * 0.25);
// // // //     path.lineTo(w, h * 0.75);
// // // //     path.lineTo(w * 0.5, h);
// // // //     path.lineTo(0, h * 0.75);
// // // //     path.lineTo(0, h * 0.25);
// // // //     path.close();
// // // //     canvas.drawPath(path, paint);
// // // //   }

// // // //   @override
// // // //   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// // // // }

// // // // class _HexagonText extends StatelessWidget {
// // // //   final String text;
// // // //   const _HexagonText(this.text); // ✅ const allowed here

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return CustomPaint(
// // // //       painter: _HexagonPainter(Colors.teal),
// // // //       child: SizedBox(
// // // //         width: 80,
// // // //         height: 70,
// // // //         child: Center(
// // // //           child: Text(
// // // //             text,
// // // //             textAlign: TextAlign.center,
// // // //             style: const TextStyle(color: Colors.white, fontSize: 10),
// // // //           ),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }

// // // import 'dart:typed_data';
// // // import 'package:flutter/material.dart';
// // // import 'package:pdf/pdf.dart';
// // // import 'package:pdf/widgets.dart' as pw;
// // // import 'package:printing/printing.dart';

// // // class Pdf3Screen extends StatelessWidget {
// // //   final String name = "JOSHUA LUO";
// // //   final String role = "Graphic Designer";

// // //   final List<Map<String, dynamic>> skills = [
// // //     {"title": "PhotoShop", "level": 0.7},
// // //     {"title": "Illustrator", "level": 0.5},
// // //     {"title": "HTML & CSS", "level": 0.6},
// // //     {"title": "Sketch", "level": 0.8},
// // //   ];

// // //   final List<String> capabilities = [
// // //     "WEB Design",
// // //     "WEB Developer",
// // //     "Graphic Design",
// // //     "UI/UX",
// // //   ];

// // //   Future<void> _printResume() async {
// // //     final pdf = pw.Document();

// // //     pdf.addPage(
// // //       pw.MultiPage(
// // //         margin: pw.EdgeInsets.all(32),
// // //         pageFormat: PdfPageFormat.a4,
// // //         build: (pw.Context context) => [
// // //           pw.Row(
// // //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// // //             children: [
// // //               // LEFT SIDE
// // //               pw.Expanded(
// // //                 flex: 2,
// // //                 child: pw.Column(
// // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // //                   children: [
// // //                     _pdfHexagon(80, PdfColors.teal400),
// // //                     pw.SizedBox(height: 20),
// // //                     pw.Text(
// // //                       name,
// // //                       style: pw.TextStyle(
// // //                         fontSize: 20,
// // //                         fontWeight: pw.FontWeight.bold,
// // //                       ),
// // //                     ),
// // //                     pw.Text(
// // //                       role,
// // //                       style: pw.TextStyle(
// // //                         fontSize: 14,
// // //                         color: PdfColors.teal600,
// // //                       ),
// // //                     ),
// // //                     pw.SizedBox(height: 20),
// // //                     _pdfTitle("ABOUT ME"),
// // //                     pw.Text(
// // //                       "Founder of JLO studio, Graphic design, Web design, UI/UX Design and committed to Motion Graphic.\n\nLorem ipsum is simply dummy text of the printing and typesetting industry.",
// // //                     ),
// // //                     pw.SizedBox(height: 20),
// // //                     _pdfTitle("EXPERIENCE"),
// // //                     pw.Bullet(text: "UI/UX Designer (2000 - Present)"),
// // //                     pw.Bullet(text: "Web Designer (2000 - Present)"),
// // //                     pw.SizedBox(height: 20),
// // //                     _pdfTitle("INTEREST"),
// // //                     pw.Text("Animate  VideoGames  Movie  Drawing  Reading"),
// // //                   ],
// // //                 ),
// // //               ),

// // //               pw.SizedBox(width: 40),

// // //               // RIGHT SIDE
// // //               pw.Expanded(
// // //                 flex: 2,
// // //                 child: pw.Column(
// // //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// // //                   children: [
// // //                     _pdfTitle("CONTACT ME"),
// // //                     pw.Text("Mobile: +886-912-345-678"),
// // //                     pw.Text("e-mail: sunnyj7001@gmail.com"),
// // //                     pw.Text("Facebook: Joshua Luo"),
// // //                     pw.SizedBox(height: 20),
// // //                     _pdfTitle("SKILLS"),
// // //                     for (var s in skills) ...[
// // //                       pw.Text(s["title"]),
// // //                       pw.LinearProgressIndicator(
// // //                         value: s["level"],
// // //                         minHeight: 8,
// // //                         backgroundColor: PdfColors.grey300,
// // //                         valueColor: PdfColors.teal400,
// // //                       ),
// // //                       pw.SizedBox(height: 10),
// // //                     ],
// // //                     pw.SizedBox(height: 20),
// // //                     _pdfTitle("CAPABILITIES"),
// // //                     pw.Wrap(
// // //                       spacing: 10,
// // //                       runSpacing: 10,
// // //                       children: [
// // //                         for (var cap in capabilities) _pdfHexagonText(cap),
// // //                       ],
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ],
// // //       ),
// // //     );

// // //     await Printing.layoutPdf(
// // //       onLayout: (PdfPageFormat format) async => pdf.save(),
// // //     );
// // //   }

// // //   // ---------- PDF HELPERS ----------
// // //   pw.Widget _pdfTitle(String text) => pw.Padding(
// // //     padding: pw.EdgeInsets.symmetric(vertical: 4),
// // //     child: pw.Text(
// // //       text,
// // //       style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
// // //     ),
// // //   );

// // //   pw.Widget _pdfHexagon(double size, PdfColor color) {
// // //     return pw.CustomPaint(
// // //       size: PdfPoint(size, size),
// // //       painter: (pw.Context context, PdfGraphics canvas, PdfPoint sz) {
// // //         final path = PdfPath();
// // //         final w = sz.x;
// // //         final h = sz.y;

// // //         path.moveTo(w * 0.5, 0);
// // //         path.lineTo(w, h * 0.25);
// // //         path.lineTo(w, h * 0.75);
// // //         path.lineTo(w * 0.5, h);
// // //         path.lineTo(0, h * 0.75);
// // //         path.lineTo(0, h * 0.25);
// // //         path.close();

// // //         canvas.setFillColor(color);
// // //         canvas.drawPath(path);
// // //         canvas.fillPath();
// // //       },
// // //     );
// // //   }

// // //   pw.Widget _pdfHexagonText(String text) {
// // //     return pw.Stack(
// // //       alignment: pw.Alignment.center,
// // //       children: [
// // //         _pdfHexagon(80, PdfColors.teal400),
// // //         pw.Center(
// // //           child: pw.Text(
// // //             text,
// // //             style: pw.TextStyle(
// // //               color: PdfColors.white,
// // //               fontSize: 10,
// // //               fontWeight: pw.FontWeight.bold,
// // //             ),
// // //             textAlign: pw.TextAlign.center,
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   // ---------- UI HELPERS ----------
// // //   Widget _sectionTitle(String text) {
// // //     return Padding(
// // //       padding: EdgeInsets.symmetric(vertical: 4.0),
// // //       child: Text(
// // //         text,
// // //         style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
// // //       ),
// // //     );
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       appBar: AppBar(
// // //         title: Text("Resume"),
// // //         actions: [
// // //           IconButton(
// // //             onPressed: _printResume,
// // //             icon: Icon(Icons.print, color: Colors.white),
// // //           ),
// // //         ],
// // //         backgroundColor: Colors.teal,
// // //       ),
// // //       body: Padding(
// // //         padding: EdgeInsets.all(16.0),
// // //         child: Row(
// // //           crossAxisAlignment: CrossAxisAlignment.start,
// // //           children: [
// // //             // LEFT
// // //             Expanded(
// // //               flex: 2,
// // //               child: Column(
// // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // //                 children: [
// // //                   _Hexagon(size: 80, color: Colors.teal),
// // //                   SizedBox(height: 20),
// // //                   Text(
// // //                     name,
// // //                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
// // //                   ),
// // //                   Text(
// // //                     role,
// // //                     style: TextStyle(fontSize: 14, color: Colors.teal),
// // //                   ),
// // //                   SizedBox(height: 20),
// // //                   _sectionTitle("ABOUT ME"),
// // //                   Text(
// // //                     "Founder of JLO studio, Graphic design, Web design, UI/UX Design and committed to Motion Graphic.\n\nLorem ipsum is simply dummy text of the printing and typesetting industry.",
// // //                   ),
// // //                   SizedBox(height: 20),
// // //                   _sectionTitle("EXPERIENCE"),
// // //                   ListTile(title: Text("UI/UX Designer (2000 - Present)")),
// // //                   ListTile(title: Text("Web Designer (2000 - Present)")),
// // //                   SizedBox(height: 20),
// // //                   _sectionTitle("INTEREST"),
// // //                   Text("Animate  VideoGames  Movie  Drawing  Reading"),
// // //                 ],
// // //               ),
// // //             ),

// // //             SizedBox(width: 40),

// // //             // RIGHT
// // //             Expanded(
// // //               flex: 2,
// // //               child: Column(
// // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // //                 children: [
// // //                   _sectionTitle("CONTACT ME"),
// // //                   Text("Mobile: +886-912-345-678"),
// // //                   Text("e-mail: sunnyj7001@gmail.com"),
// // //                   Text("Facebook: Joshua Luo"),
// // //                   SizedBox(height: 20),
// // //                   _sectionTitle("SKILLS"),
// // //                   for (var s in skills) ...[
// // //                     Text(s["title"]),
// // //                     LinearProgressIndicator(
// // //                       value: s["level"],
// // //                       minHeight: 8,
// // //                       backgroundColor: Colors.grey.shade300,
// // //                       color: Colors.teal,
// // //                     ),
// // //                     SizedBox(height: 10),
// // //                   ],
// // //                   SizedBox(height: 20),
// // //                   _sectionTitle("CAPABILITIES"),
// // //                   Wrap(
// // //                     spacing: 10,
// // //                     runSpacing: 10,
// // //                     children: [for (var cap in capabilities) _HexagonText(cap)],
// // //                   ),
// // //                 ],
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // // // ---------- UI Hexagon Widgets ----------
// // // class _Hexagon extends StatelessWidget {
// // //   final double size;
// // //   final Color color;
// // //   _Hexagon({required this.size, required this.color});
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return CustomPaint(size: Size(size, size), painter: _HexagonPainter(color));
// // //   }
// // // }

// // // class _HexagonPainter extends CustomPainter {
// // //   final Color color;
// // //   _HexagonPainter(this.color);

// // //   @override
// // //   void paint(Canvas canvas, Size size) {
// // //     final paint = Paint()..color = color;
// // //     final path = Path();
// // //     double w = size.width;
// // //     double h = size.height;
// // //     path.moveTo(w * 0.5, 0);
// // //     path.lineTo(w, h * 0.25);
// // //     path.lineTo(w, h * 0.75);
// // //     path.lineTo(w * 0.5, h);
// // //     path.lineTo(0, h * 0.75);
// // //     path.lineTo(0, h * 0.25);
// // //     path.close();
// // //     canvas.drawPath(path, paint);
// // //   }

// // //   @override
// // //   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// // // }

// // // class _HexagonText extends StatelessWidget {
// // //   final String text;
// // //   _HexagonText(this.text);

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return CustomPaint(
// // //       painter: _HexagonPainter(Colors.teal),
// // //       child: SizedBox(
// // //         width: 80,
// // //         height: 70,
// // //         child: Center(
// // //           child: Text(
// // //             text,
// // //             textAlign: TextAlign.center,
// // //             style: TextStyle(color: Colors.white, fontSize: 10),
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // import 'dart:typed_data';
// // import 'package:flutter/material.dart';
// // import 'package:pdf/pdf.dart';
// // import 'package:pdf/widgets.dart' as pw;
// // import 'package:printing/printing.dart';

// // class Pdf3Screen extends StatelessWidget {
// //   final String name = "JOSHUA LUO";
// //   final String role = "Graphic Designer";

// //   final List<Map<String, dynamic>> skills = [
// //     {"title": "PhotoShop", "level": 0.7},
// //     {"title": "Illustrator", "level": 0.5},
// //     {"title": "HTML & CSS", "level": 0.6},
// //     {"title": "Sketch", "level": 0.8},
// //   ];

// //   final List<String> capabilities = [
// //     "WEB Design",
// //     "WEB Developer",
// //     "Graphic Design",
// //     "UI/UX",
// //   ];

// //   // 🔹 PRINT / PDF GENERATOR
// //   Future<void> _printResume() async {
// //     final pdf = pw.Document();

// //     // -------- Page 1 --------
// //     pdf.addPage(
// //       pw.Page(
// //         margin: const pw.EdgeInsets.all(32),
// //         pageFormat: PdfPageFormat.a4,
// //         build: (pw.Context context) {
// //           return _buildPdfLayout();
// //         },
// //       ),
// //     );

// //     // -------- Page 2 (extra content demo) --------
// //     pdf.addPage(
// //       pw.Page(
// //         margin: const pw.EdgeInsets.all(32),
// //         pageFormat: PdfPageFormat.a4,
// //         build: (pw.Context context) {
// //           return pw.Center(
// //             child: pw.Text(
// //               "Page 2 - Extra Content",
// //               style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold),
// //             ),
// //           );
// //         },
// //       ),
// //     );

// //     await Printing.layoutPdf(
// //       onLayout: (PdfPageFormat format) async => pdf.save(),
// //     );
// //   }

// //   // ========== PDF LAYOUT ==========
// //   pw.Widget _buildPdfLayout() {
// //     return pw.Row(
// //       crossAxisAlignment: pw.CrossAxisAlignment.start,
// //       children: [
// //         // LEFT SIDE
// //         pw.Expanded(
// //           flex: 2,
// //           child: pw.Column(
// //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// //             children: [
// //               _pdfHexagon(80, PdfColors.teal400),
// //               pw.SizedBox(height: 20),
// //               pw.Text(
// //                 name,
// //                 style: pw.TextStyle(
// //                   fontSize: 20,
// //                   fontWeight: pw.FontWeight.bold,
// //                 ),
// //               ),
// //               pw.Text(
// //                 role,
// //                 style: pw.TextStyle(fontSize: 14, color: PdfColors.teal600),
// //               ),
// //               pw.SizedBox(height: 20),
// //               _pdfTitle("ABOUT ME"),
// //               pw.Text(
// //                 "Founder of JLO studio, Graphic design, Web design, UI/UX Design and committed to Motion Graphic.\n\nLorem ipsum is simply dummy text of the printing and typesetting industry.",
// //               ),
// //               pw.SizedBox(height: 20),
// //               _pdfTitle("EXPERIENCE"),
// //               pw.Bullet(text: "UI/UX Designer (2000 - Present)"),
// //               pw.Bullet(text: "Web Designer (2000 - Present)"),
// //               pw.SizedBox(height: 20),
// //               _pdfTitle("INTEREST"),
// //               pw.Text("Animate  VideoGames  Movie  Drawing  Reading"),
// //             ],
// //           ),
// //         ),

// //         pw.SizedBox(width: 40),

// //         // RIGHT SIDE
// //         pw.Expanded(
// //           flex: 2,
// //           child: pw.Column(
// //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// //             children: [
// //               _pdfTitle("CONTACT ME"),
// //               pw.Text("Mobile: +886-912-345-678"),
// //               pw.Text("e-mail: sunnyj7001@gmail.com"),
// //               pw.Text("Facebook: Joshua Luo"),
// //               pw.SizedBox(height: 20),
// //               _pdfTitle("SKILLS"),
// //               for (var s in skills) ...[
// //                 pw.Text(s["title"]),
// //                 pw.LinearProgressIndicator(
// //                   value: s["level"],
// //                   minHeight: 8,
// //                   backgroundColor: PdfColors.grey300,
// //                   valueColor: PdfColors.teal400,
// //                 ),
// //                 pw.SizedBox(height: 10),
// //               ],
// //               pw.SizedBox(height: 20),
// //               _pdfTitle("CAPABILITIES"),
// //               pw.Wrap(
// //                 spacing: 10,
// //                 runSpacing: 10,
// //                 children: [for (var cap in capabilities) _pdfHexagonText(cap)],
// //               ),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   // ---------- PDF HELPERS ----------
// //   pw.Widget _pdfTitle(String text) => pw.Padding(
// //     padding: const pw.EdgeInsets.symmetric(vertical: 4),
// //     child: pw.Text(
// //       text,
// //       style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
// //     ),
// //   );

// //   // 🔹 PDF HEXAGON SHAPE
// //   pw.Widget _pdfHexagon(double size, PdfColor color) {
// //     return pw.CustomPaint(
// //       size: PdfPoint(size, size),
// //       painter: PdfHexagonPainter(color),
// //     );
// //   }

// //   pw.Widget _pdfHexagonText(String text) {
// //     return pw.Stack(
// //       alignment: pw.Alignment.center,
// //       children: [
// //         _pdfHexagon(80, PdfColors.teal400),
// //         pw.Center(
// //           child: pw.Text(
// //             text,
// //             style: pw.TextStyle(
// //               color: PdfColors.white,
// //               fontSize: 10,
// //               fontWeight: pw.FontWeight.bold,
// //             ),
// //             textAlign: pw.TextAlign.center,
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   // ---------- UI HELPERS ----------
// //   Widget _sectionTitle(String text) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 4.0),
// //       child: Text(
// //         text,
// //         style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
// //       ),
// //     );
// //   }

// //   // ---------- UI ----------
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("Resume"),
// //         actions: [
// //           IconButton(
// //             onPressed: _printResume,
// //             icon: const Icon(Icons.print, color: Colors.white),
// //           ),
// //         ],
// //         backgroundColor: Colors.teal,
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16.0),
// //         child: Row(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             // LEFT
// //             Expanded(
// //               flex: 2,
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   _Hexagon(size: 80, color: Colors.teal),
// //                   const SizedBox(height: 20),
// //                   Text(
// //                     name,
// //                     style: const TextStyle(
// //                       fontSize: 20,
// //                       fontWeight: FontWeight.bold,
// //                     ),
// //                   ),
// //                   Text(
// //                     role,
// //                     style: const TextStyle(fontSize: 14, color: Colors.teal),
// //                   ),
// //                   const SizedBox(height: 20),
// //                   _sectionTitle("ABOUT ME"),
// //                   const Text(
// //                     "Founder of JLO studio, Graphic design, Web design, UI/UX Design and committed to Motion Graphic.\n\nLorem ipsum is simply dummy text of the printing and typesetting industry.",
// //                   ),
// //                   const SizedBox(height: 20),
// //                   _sectionTitle("EXPERIENCE"),
// //                   const ListTile(
// //                     title: Text("UI/UX Designer (2000 - Present)"),
// //                   ),
// //                   const ListTile(title: Text("Web Designer (2000 - Present)")),
// //                   const SizedBox(height: 20),
// //                   _sectionTitle("INTEREST"),
// //                   const Text("Animate  VideoGames  Movie  Drawing  Reading"),
// //                 ],
// //               ),
// //             ),

// //             const SizedBox(width: 40),

// //             // RIGHT
// //             Expanded(
// //               flex: 2,
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   _sectionTitle("CONTACT ME"),
// //                   const Text("Mobile: +886-912-345-678"),
// //                   const Text("e-mail: sunnyj7001@gmail.com"),
// //                   const Text("Facebook: Joshua Luo"),
// //                   const SizedBox(height: 20),
// //                   _sectionTitle("SKILLS"),
// //                   for (var s in skills) ...[
// //                     Text(s["title"]),
// //                     LinearProgressIndicator(
// //                       value: s["level"],
// //                       minHeight: 8,
// //                       backgroundColor: Colors.grey.shade300,
// //                       color: Colors.teal,
// //                     ),
// //                     const SizedBox(height: 10),
// //                   ],
// //                   const SizedBox(height: 20),
// //                   _sectionTitle("CAPABILITIES"),
// //                   Wrap(
// //                     spacing: 10,
// //                     runSpacing: 10,
// //                     children: [for (var cap in capabilities) _HexagonText(cap)],
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ---------- UI Hexagon ----------
// // class _Hexagon extends StatelessWidget {
// //   final double size;
// //   final Color color;
// //   const _Hexagon({required this.size, required this.color});
// //   @override
// //   Widget build(BuildContext context) {
// //     return CustomPaint(size: Size(size, size), painter: _HexagonPainter(color));
// //   }
// // }

// // class _HexagonPainter extends CustomPainter {
// //   final Color color;
// //   _HexagonPainter(this.color);

// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     final paint = Paint()..color = color;
// //     final path = Path();
// //     double w = size.width;
// //     double h = size.height;
// //     path.moveTo(w * 0.5, 0);
// //     path.lineTo(w, h * 0.25);
// //     path.lineTo(w, h * 0.75);
// //     path.lineTo(w * 0.5, h);
// //     path.lineTo(0, h * 0.75);
// //     path.lineTo(0, h * 0.25);
// //     path.close();
// //     canvas.drawPath(path, paint);
// //   }

// //   @override
// //   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// // }

// // class _HexagonText extends StatelessWidget {
// //   final String text;
// //   const _HexagonText(this.text);

// //   @override
// //   Widget build(BuildContext context) {
// //     return CustomPaint(
// //       painter: _HexagonPainter(Colors.teal),
// //       child: SizedBox(
// //         width: 80,
// //         height: 70,
// //         child: Center(
// //           child: Text(
// //             text,
// //             textAlign: TextAlign.center,
// //             style: const TextStyle(color: Colors.white, fontSize: 10),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ---------- PDF Hexagon Painter ----------
// // class PdfHexagonPainter extends pw.CustomPainter {
// //   final PdfColor color;
// //   PdfHexagonPainter(this.color);

// //   @override
// //   void paint(pw.Context context, PdfGraphics canvas, PdfPoint size) {
// //     final path = PdfPath();
// //     final w = size.x;
// //     final h = size.y;

// //     path.moveTo(w * 0.5, 0);
// //     path.lineTo(w, h * 0.25);
// //     path.lineTo(w, h * 0.75);
// //     path.lineTo(w * 0.5, h);
// //     path.lineTo(0, h * 0.75);
// //     path.lineTo(0, h * 0.25);
// //     path.close();

// //     canvas.setFillColor(color);
// //     canvas.drawPath(path);
// //     canvas.fillPath();
// //   }
// // }

// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';

// class Pdf3Screen extends StatelessWidget {
//   const Pdf3Screen({super.key});

//   // 🔹 Function to generate the PDF
//   Future<Uint8List> _generatePdf() async {
//     final pdf = pw.Document();

//     // 🔹 Page 1
//     pdf.addPage(
//       pw.Page(
//         build: (context) {
//           return pw.Column(
//             children: [
//               pw.Text(
//                 "My CV (Page 1)",
//                 style: pw.TextStyle(
//                   fontSize: 20,
//                   fontWeight: pw.FontWeight.bold,
//                 ),
//               ),

//               pw.SizedBox(height: 20),

//               // Hexagon with text
//               _pdfHexagonText("SKILL 1"),
//               pw.SizedBox(height: 20),
//               _pdfHexagonText("SKILL 2"),
//               pw.SizedBox(height: 20),
//               _pdfHexagonText("SKILL 3"),
//             ],
//           );
//         },
//       ),
//     );

//     // 🔹 Page 2
//     pdf.addPage(
//       pw.Page(
//         build: (context) {
//           return pw.Center(
//             child: pw.Text(
//               "This is Page 2",
//               style: pw.TextStyle(
//                 fontSize: 22,
//                 color: PdfColors.blue,
//                 fontWeight: pw.FontWeight.bold,
//               ),
//             ),
//           );
//         },
//       ),
//     );

//     return pdf.save();
//   }

//   // ✅ Hexagon Drawer for PDF
//   pw.Widget _pdfHexagon(double size, PdfColor color) {
//     return pw.CustomPaint(
//       size: PdfPoint(size, size),
//       painter: (PdfGraphics canvas, PdfPoint sz) {
//         final w = sz.x;
//         final h = sz.y;

//         canvas.moveTo(w * 0.5, 0);
//         canvas.lineTo(w, h * 0.25);
//         canvas.lineTo(w, h * 0.75);
//         canvas.lineTo(w * 0.5, h);
//         canvas.lineTo(0, h * 0.75);
//         canvas.lineTo(0, h * 0.25);
//         canvas.closePath();

//         canvas.setFillColor(color);
//         canvas.fillPath();
//       },
//     );
//   }

//   // ✅ Hexagon with text inside (for PDF)
//   pw.Widget _pdfHexagonText(String text) {
//     return pw.Stack(
//       alignment: pw.Alignment.center,
//       children: [
//         _pdfHexagon(80, PdfColors.teal400),
//         pw.Center(
//           child: pw.Text(
//             text,
//             style: pw.TextStyle(
//               color: PdfColors.white,
//               fontSize: 10,
//               fontWeight: pw.FontWeight.bold,
//             ),
//             textAlign: pw.TextAlign.center,
//           ),
//         ),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("PDF Hexagon Demo")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // 🔹 Hexagon on Flutter UI (using ClipPath)
//             const Text("Flutter UI Hexagon:"),
//             const SizedBox(height: 20),
//             ClipPath(
//               clipper: HexagonClipper(),
//               child: Container(
//                 width: 100,
//                 height: 100,
//                 color: Colors.teal,
//                 alignment: Alignment.center,
//                 child: const Text(
//                   "SKILL",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 40),

//             ElevatedButton(
//               onPressed: () async {
//                 final pdfBytes = await _generatePdf();
//                 await Printing.layoutPdf(onLayout: (format) async => pdfBytes);
//               },
//               child: const Text("Print PDF"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // 🔹 Flutter UI Hexagon Clipper
// class HexagonClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     final path = Path();
//     final w = size.width;
//     final h = size.height;

//     path.moveTo(w * 0.5, 0);
//     path.lineTo(w, h * 0.25);
//     path.lineTo(w, h * 0.75);
//     path.lineTo(w * 0.5, h);
//     path.lineTo(0, h * 0.75);
//     path.lineTo(0, h * 0.25);
//     path.close();

//     return path;
//   }

//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// }

import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Pdf3Screen extends StatelessWidget {
  const Pdf3Screen({super.key});

  // 🔹 Generate PDF
  Future<Uint8List> _generatePdf() async {
    final pdf = pw.Document();

    // 🔹 Page 1
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            mainAxisAlignment: pw.MainAxisAlignment.start,
            children: [
              pw.Row(
                children: [
                  pw.Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    children: [_pdfHexagonText("")],
                  ),
                  pw.SizedBox(width: 20),
                  pw.Column(
                    mainAxisAlignment: pw.MainAxisAlignment.start,
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        "JOSHUA LUO",
                        style: pw.TextStyle(
                          fontSize: 30,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.Text(
                        "Graphic Designer",
                        style: pw.TextStyle(
                          fontSize: 15,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColor.fromHex("#93DCE2"),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              pw.SizedBox(width: 50),
              pw.Column(
                children: [
                  pw.Text(
                    "ABOUT ME",
                    style: pw.TextStyle(
                      fontSize: 25,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.teal,
                    ),
                  ),
                  pw.SizedBox(height: 20),
                ],
              ),

              //   pw.Wrap(
              //     spacing: 20,
              //     runSpacing: 20,
              //     children: [
              //       _pdfHexagonText("Web Design"),
              //       _pdfHexagonText("Web Developer"),
              //       _pdfHexagonText("Graphic Design"),
              //       _pdfHexagonText("UI/Ux"),
              //     ],
              //   ),
            ],
          );
        },
      ),
    );

    // 🔹 Page 2
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (context) {
          return pw.Center(
            child: pw.Text(
              "This is Page 2",
              style: pw.TextStyle(
                fontSize: 20,
                color: PdfColors.blue,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          );
        },
      ),
    );

    return pdf.save();
  }

  // ✅ Hexagon shape for PDF
  pw.Widget _pdfHexagon(double size, PdfColor color) {
    return pw.CustomPaint(
      size: PdfPoint(size, size),
      painter: (PdfGraphics canvas, PdfPoint sz) {
        final w = sz.x;
        final h = sz.y;

        canvas
          ..moveTo(w * 0.5, 0)
          ..lineTo(w, h * 0.25)
          ..lineTo(w, h * 0.75)
          ..lineTo(w * 0.5, h)
          ..lineTo(0, h * 0.75)
          ..lineTo(0, h * 0.25)
          ..closePath();

        canvas.setFillColor(color);
        canvas.fillPath();
      },
    );
  }

  // ✅ Hexagon with text inside (PDF)
  pw.Widget _pdfHexagonText(String text) {
    return pw.Stack(
      alignment: pw.Alignment.center,
      children: [
        _pdfHexagon(150, PdfColor.fromHex("#3DC89F")),
        pw.Text(
          text,
          style: pw.TextStyle(
            color: PdfColors.white,
            fontSize: 10,
            fontWeight: pw.FontWeight.bold,
          ),
          textAlign: pw.TextAlign.center,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("PDF Hexagon Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Flutter UI Hexagon:"),
            const SizedBox(height: 20),

            ClipPath(
              clipper: HexagonClipper(),
              child: Container(
                width: 100,
                height: 100,
                color: Colors.teal,
                alignment: Alignment.center,
                child: const Text(
                  "SKILL",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () async {
                final pdfBytes = await _generatePdf();
                await Printing.layoutPdf(onLayout: (format) async => pdfBytes);
              },
              child: const Text("Print PDF"),
            ),
          ],
        ),
      ),
    );
  }
}

// 🔹 Flutter UI Hexagon Clipper
class HexagonClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final w = size.width;
    final h = size.height;

    path.moveTo(w * 0.5, 0);
    path.lineTo(w, h * 0.25);
    path.lineTo(w, h * 0.75);
    path.lineTo(w * 0.5, h);
    path.lineTo(0, h * 0.75);
    path.lineTo(0, h * 0.25);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
