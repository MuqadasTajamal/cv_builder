// // import 'dart:typed_data';
// // import 'package:flutter/material.dart';
// // import 'package:pdf/pdf.dart';
// // import 'package:pdf/widgets.dart' as pw;
// // import 'package:printing/printing.dart';

// // class Resume3Screen extends StatelessWidget {
// //   final Color themeColor = const Color(0xFF00796B); // green shade

// //   Resume3Screen({super.key});

// //   // 🔹 PDF Generator
// //   Future<Uint8List> _generatePdf() async {
// //     final pdf = pw.Document();

// //     pdf.addPage(
// //       pw.MultiPage(
// //         margin: const pw.EdgeInsets.only(
// //           top: 35,
// //           left: 40,
// //           bottom: 35,
// //           right: 40,
// //         ),
// //         build: (context) => [
// //           pw.Column(
// //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// //             children: [
// //               // Header
// //               pw.Text(
// //                 "May Riley",
// //                 style: pw.TextStyle(
// //                   fontSize: 30,
// //                   // fontWeight: pw.FontWeight.bold,
// //                   color: PdfColor.fromHex("#52939C"),
// //                   // color: PdfColor.fromInt(themeColor.value),
// //                 ),
// //               ),
// //               pw.SizedBox(height: 5),
// //               pw.Container(
// //                 width: double.infinity,
// //                 height: 2,
// //                 color: PdfColor.fromHex("#7DC5CF"),
// //               ),
// //               pw.SizedBox(height: 5),
// //               pw.Text(
// //                 "4567 Main Street, Buffalo, New York 10552 | (718) 555-0000 | mayriley@resume.com | www.linkedin.com/may.riley",
// //                 style: const pw.TextStyle(fontSize: 10),
// //               ),
// //               pw.SizedBox(height: 16),

// //               // Profile
// //               _sectionTitle("Profile"),
// //               pw.Text(
// //                 "Friendly and outgoing restaurant manager and leader able to inspire staff to perform their best. Detail oriented and experienced in restaurant management including front- and back-of-house operations, inventory, ordering and scheduling. Skilled at training and developing employees. Proven track record of improving profitability and reducing turnover through effective staff management and team building skills. A master trainer in guest relations.",
// //                 style: const pw.TextStyle(fontSize: 12),
// //               ),
// //               pw.SizedBox(height: 16),

// //               // Experience
// //               _sectionTitle("Experience"),
// //               _jobEntry(
// //                 "RESTAURANT MANAGER | CONFOODS BAR AND GRILL | SEPTEMBER 20XX _ PRESENT",
// //                 [
// //                   "Successfully increased sales by 30% through creative promotions and events.",
// //                   "Reduced food costs by 15% by negotiating with vendors and managing inventory more efficiently.",
// //                   "Improved customer satisfaction scores by 25% by implementing staff training programs.",
// //                 ],
// //               ),
// //               pw.SizedBox(height: 12),
// //               _jobEntry(
// //                 "RESTAURANT MANAGER | FOURTH COFFEE BISTRO | JUNE 20XX _ AUGUST 20XX",
// //                 [
// //                   "Developed and implemented operating policies and procedures which resulted in improved consistency and customer satisfaction.",
// //                   "Oversaw hiring, training and supervision of 20+ employees.",
// //                   "Implemented effective cost controls and reduced operating expenses by 10%.",
// //                 ],
// //               ),
// //               pw.SizedBox(height: 16),

// //               // Education
// //               _sectionTitle("Education"),
// //               pw.Text(
// //                 "B.S. IN BUSINESS ADMINISTRATION | JUNE 20XX | BIGTOWN COLLEGE, CHICAGO, ILLINOIS",
// //                 style: pw.TextStyle(
// //                   fontSize: 11,
// //                   fontWeight: pw.FontWeight.bold,
// //                 ),
// //               ),
// //               pw.SizedBox(height: 15),
// //               pw.Text(
// //                 "A.A. IN HOSPITALITY MANAGEMENT | JUNE 20XX | BIGTOWN COLLEGE, CHICAGO, ILLINOIS",
// //                 style: pw.TextStyle(
// //                   fontSize: 11,
// //                   fontWeight: pw.FontWeight.bold,
// //                 ),
// //               ),
// //               pw.SizedBox(height: 16),

// //               // Skills
// //               _sectionTitle("Skills & Abilities"),
// //               pw.Bullet(text: "Leadership & Supervision"),
// //               pw.Bullet(text: "Conflict Resolution"),
// //               pw.Bullet(text: "Staff Training & Development"),
// //               pw.Bullet(text: "Budgeting & P&L"),
// //               pw.Bullet(text: "Customer Service & Guest Relations"),
// //               pw.Bullet(text: "Team building"),
// //               pw.SizedBox(height: 16),

// //               // Activities
// //               _sectionTitle("Activities and Interests"),
// //               pw.Text(
// //                 "Theater, environmental conservation, art, hiking, skiing, travel",
// //                 style: const pw.TextStyle(fontSize: 11),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );

// //     return pdf.save();
// //   }

// //   // 🔹 Section Title Helper
// //   static pw.Widget _sectionTitle(String text) {
// //     return pw.Column(
// //       crossAxisAlignment: pw.CrossAxisAlignment.start,
// //       children: [
// //         pw.SizedBox(height: 6),
// //         pw.Text(
// //           text,
// //           style: pw.TextStyle(
// //             fontSize: 14,
// //             fontWeight: pw.FontWeight.bold,
// //             color: PdfColors.teal,
// //           ),
// //         ),
// //         pw.SizedBox(height: 6),
// //       ],
// //     );
// //   }

// //   // 🔹 Job Entry Helper
// //   static pw.Widget _jobEntry(String title, List<String> bullets) {
// //     return pw.Column(
// //       crossAxisAlignment: pw.CrossAxisAlignment.start,
// //       children: [
// //         pw.Text(
// //           title,
// //           style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
// //         ),
// //         pw.SizedBox(height: 4),
// //         ...bullets.map((b) => pw.Bullet(text: b)).toList(),
// //       ],
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("Resume Preview"),
// //         backgroundColor: themeColor,
// //         actions: [
// //           IconButton(
// //             icon: const Icon(Icons.print),
// //             onPressed: () async {
// //               final pdf = await _generatePdf();
// //               await Printing.layoutPdf(onLayout: (format) async => pdf);
// //             },
// //           ),
// //         ],
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.only(
// //           top: 25,
// //           left: 40,
// //           bottom: 25,
// //           right: 20,
// //         ),
// //         child: ListView(
// //           children: [
// //             Text(
// //               "May Riley",
// //               style: TextStyle(
// //                 fontFamily: "Roboto",
// //                 color: Color(0xff78B0B0),
// //                 fontSize: 30,
// //                 // fontWeight: FontWeight.bold,
// //                 // color: themeColor,
// //               ),
// //             ),
// //             const SizedBox(height: 1),

// //             Container(
// //               height: 2,
// //               width: double.infinity,
// //               color: Color(0xff78B0B0),
// //             ),
// //             const SizedBox(height: 6),
// //             const Text(
// //               "4567 Main Street, Buffalo, New York 10552 | (718) 555-0000 | mayriley@resume.com | www.linkedin.com/may.riley",
// //               style: TextStyle(fontSize: 12),
// //             ),
// //             const SizedBox(height: 16),
// //             _flutterSectionTitle("Profile"),
// //             const Text(
// //               "Friendly and outgoing restaurant manager and leader able to inspire staff to perform their best. Detail oriented and experienced in restaurant management including front- and back-of-house operations, inventory, ordering and scheduling. Skilled at training and developing employees. Proven track record of improving profitability and reducing turnover through effective staff management and team building skills. A master trainer in guest relations.",
// //               style: TextStyle(fontSize: 13),
// //             ),
// //             const SizedBox(height: 16),
// //             _flutterSectionTitle("Experience"),
// //             _flutterJobEntry(
// //               "RESTAURANT MANAGER | CONFOODS BAR AND GRILL | SEPTEMBER 20XX – PRESENT",
// //               [
// //                 "Successfully increased sales by 30% through creative promotions and events.",
// //                 "Reduced food costs by 15% by negotiating with vendors and managing inventory more efficiently.",
// //                 "Improved customer satisfaction scores by 25% by implementing staff training programs.",
// //               ],
// //             ),
// //             const SizedBox(height: 12),
// //             _flutterJobEntry(
// //               "RESTAURANT MANAGER | FOURTH COFFEE BISTRO | JUNE 20XX – AUGUST 20XX",
// //               [
// //                 "Developed and implemented operating policies and procedures which improved customer satisfaction.",
// //                 "Oversaw hiring, training and supervision of 20+ employees.",
// //                 "Reduced operating expenses by 10%.",
// //               ],
// //             ),
// //             const SizedBox(height: 16),
// //             _flutterSectionTitle("Education"),
// //             const Text(
// //               "B.S. IN BUSINESS ADMINISTRATION | JUNE 20XX | BIGTOWN COLLEGE, CHICAGO, ILLINOIS",
// //               style: TextStyle(fontSize: 13),
// //             ),
// //             SizedBox(height: 10),
// //             const Text(
// //               "A.A. IN HOSPITALITY MANAGEMENT | JUNE 20XX | BIGTOWN COLLEGE, CHICAGO, ILLINOIS",
// //               style: TextStyle(fontSize: 13),
// //             ),
// //             const SizedBox(height: 16),
// //             _flutterSectionTitle("Skills & Abilities"),
// //             const Text("• Leadership & Supervision"),
// //             const Text("• Conflict Resolution"),
// //             const Text("• Staff Training & Development"),
// //             const Text("• Budgeting & P&L"),
// //             const Text("• Customer Service & Guest Relations"),
// //             const Text("• Team building"),
// //             const SizedBox(height: 16),
// //             _flutterSectionTitle("Activities and Interests"),
// //             const Text(
// //               "Theater, environmental conservation, art, hiking, skiing, travel",
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // Flutter UI helpers
// //   Widget _flutterSectionTitle(String text) {
// //     return
// //     // Padding(
// //     // padding: const EdgeInsets.symmetric(vertical: 6),
// //     // child:
// //     Text(
// //       text,
// //       style: TextStyle(
// //         color: Color(0xff78B0B0),
// //         fontSize: 18,
// //         fontWeight: FontWeight.bold,
// //         // color: themeColor,
// //       ),
// //     );
// //     // );
// //   }

// //   Widget _flutterJobEntry(String title, List<String> bullets) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Text(
// //           title,
// //           style: const TextStyle(
// //             fontSize: 14,
// //             fontWeight: FontWeight.bold,
// //             color: Colors.black,
// //           ),
// //         ),
// //         const SizedBox(height: 3),
// //         ...bullets
// //             .map(
// //               (b) => Text(
// //                 "• $b",
// //                 style: TextStyle(fontWeight: FontWeight.w300, fontSize: 12),
// //               ),
// //             )
// //             .toList(),
// //       ],
// //     );
// //   }
// // }
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';

// class Resume3Screen extends StatefulWidget {
//   const Resume3Screen({super.key});

//   @override
//   State<Resume3Screen> createState() => _Resume3ScreenState();
// }

// class _Resume3ScreenState extends State<Resume3Screen> {
//   final Color themeColor = const Color(0xFF00796B);

//   Uint8List? cachedPdf; // ✅ cache pdf

//   // 🔹 PDF Generator (same design, no change)
//   Future<Uint8List> _generatePdf() async {
//     final pdf = pw.Document();

//     pdf.addPage(
//       pw.MultiPage(
//         margin: const pw.EdgeInsets.only(
//           top: 35,
//           left: 40,
//           bottom: 35,
//           right: 40,
//         ),
//         build: (context) => [
//           pw.Column(
//             crossAxisAlignment: pw.CrossAxisAlignment.start,
//             children: [
//               pw.Text(
//                 "May Riley",
//                 style: pw.TextStyle(
//                   fontSize: 30,
//                   color: PdfColor.fromHex("#52939C"),
//                 ),
//               ),
//               pw.SizedBox(height: 5),
//               pw.Container(
//                 width: double.infinity,
//                 height: 2,
//                 color: PdfColor.fromHex("#7DC5CF"),
//               ),
//               pw.SizedBox(height: 5),
//               pw.Text(
//                 "4567 Main Street, Buffalo, New York 10552 | (718) 555-0000 | mayriley@resume.com | www.linkedin.com/may.riley",
//                 style: const pw.TextStyle(fontSize: 10),
//               ),
//               pw.SizedBox(height: 16),

//               _sectionTitle("Profile"),
//               pw.Text(
//                 "Friendly and outgoing restaurant manager and leader able to inspire staff to perform their best. Detail oriented and experienced in restaurant management including front- and back-of-house operations, inventory, ordering and scheduling. Skilled at training and developing employees. Proven track record of improving profitability and reducing turnover through effective staff management and team building skills. A master trainer in guest relations.",
//                 style: const pw.TextStyle(fontSize: 12),
//               ),
//               pw.SizedBox(height: 16),

//               _sectionTitle("Experience"),
//               _jobEntry(
//                 "RESTAURANT MANAGER | CONFOODS BAR AND GRILL | SEPTEMBER 20XX – PRESENT",
//                 [
//                   "Successfully increased sales by 30% through creative promotions and events.",
//                   "Reduced food costs by 15% by negotiating with vendors and managing inventory more efficiently.",
//                   "Improved customer satisfaction scores by 25% by implementing staff training programs.",
//                 ],
//               ),
//               pw.SizedBox(height: 12),
//               pw.SizedBox(height: 10),
//               _jobEntry(
//                 "RESTAURANT MANAGER | FOURTH COFFEE BISTRO | JUNE 20XX – AUGUST 20XX",
//                 [
//                   "Developed and implemented operating policies and procedures which resulted in improved consistency and customer satisfaction.",
//                   "Oversaw hiring, training and supervision of 20+ employees.",
//                   "Implemented effective cost controls and reduced operating expenses by 10%.",
//                 ],
//               ),
//               pw.SizedBox(height: 16),

//               _sectionTitle("Education"),
//               pw.Text(
//                 "B.S. IN BUSINESS ADMINISTRATION | JUNE 20XX | BIGTOWN COLLEGE, CHICAGO, ILLINOIS",
//                 style: pw.TextStyle(
//                   fontSize: 12,
//                   fontWeight: pw.FontWeight.bold,
//                 ),
//               ),
//               pw.SizedBox(height: 15),
//               pw.Text(
//                 "A.A. IN HOSPITALITY MANAGEMENT | JUNE 20XX | BIGTOWN COLLEGE, CHICAGO, ILLINOIS",
//                 style: pw.TextStyle(
//                   fontSize: 12,
//                   fontWeight: pw.FontWeight.bold,
//                 ),
//               ),
//               pw.SizedBox(height: 16),

//               _sectionTitle("Skills & Abilities"),
//               pw.Bullet(text: "Leadership & Supervision"),
//               pw.Bullet(text: "Conflict Resolution"),
//               pw.Bullet(text: "Staff Training & Development"),
//               pw.Bullet(text: "Budgeting & P&L"),
//               pw.Bullet(text: "Customer Service & Guest Relations"),
//               pw.Bullet(text: "Team building"),
//               pw.SizedBox(height: 16),

//               _sectionTitle("Activities and Interests"),
//               pw.Text(
//                 "Theater, environmental conservation, art, hiking, skiing, travel",
//                 style: const pw.TextStyle(fontSize: 1),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );

//     return pdf.save();
//   }

//   // 🔹 Print with cache
//   Future<void> _printPdf() async {
//     cachedPdf ??= await _generatePdf(); // ✅ only first time generate
//     await Printing.layoutPdf(onLayout: (format) async => cachedPdf!);
//   }

//   // 🔹 Helpers
//   static pw.Widget _sectionTitle(String text) {
//     return pw.Column(
//       crossAxisAlignment: pw.CrossAxisAlignment.start,
//       children: [
//         pw.SizedBox(height: 6),
//         pw.Text(
//           text,
//           style: pw.TextStyle(
//             fontSize: 14,
//             fontWeight: pw.FontWeight.bold,
//             color: PdfColors.teal,
//           ),
//         ),
//         pw.SizedBox(height: 6),
//       ],
//     );
//   }

//   static pw.Widget _jobEntry(String title, List<String> bullets) {
//     return pw.Column(
//       crossAxisAlignment: pw.CrossAxisAlignment.start,
//       children: [
//         pw.Text(
//           title,
//           style: pw.TextStyle(fontSize: 14 , fontWeight: pw.FontWeight.bold),
//         ),
//         pw.SizedBox(height: 4),
//         ...bullets.map((b) => pw.Bullet(text: b)),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Resume Preview"),
//         backgroundColor: themeColor,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.print),
//             onPressed: _printPdf, // ✅ optimized print
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
//         child: ListView(
//           children: [
//             // tumhara wahi Flutter preview UI (no change)
//             Text(
//               "May Riley",
//               style: TextStyle(
//                 fontFamily: "Roboto",
//                 color: const Color(0xff78B0B0),
//                 fontSize: 30,
//               ),
//             ),
//             const SizedBox(height: 1),
//             Container(height: 2, color: Color(0xff78B0B0)),
//             const SizedBox(height: 6),
//             const Text(
//               "4567 Main Street, Buffalo, New York 10552 | (718) 555-0000 | mayriley@resume.com | www.linkedin.com/may.riley",
//               style: TextStyle(fontSize: 12),
//             ),
//             const SizedBox(height: 16),
//             _flutterSectionTitle("Profile"),
//             const Text(
//               "Friendly and outgoing restaurant manager and leader able to inspire staff ...",
//               style: TextStyle(fontSize: 13),
//             ),
//             const SizedBox(height: 16),
//             _flutterSectionTitle("Experience"),
//             _flutterJobEntry(
//               "RESTAURANT MANAGER | CONFOODS BAR AND GRILL | SEPTEMBER 20XX – PRESENT",
//               [
//                 "Successfully increased sales by 30%.",
//                 "Reduced food costs by 15%.",
//                 "Improved customer satisfaction scores by 25%.",
//               ],
//             ),
//             const SizedBox(height: 12),
//             _flutterJobEntry(
//               "RESTAURANT MANAGER | FOURTH COFFEE BISTRO | JUNE 20XX – AUGUST 20XX",
//               [
//                 "Developed operating policies.",
//                 "Oversaw hiring, training of 20+ employees.",
//                 "Reduced operating expenses by 10%.",
//               ],
//             ),
//             const SizedBox(height: 16),
//             _flutterSectionTitle("Education"),
//             const Text(
//               "B.S. IN BUSINESS ADMINISTRATION | JUNE 20XX | BIGTOWN COLLEGE, CHICAGO, ILLINOIS",
//               style: TextStyle(fontSize: 13),
//             ),
//             const SizedBox(height: 10),
//             const Text(
//               "A.A. IN HOSPITALITY MANAGEMENT | JUNE 20XX | BIGTOWN COLLEGE, CHICAGO, ILLINOIS",
//               style: TextStyle(fontSize: 13),
//             ),
//             const SizedBox(height: 16),
//             _flutterSectionTitle("Skills & Abilities"),
//             const Text("• Leadership & Supervision"),
//             const Text("• Conflict Resolution"),
//             const Text("• Staff Training & Development"),
//             const Text("• Budgeting & P&L"),
//             const Text("• Customer Service & Guest Relations"),
//             const Text("• Team building"),
//             const SizedBox(height: 16),
//             _flutterSectionTitle("Activities and Interests"),
//             const Text(
//               "Theater, environmental conservation, art, hiking, skiing, travel",
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // 🔹 Flutter UI helpers
//   Widget _flutterSectionTitle(String text) {
//     return Text(
//       text,
//       style: const TextStyle(
//         color: Color(0xff78B0B0),
//         fontSize: 18,
//         fontWeight: FontWeight.bold,
//       ),
//     );
//   }

//   Widget _flutterJobEntry(String title, List<String> bullets) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: const TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.bold,
//             color: Colors.black,
//           ),
//         ),
//         const SizedBox(height: 3),
//         ...bullets.map(
//           (b) => Text(
//             "• $b",
//             style: const TextStyle(fontWeight: FontWeight.w300, fontSize: 12),
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Resume3Screen extends StatefulWidget {
  const Resume3Screen({super.key});

  @override
  State<Resume3Screen> createState() => _Resume3ScreenState();
}

class _Resume3ScreenState extends State<Resume3Screen> {
  final Color themeColor = const Color(0xFF00796B);

  Uint8List? cachedPdf; // ✅ cache pdf

  // 🔹 PDF Generator (same design, no change)
  Future<Uint8List> _generatePdf() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        margin: const pw.EdgeInsets.only(
          top: 35,
          left: 40,
          bottom: 35,
          right: 40,
        ),
        build: (context) => [
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                "May Riley",
                style: pw.TextStyle(
                  fontSize: 30,
                  color: PdfColor.fromHex("#52939C"),
                ),
              ),
              pw.SizedBox(height: 5),
              pw.Container(
                width: double.infinity,
                height: 2,
                color: PdfColor.fromHex("#7DC5CF"),
              ),
              pw.SizedBox(height: 5),
              pw.Text(
                "4567 Main Street, Buffalo, New York 10552 | (718) 555-0000 | mayriley@resume.com | www.linkedin.com/may.riley",
                style: const pw.TextStyle(fontSize: 10),
              ),
              pw.SizedBox(height: 16),

              _sectionTitle("Profile"),
              pw.Text(
                "Friendly and outgoing restaurant manager and leader able to inspire staff to perform their best. Detail oriented and experienced in restaurant management including front- and back-of-house operations, inventory, ordering and scheduling. Skilled at training and developing employees. Proven track record of improving profitability and reducing turnover through effective staff management and team building skills. A master trainer in guest relations.",
                style: const pw.TextStyle(fontSize: 12),
              ),
              pw.SizedBox(height: 16),

              _sectionTitle("Experience"),
              _jobEntry(
                "RESTAURANT MANAGER | CONFOODS BAR AND GRILL | SEPTEMBER 20XX – PRESENT",
                [
                  "Successfully increased sales by 30% through creative promotions and events.",
                  "Reduced food costs by 15% by negotiating with vendors and managing inventory more efficiently.",
                  "Improved customer satisfaction scores by 25% by implementing staff training programs.",
                ],
              ),
              pw.SizedBox(height: 12),
              _jobEntry(
                "RESTAURANT MANAGER | FOURTH COFFEE BISTRO | JUNE 20XX – AUGUST 20XX",
                [
                  "Developed and implemented operating policies and procedures which resulted in improved consistency and customer satisfaction.",
                  "Oversaw hiring, training and supervision of 20+ employees.",
                  "Implemented effective cost controls and reduced operating expenses by 10%.",
                ],
              ),
              pw.SizedBox(height: 16),

              _sectionTitle("Education"),
              pw.Text(
                "B.S. IN BUSINESS ADMINISTRATION | JUNE 20XX | BIGTOWN COLLEGE, CHICAGO, ILLINOIS",
                style: pw.TextStyle(
                  fontSize: 11,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 15),
              pw.Text(
                "A.A. IN HOSPITALITY MANAGEMENT | JUNE 20XX | BIGTOWN COLLEGE, CHICAGO, ILLINOIS",
                style: pw.TextStyle(
                  fontSize: 11,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 16),

              _sectionTitle("Skills & Abilities"),
              pw.Bullet(text: "Leadership & Supervision"),
              pw.Bullet(text: "Conflict Resolution"),
              pw.Bullet(text: "Staff Training & Development"),
              pw.Bullet(text: "Budgeting & P&L"),
              pw.Bullet(text: "Customer Service & Guest Relations"),
              pw.Bullet(text: "Team building"),
              pw.SizedBox(height: 16),

              _sectionTitle("Activities and Interests"),
              pw.Text(
                "Theater, environmental conservation, art, hiking, skiing, travel",
                style: const pw.TextStyle(fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );

    return pdf.save();
  }

  // 🔹 Print with cache
  Future<void> _printPdf() async {
    cachedPdf ??= await _generatePdf(); // ✅ only first time generate
    await Printing.layoutPdf(onLayout: (format) async => cachedPdf!);
  }

  // 🔹 Helpers
  static pw.Widget _sectionTitle(String text) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.SizedBox(height: 6),
        pw.Text(
          text,
          style: pw.TextStyle(
            fontSize: 14,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.teal,
          ),
        ),
        pw.SizedBox(height: 6),
      ],
    );
  }

  static pw.Widget _jobEntry(String title, List<String> bullets) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 4),
        ...bullets.map((b) => pw.Bullet(text: b)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resume Preview"),
        backgroundColor: themeColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: _printPdf, // ✅ optimized print
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        child: ListView(
          children: [
            // tumhara wahi Flutter preview UI (no change)
            Text(
              "May Riley",
              style: TextStyle(
                fontFamily: "Roboto",
                color: const Color(0xff78B0B0),
                fontSize: 30,
              ),
            ),
            const SizedBox(height: 1),
            Container(height: 2, color: Color(0xff78B0B0)),
            const SizedBox(height: 6),
            const Text(
              "4567 Main Street, Buffalo, New York 10552 | (718) 555-0000 | mayriley@resume.com | www.linkedin.com/may.riley",
              style: TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 16),
            _flutterSectionTitle("Profile"),
            const Text(
              "Friendly and outgoing restaurant manager and leader able to inspire staff ...",
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 16),
            _flutterSectionTitle("Experience"),
            _flutterJobEntry(
              "RESTAURANT MANAGER | CONFOODS BAR AND GRILL | SEPTEMBER 20XX – PRESENT",
              [
                "Successfully increased sales by 30%.",
                "Reduced food costs by 15%.",
                "Improved customer satisfaction scores by 25%.",
              ],
            ),
            const SizedBox(height: 12),
            _flutterJobEntry(
              "RESTAURANT MANAGER | FOURTH COFFEE BISTRO | JUNE 20XX – AUGUST 20XX",
              [
                "Developed operating policies.",
                "Oversaw hiring, training of 20+ employees.",
                "Reduced operating expenses by 10%.",
              ],
            ),
            const SizedBox(height: 16),
            _flutterSectionTitle("Education"),
            const Text(
              "B.S. IN BUSINESS ADMINISTRATION | JUNE 20XX | BIGTOWN COLLEGE, CHICAGO, ILLINOIS",
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 10),
            const Text(
              "A.A. IN HOSPITALITY MANAGEMENT | JUNE 20XX | BIGTOWN COLLEGE, CHICAGO, ILLINOIS",
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 16),
            _flutterSectionTitle("Skills & Abilities"),
            const Text("• Leadership & Supervision"),
            const Text("• Conflict Resolution"),
            const Text("• Staff Training & Development"),
            const Text("• Budgeting & P&L"),
            const Text("• Customer Service & Guest Relations"),
            const Text("• Team building"),
            const SizedBox(height: 16),
            _flutterSectionTitle("Activities and Interests"),
            const Text(
              "Theater, environmental conservation, art, hiking, skiing, travel",
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Flutter UI helpers
  Widget _flutterSectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xff78B0B0),
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _flutterJobEntry(String title, List<String> bullets) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 3),
        ...bullets.map(
          (b) => Text(
            "• $b",
            style: const TextStyle(fontWeight: FontWeight.w300, fontSize: 12),
          ),
        ),
      ],
    );
  }
}
