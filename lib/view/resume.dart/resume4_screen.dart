// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';

// class Resume4Screen extends StatelessWidget {
//   const Resume4Screen({super.key});

//   // Colors (Flutter + corresponding PDF int)
//   static const Color beige = Color(
//     0xFFDCCFBF,
//   ); // header beige (adjust if needed)
//   static const int beigePdfInt = 0xFFDCCFBF; // for PdfColor.fromInt

//   // ================= PDF generation =================
//   Future<Uint8List> _generatePdf() async {
//     final pdf = pw.Document();

//     pdf.addPage(
//       pw.MultiPage(
//         pageFormat: PdfPageFormat.a4,
//         margin: const pw.EdgeInsets.symmetric(horizontal: 28, vertical: 24),
//         build: (context) => [
//           // Header band (beige)
//           pw.Container(
//             width: double.infinity,
//             padding: const pw.EdgeInsets.all(50),
//             decoration: pw.BoxDecoration(
//               color: PdfColor.fromHex("#E5D3C2"),
//               // color: pw.PdfColor.fromInt(beigePdfInt),
//             ),
//             child: pw.Column(
//               mainAxisAlignment: pw.MainAxisAlignment.start,
//               crossAxisAlignment: pw.CrossAxisAlignment.start,
//               children: [
//                 pw.Text(
//                   "ALTA PARKS",
//                   style: pw.TextStyle(
//                     fontSize: 30,
//                     fontWeight: pw.FontWeight.bold,
//                     letterSpacing: 1.5,
//                   ),
//                 ),
//                 pw.SizedBox(height: 6),
//                 pw.Text(
//                   "ATTORNEY",
//                   style: pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
//                 ),
//               ],
//             ),
//           ),
//           // pw.SizedBox(height: 16),

//           // Body: two columns
//           pw.Row(
//             crossAxisAlignment: pw.CrossAxisAlignment.start,
//             children: [
//               // Left column (narrow)
//               pw.Container(
//                 width: 100,
//                 margin: pw.EdgeInsets.only(left: 30, right: 20, top: 10),
//                 // no border, plain background
//                 child: pw.Column(
//                   crossAxisAlignment: pw.CrossAxisAlignment.start,
//                   children: [
//                     pw.Text(
//                       "CONTACT",
//                       style: pw.TextStyle(
//                         fontSize: 16,
//                         fontWeight: pw.FontWeight.bold,
//                       ),
//                     ),
//                     pw.SizedBox(height: 6),
//                     pw.Text(
//                       "987 Main Street\nAnytown, NY 10001\n(555) 123-4567\nalta.parks@mail.com",
//                       style: const pw.TextStyle(fontSize: 12),
//                     ),
//                     pw.SizedBox(height: 20),

//                     pw.Text(
//                       "EDUCATION",
//                       style: pw.TextStyle(
//                         fontSize: 16,
//                         fontWeight: pw.FontWeight.bold,
//                       ),
//                     ),
//                     pw.SizedBox(height: 6),
//                     pw.Text(
//                       "Yale University\nJ.D., 20XX\nColumbia University\nB.A., 20XX",
//                       style: const pw.TextStyle(fontSize: 12),
//                     ),
//                     pw.SizedBox(height: 20),

//                     pw.Text(
//                       "KEY SKILLS",
//                       style: pw.TextStyle(
//                         fontSize: 16,
//                         fontWeight: pw.FontWeight.bold,
//                       ),
//                     ),
//                     pw.SizedBox(height: 6),
//                     pw.Text(
//                       "- Legal Research\n- Trial Prep\n- Negotiation\n- Client Counseling",
//                       style: const pw.TextStyle(fontSize: 12),
//                     ),
//                     pw.SizedBox(height: 20),

//                     pw.Text(
//                       "INTERESTS",
//                       style: pw.TextStyle(
//                         fontSize: 16,
//                         fontWeight: pw.FontWeight.bold,
//                       ),
//                     ),
//                     pw.SizedBox(height: 6),
//                     pw.Text(
//                       "Reading\n travel\n community service",
//                       style: const pw.TextStyle(fontSize: 12),
//                     ),
//                   ],
//                 ),
//               ),

//               // pw.SizedBox(width: 20),
//               pw.Container(
//                 height: 600,
//                 width: 2,
//                 color: PdfColor.fromHex("#EDEDE5"),
//               ),
//               pw.SizedBox(width: 9),

//               // pw.Divider(height: double.infinity),
//               // // Right column (expanded)
//               pw.Expanded(
//                 child: pw.Column(
//                   crossAxisAlignment: pw.CrossAxisAlignment.start,
//                   children: [
//                     pw.SizedBox(height: 10),

//                     // Profile
//                     pw.Text(
//                       "PROFILE",
//                       style: pw.TextStyle(
//                         fontSize: 16,
//                         fontWeight: pw.FontWeight.bold,
//                       ),
//                     ),
//                     pw.SizedBox(height: 6),
//                     pw.Text(
//                       "Analytical, energetic, and detail-oriented attorney with broad and deep experience in commercial and civil estate matters. Skilled in case strategy, client counseling and courtroom advocacy. Proven record in achieving favorable outcomes in litigation and transactional matters.",
//                       style: const pw.TextStyle(fontSize: 12),
//                       textAlign: pw.TextAlign.justify,
//                     ),
//                     pw.SizedBox(height: 14),
//                     pw.Container(
//                       height: 2,
//                       width: double.infinity,
//                       color: PdfColor.fromHex("#EDEDE5"),
//                     ),
//                     pw.SizedBox(height: 12),

//                     // Experience
//                     pw.Text(
//                       "EXPERIENCE",
//                       style: pw.TextStyle(
//                         fontSize: 12,
//                         fontWeight: pw.FontWeight.bold,
//                       ),
//                     ),
//                     pw.SizedBox(height: 8),

//                     _pdfExperienceBlock(
//                       "SENIOR ASSOCIATE COUNSEL  |  MAR 2018 _ PRESENT",
//                       "Benson & Reed Estate - NYC, New York",
//                       [
//                         "Lead counsel on high-value probate and estate litigation matters.",
//                         "Drafted and negotiated settlements saving clients millions in potential liabilities.",
//                         "Managed discovery and deposition strategy for complex cases.",
//                       ],
//                     ),

//                     pw.SizedBox(height: 10),

//                     _pdfExperienceBlock(
//                       "ASSOCIATE ATTORNEY  |  FEB 2014 _ MAR 2018",
//                       "Riverview Law Group - New York, NY",
//                       [
//                         "Handled civil litigation and transactional matters in state and federal courts.",
//                         "Prepared motions, briefs and conducted client interviews.",
//                         "Supported senior partners in trial preparation and strategy.",
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );

//     return pdf.save();
//   }

//   static pw.Widget _pdfExperienceBlock(
//     String title,
//     String company,
//     List<String> bullets,
//   ) {
//     return pw.Column(
//       crossAxisAlignment: pw.CrossAxisAlignment.start,
//       children: [
//         pw.Text(
//           title,
//           style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
//         ),
//         pw.SizedBox(height: 4),
//         pw.Text(
//           company,
//           style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
//         ),
//         pw.SizedBox(height: 6),
//         ...bullets.map((b) => pw.Bullet(text: b)).toList(),
//       ],
//     );
//   }

//   // ================= Flutter UI =================
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // No outer border — full screen
//       appBar: AppBar(
//         title: const Text('Alta Parks — Resume'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.print),
//             onPressed: () async {
//               final bytes = await _generatePdf();
//               await Printing.layoutPdf(onLayout: (format) async => bytes);
//             },
//           ),
//         ],
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               // Header (beige bar)
//               Container(
//                 width: double.infinity,
//                 color: beige,
//                 padding: const EdgeInsets.symmetric(
//                   vertical: 22,
//                   horizontal: 25,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: const [
//                     Text(
//                       "ALTA PARKS",
//                       style: TextStyle(
//                         fontSize: 36,
//                         fontWeight: FontWeight.bold,
//                         letterSpacing: 1.2,
//                       ),
//                     ),
//                     SizedBox(height: 6),
//                     Text(
//                       "ATTORNEY",
//                       style: TextStyle(fontSize: 13, color: Colors.black54),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 18),

//               // Body: two columns
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Left Column
//                   Container(
//                     margin: EdgeInsets.only(left: 50, top: 20),
//                     width: 170,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: const [
//                         Text(
//                           "CONTACT",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         SizedBox(height: 6),
//                         Text(
//                           "987 Main Street\nAnytown, NY 10001\n(555) 123-4567\nalta.parks@mail.com",
//                           style: TextStyle(fontSize: 12),
//                         ),
//                         SizedBox(height: 13),

//                         Text(
//                           "EDUCATION",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         SizedBox(height: 6),
//                         Text(
//                           "Yale University\nJ.D., 20XX\nColumbia University\nB.A., 20XX",
//                           style: TextStyle(fontSize: 12),
//                         ),
//                         SizedBox(height: 15),

//                         Text(
//                           "KEY SKILLS",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         SizedBox(height: 6),
//                         Text(
//                           "- Legal Research\n- Trial Prep\n- Negotiation\n- Client Counseling",
//                           style: TextStyle(fontSize: 12),
//                         ),
//                         SizedBox(height: 15),

//                         Text(
//                           "INTERESTS",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         SizedBox(height: 6),
//                         Text(
//                           "Reading, travel, community service",
//                           style: TextStyle(fontSize: 12),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // const SizedBox(width: 24),
//                   Container(height: 700, width: 2, color: Color(0xffC1C2C2)),
//                   const SizedBox(width: 9),

//                   // Right Column
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         SizedBox(height: 20),
//                         const Text(
//                           "PROFILE",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         const Text(
//                           "Analytical, energetic, and detail-oriented attorney with broad and deep experience in commercial and civil estate matters. Skilled in case strategy, client counseling and courtroom advocacy. Proven record in achieving favorable outcomes in litigation and transactional matters.",
//                           style: TextStyle(fontSize: 12),
//                         ),
//                         const SizedBox(height: 16),
//                         Container(
//                           height: 2,
//                           width: double.infinity,
//                           color: Color(0xffC1C2C2),
//                         ),
//                         const SizedBox(height: 10),

//                         const Text(
//                           "EXPERIENCE",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const SizedBox(height: 8),

//                         _flutterExperienceBlock(
//                           "SENIOR ASSOCIATE COUNSEL  |  MAR 2018 – PRESENT",
//                           "Benson & Reed Estate - NYC, New York",
//                           [
//                             "Lead counsel on high-value probate and estate litigation matters.",
//                             "Drafted and negotiated settlements saving clients millions in potential liabilities.",
//                             "Managed discovery and deposition strategy for complex cases.",
//                           ],
//                         ),

//                         const SizedBox(height: 15),

//                         _flutterExperienceBlock(
//                           "ASSOCIATE ATTORNEY  |  FEB 2014 – MAR 2018",
//                           "Riverview Law Group - New York, NY",
//                           [
//                             "Handled civil litigation and transactional matters in state and federal courts.",
//                             "Prepared motions, briefs and conducted client interviews.",
//                             "Supported senior partners in trial preparation and strategy.",
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // Flutter helper for experience
//   static Widget _flutterExperienceBlock(
//     String title,
//     String company,
//     List<String> bullets,
//   ) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           company,
//           style: const TextStyle(fontSize: 12, color: Colors.black54),
//         ),
//         const SizedBox(height: 6),
//         ...bullets
//             .map((b) => Text("• $b", style: const TextStyle(fontSize: 12)))
//             .toList(),
//       ],
//     );
//   }
// }

import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Resume4Screen extends StatelessWidget {
  const Resume4Screen({super.key});

  Future<Uint8List> _generatePdf() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(50),
        build: (context) {
          return pw.Container(
            margin: pw.EdgeInsets.only(bottom: 40),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(
                color: PdfColors.grey400,
                width: 2,
              ), // Outline
            ),
            padding: const pw.EdgeInsets.all(16),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Header (Beige)
                pw.Container(
                  width: double.infinity,
                  padding: const pw.EdgeInsets.symmetric(
                    vertical: 24,
                    horizontal: 16,
                  ),
                  decoration: pw.BoxDecoration(
                    color: PdfColor.fromHex("#E5D3C2"),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        "ALTA PARKS",
                        style: pw.TextStyle(
                          fontSize: 30,
                          fontWeight: pw.FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        "ATTORNEY",
                        style: pw.TextStyle(
                          fontSize: 12,
                          color: PdfColors.grey700,
                        ),
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(height: 16),

                // Body: Two columns
                pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    // Left Column
                    pw.Container(
                      width: 120,
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.SizedBox(height: 20),
                          _pdfSectionTitle("CONTACT"),
                          pw.Text(
                            "987 Main Street\nAnytown, NY 10001\n(555) 123-4567\nalta.parks@mail.com",
                            style: const pw.TextStyle(fontSize: 11),
                          ),
                          pw.SizedBox(height: 16),

                          _pdfSectionTitle("EDUCATION"),
                          pw.Text(
                            "Yale University\nJ.D., 20XX\nColumbia University\nB.A., 20XX",
                            style: const pw.TextStyle(fontSize: 11),
                          ),
                          pw.SizedBox(height: 16),

                          _pdfSectionTitle("KEY SKILLS"),
                          pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              ...[
                                    "Legal Research\n",
                                    "Trial Prep\n",
                                    "Negotiation\n",
                                    "Client Counseling",
                                  ]
                                  .map(
                                    (skill) => pw.Row(
                                      children: [
                                        // Circle bullet
                                        pw.Container(
                                          width: 6,
                                          height: 6,
                                          decoration: pw.BoxDecoration(
                                            shape: pw.BoxShape.circle,
                                            color: PdfColors.black,
                                          ),
                                        ),
                                        pw.SizedBox(width: 6),
                                        pw.Text(
                                          skill,
                                          style: const pw.TextStyle(
                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                  .toList(),
                            ],
                          ),
                          pw.SizedBox(height: 16),

                          _pdfSectionTitle("INTERESTS"),
                          pw.Text(
                            "Reading, \nTravel, \nCommunity Service",
                            style: const pw.TextStyle(fontSize: 11),
                          ),
                        ],
                      ),
                    ),

                    pw.SizedBox(width: 12),
                    // pw.Divider(color: PdfColors.grey300,thickness: 2),
                    pw.Container(
                      height: 520,
                      width: 2,
                      color: PdfColors.grey300,
                    ), // divider
                    pw.SizedBox(width: 12),

                    // Right Column
                    pw.Expanded(
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.SizedBox(height: 20),
                          _pdfSectionTitle("PROFILE"),
                          pw.Text(
                            "Analytical, energetic, and detail-oriented attorney with broad and deep experience in commercial and civil estate matters. Skilled in case strategy, client counseling and courtroom advocacy. Proven record in achieving favorable outcomes in litigation and transactional matters.",
                            style: const pw.TextStyle(fontSize: 11),
                            textAlign: pw.TextAlign.justify,
                          ),
                          pw.SizedBox(height: 12),
                          pw.Container(
                            height: 2,
                            width: double.infinity,
                            color: PdfColors.grey300,
                          ),
                          pw.SizedBox(height: 12),

                          _pdfSectionTitle("EXPERIENCE"),

                          _pdfExperienceBlock(
                            "SENIOR ASSOCIATE COUNSEL  |  MAR 2018 _ PRESENT",
                            "Benson & Reed Estate - NYC, New York",
                            [
                              "Lead counsel on high-value probate and estate litigation matters.",
                              "Drafted and negotiated settlements saving clients millions in potential liabilities.",
                              "Managed discovery and deposition strategy for complex cases.",
                            ],
                          ),
                          pw.SizedBox(height: 12),
                          _pdfExperienceBlock(
                            "ASSOCIATE ATTORNEY  |  FEB 2014 _ MAR 2018",
                            "Riverview Law Group - New York, NY",
                            [
                              "Handled civil litigation and transactional matters in state and federal courts.",
                              "Prepared motions, briefs and conducted client interviews.",
                              "Supported senior partners in trial preparation and strategy.",
                            ],
                          ),
                          pw.SizedBox(height: 12),

                          _pdfExperienceBlock(
                            "SENIOR ASSOCIATE COUNSEL  |  MAR 2018 _ PRESENT",
                            "Benson & Reed Estate - NYC, New York",
                            [
                              "Lead counsel on high-value probate and estate litigation matters.",
                              "Drafted and negotiated settlements saving clients millions in potential liabilities.",
                              "Managed discovery and deposition strategy for complex cases.",
                            ],
                          ),
                          pw.SizedBox(height: 12),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );

    return pdf.save();
  }

  static pw.Widget _pdfSectionTitle(String title) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 4),
      ],
    );
  }

  static pw.Widget _pdfExperienceBlock(
    String title,
    String company,
    List<String> bullets,
  ) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 3),

        pw.Text(
          company,
          style: pw.TextStyle(fontSize: 11, color: PdfColors.grey700),
        ),
        pw.SizedBox(height: 6),
        ...bullets.map(
          (b) => pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Container(
                width: 5,
                height: 5,
                margin: const pw.EdgeInsets.only(top: 6),
                decoration: pw.BoxDecoration(
                  shape: pw.BoxShape.circle,
                  color: PdfColors.black,
                ),
              ),
              pw.SizedBox(width: 6),
              pw.Expanded(
                child: pw.Text(b, style: const pw.TextStyle(fontSize: 11)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ================= Flutter UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // No outer border — full screen
      appBar: AppBar(
        title: const Text('Alta Parks — Resume'),
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () async {
              final bytes = await _generatePdf();
              await Printing.layoutPdf(onLayout: (format) async => bytes);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header (beige bar)
              Container(
                width: double.infinity,
                color: Color(0xffE5D3C2),
                padding: const EdgeInsets.symmetric(
                  vertical: 22,
                  horizontal: 25,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "ALTA PARKS",
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "ATTORNEY",
                      style: TextStyle(fontSize: 13, color: Colors.black54),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Body: two columns
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left Column
                  Container(
                    margin: EdgeInsets.only(left: 50, top: 20),
                    width: 170,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "CONTACT",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          "987 Main Street\nAnytown, NY 10001\n(555) 123-4567\nalta.parks@mail.com",
                          style: TextStyle(fontSize: 12),
                        ),
                        SizedBox(height: 13),

                        Text(
                          "EDUCATION",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          "Yale University\nJ.D., 20XX\nColumbia University\nB.A., 20XX",
                          style: TextStyle(fontSize: 12),
                        ),
                        SizedBox(height: 15),

                        Text(
                          "KEY SKILLS",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          "- Legal Research\n- Trial Prep\n- Negotiation\n- Client Counseling",
                          style: TextStyle(fontSize: 12),
                        ),
                        SizedBox(height: 15),

                        Text(
                          "INTERESTS",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          "Reading, travel, community service",
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),

                  // const SizedBox(width: 24),
                  Container(height: 700, width: 2, color: Color(0xffC1C2C2)),
                  const SizedBox(width: 9),

                  // Right Column
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20),
                        const Text(
                          "PROFILE",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Analytical, energetic, and detail-oriented attorney with broad and deep experience in commercial and civil estate matters. Skilled in case strategy, client counseling and courtroom advocacy. Proven record in achieving favorable outcomes in litigation and transactional matters.",
                          style: TextStyle(fontSize: 12),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          height: 2,
                          width: double.infinity,
                          color: Color(0xffC1C2C2),
                        ),
                        const SizedBox(height: 10),

                        const Text(
                          "EXPERIENCE",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),

                        _flutterExperienceBlock(
                          "SENIOR ASSOCIATE COUNSEL  |  MAR 2018 – PRESENT",
                          "Benson & Reed Estate - NYC, New York",
                          [
                            "Lead counsel on high-value probate and estate litigation matters.",
                            "Drafted and negotiated settlements saving clients millions in potential liabilities.",
                            "Managed discovery and deposition strategy for complex cases.",
                          ],
                        ),

                        const SizedBox(height: 15),

                        _flutterExperienceBlock(
                          "ASSOCIATE ATTORNEY  |  FEB 2014 – MAR 2018",
                          "Riverview Law Group - New York, NY",
                          [
                            "Handled civil litigation and transactional matters in state and federal courts.",
                            "Prepared motions, briefs and conducted client interviews.",
                            "Supported senior partners in trial preparation and strategy.",
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Flutter helper for experience
  static Widget _flutterExperienceBlock(
    String title,
    String company,
    List<String> bullets,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          company,
          style: const TextStyle(fontSize: 12, color: Colors.black54),
        ),
        const SizedBox(height: 6),
        ...bullets
            .map((b) => Text("• $b", style: const TextStyle(fontSize: 12)))
            .toList(),
      ],
    );
  }
}
